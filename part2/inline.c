#include "lab.h"
#include <stdint.h>
#include <stdbool.h>

/* Validate arguments */
static LabStatus validate(
    const LabArgs *args,
    bool product
)
{
    if (args == NULL)
        return LAB_EBADARG;

    if (args->tag != LAB_TAG)
        return LAB_EBADARG;

    if (args->rows != args->cols)
        return LAB_EBADARG;

    if (args->ld < args->rows)
        return LAB_EBADARG;

    size_t n = args->rows;

    if (n == 0)
        return LAB_OK;

    if (args->a == NULL)
        return LAB_EBADARG;

    if (product && args->b == NULL)
        return LAB_EBADARG;

    if (args->ld > SIZE_MAX / n)
        return LAB_EOVERFLOW;

    if (n * args->ld > SIZE_MAX / sizeof(int32_t))
        return LAB_EOVERFLOW;

    return LAB_OK;
}

/* Process one block of diagonal elements */
static bool trace_block(
    const int32_t *a,
    size_t ld,
    size_t start,
    size_t count,
    int64_t *sum
)
{
    int64_t acc = *sum;
    size_t i = start;
    unsigned char overflow;

    __asm__ volatile (
        "xor %[overflow], %[overflow]\n\t"
        "test %[count], %[count]\n\t"
        "jz 3f\n\t"

        "1:\n\t"
        "mov %[i], %%rax\n\t"
        "imul %[ld], %%rax\n\t"
        "add %[i], %%rax\n\t"

        "movslq (%[a], %%rax, 4), %%rax\n\t"

        "add %%rax, %[acc]\n\t"
        "jo 2f\n\t"

        "inc %[i]\n\t"
        "dec %[count]\n\t"
        "jnz 1b\n\t"
        "jmp 3f\n\t"

        "2:\n\t"
        "movb $1, %[overflow]\n\t"

        "3:\n\t"

        : [acc] "+&r" (acc),
          [i] "+&r" (i),
          [count] "+&r" (count),
          [overflow] "=&q" (overflow)

        : [a] "r" (a),
          [ld] "r" (ld)

        : "rax", "cc", "memory"
    );

    if (overflow)
        return false;

    *sum = acc;

    return true;
}

/* Inline assembly: matrix trace */
TraceResult trace_inline(const LabArgs *args)
{
    TraceResult result = {LAB_OK, 0};

    result.status = validate(args, false);

    if (result.status != LAB_OK)
        return result;

    size_t n = args->rows;
    size_t done = 0;
    int64_t sum = 0;

    while (done < n) {

        size_t count = n - done;

        if (count > LAB_BLOCK_SIZE)
            count = LAB_BLOCK_SIZE;

        if (!trace_block(
                args->a,
                args->ld,
                done,
                count,
                &sum)) {

            result.status = LAB_EOVERFLOW;
            return result;
        }

        done += count;

        if (args->callback != NULL)
            args->callback(done, args->ctx);
    }

    if (n == 0 && args->callback != NULL)
        args->callback(0, args->ctx);

    result.value = sum;

    return result;
}

/* Process one block of matrix products */
static void product_block(
    const int32_t *a,
    const int32_t *b,
    size_t n,
    size_t ld,
    size_t start,
    size_t count,
    uint64_t *sum_low,
    uint64_t *sum_high
)
{
    uint64_t low = *sum_low;
    uint64_t high = *sum_high;

    size_t i = start / n;
    size_t j = start % n;

    __asm__ volatile (
        "test %[count], %[count]\n\t"
        "jz 3f\n\t"

        "1:\n\t"

        /* A[i * ld + j] */
        "mov %[i], %%rax\n\t"
        "imul %[ld], %%rax\n\t"
        "add %[j], %%rax\n\t"
        "movslq (%[a], %%rax, 4), %%r8\n\t"

        /* B[j * ld + i] */
        "mov %[j], %%rax\n\t"
        "imul %[ld], %%rax\n\t"
        "add %[i], %%rax\n\t"
        "movslq (%[b], %%rax, 4), %%rax\n\t"

        /* Signed multiplication */
        "imul %%r8, %%rax\n\t"

        /* Sign extension to 128 bits */
        "cqto\n\t"

        /* 128-bit accumulation */
        "add %%rax, %[low]\n\t"
        "adc %%rdx, %[high]\n\t"

        /* Advance matrix indices */
        "inc %[j]\n\t"
        "cmp %[n], %[j]\n\t"
        "jb 2f\n\t"

        "xor %[j], %[j]\n\t"
        "inc %[i]\n\t"

        "2:\n\t"
        "dec %[count]\n\t"
        "jnz 1b\n\t"

        "3:\n\t"

        : [low] "+&r" (low),
          [high] "+&r" (high),
          [i] "+&r" (i),
          [j] "+&r" (j),
          [count] "+&r" (count)

        : [a] "r" (a),
          [b] "r" (b),
          [n] "r" (n),
          [ld] "r" (ld)

        : "rax", "rdx", "r8", "cc", "memory"
    );

    *sum_low = low;
    *sum_high = high;
}

/* Inline assembly: trace of matrix product */
ProductTraceResult trace_product_inline(
    const LabArgs *args
)
{
    ProductTraceResult result = {LAB_OK, 0};

    result.status = validate(args, true);

    if (result.status != LAB_OK)
        return result;

    size_t n = args->rows;
    size_t total = n * n;
    size_t done = 0;

    uint64_t low = 0;
    uint64_t high = 0;

    while (done < total) {

        size_t count = total - done;

        if (count > LAB_BLOCK_SIZE)
            count = LAB_BLOCK_SIZE;

        product_block(
            args->a,
            args->b,
            n,
            args->ld,
            done,
            count,
            &low,
            &high
        );

        done += count;

        if (args->callback != NULL)
            args->callback(done, args->ctx);
    }

    if (total == 0 && args->callback != NULL)
        args->callback(0, args->ctx);

    unsigned __int128 bits =
        ((unsigned __int128)high << 64) | low;

    result.value = (__int128)bits;

    return result;
}
