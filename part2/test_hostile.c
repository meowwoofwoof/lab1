#include "lab.h"

#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>

typedef struct {
    size_t last;
    size_t calls;
    size_t alignment_error;
} HostileContext;

extern void hostile_callback(
    size_t done,
    void *ctx
);

static int passed = 0;
static int failed = 0;

static int valid_context(
    const HostileContext *ctx,
    size_t expected
)
{
    size_t calls =
        expected / LAB_BLOCK_SIZE;

    if (expected == 0 ||
        expected % LAB_BLOCK_SIZE != 0)
        ++calls;

    return ctx->last == expected &&
           ctx->calls == calls &&
           ctx->alignment_error == 0;
}

static void report(
    const char *name,
    int ok,
    const HostileContext *ctx
)
{
    printf("%s: %s | done=%zu | calls=%zu "
           "| alignment_error=%zu\n",
           ok ? "PASS" : "FAIL",
           name,
           ctx->last,
           ctx->calls,
           ctx->alignment_error);

    if (ok)
        ++passed;
    else
        ++failed;
}

static void test_size(size_t n)
{
    size_t ld = n + 3;
    size_t elements = n * ld;

    int32_t *a = NULL;
    int32_t *b = NULL;

    if (elements != 0) {
        a = calloc(elements, sizeof(*a));
        b = calloc(elements, sizeof(*b));

        if (a == NULL || b == NULL) {
            free(a);
            free(b);
            fprintf(stderr, "Allocation failed\n");
            exit(EXIT_FAILURE);
        }
    }

    for (size_t i = 0; i < n; ++i) {
        for (size_t j = 0; j < n; ++j) {

            a[i * ld + j] =
                (int32_t)((i + j) % 17) - 8;

            b[i * ld + j] =
                (int32_t)((2 * i + j) % 13) - 6;
        }
    }

    printf("\n=== n=%zu, ld=%zu ===\n", n, ld);

    LabArgs args = {
        .tag = LAB_TAG,
        .a = a,
        .b = b,
        .rows = n,
        .cols = n,
        .ld = ld,
        .callback = NULL,
        .ctx = NULL
    };

    /* Reference without callback */
    TraceResult tr = trace_ref(&args);

    ProductTraceResult pr =
        trace_product_ref(&args);

    HostileContext ctx = {0, 0, 0};

    args.callback = hostile_callback;
    args.ctx = &ctx;

    /* Reference trace */
    TraceResult r = trace_ref(&args);

    report("trace_ref",
        r.status == LAB_OK &&
        r.status == tr.status &&
        r.value == tr.value &&
        valid_context(&ctx, n),
        &ctx);

    /* ASM trace */
    ctx = (HostileContext){0, 0, 0};

    r = trace_asm(&args);

    report("trace_asm",
        r.status == LAB_OK &&
        r.status == tr.status &&
        r.value == tr.value &&
        valid_context(&ctx, n),
        &ctx);

    /* Inline ASM trace */
    ctx = (HostileContext){0, 0, 0};

    r = trace_inline(&args);

    report("trace_inline",
        r.status == LAB_OK &&
        r.status == tr.status &&
        r.value == tr.value &&
        valid_context(&ctx, n),
        &ctx);

    /* Reference product */
    ctx = (HostileContext){0, 0, 0};

    ProductTraceResult p =
        trace_product_ref(&args);

    report("trace_product_ref",
        p.status == LAB_OK &&
        p.status == pr.status &&
        p.value == pr.value &&
        valid_context(&ctx, n * n),
        &ctx);

    /* ASM product */
    ctx = (HostileContext){0, 0, 0};

    p = trace_product_asm(&args);

    report("trace_product_asm",
        p.status == LAB_OK &&
        p.status == pr.status &&
        p.value == pr.value &&
        valid_context(&ctx, n * n),
        &ctx);

    /* Inline ASM product */
    ctx = (HostileContext){0, 0, 0};

    p = trace_product_inline(&args);

    report("trace_product_inline",
        p.status == LAB_OK &&
        p.status == pr.status &&
        p.value == pr.value &&
        valid_context(&ctx, n * n),
        &ctx);

    free(a);
    free(b);
}

int main(void)
{
    size_t sizes[] = {
        0, 1, 3, 63, 64, 65, 128
    };

    size_t count =
        sizeof(sizes) / sizeof(sizes[0]);

    for (size_t i = 0; i < count; ++i)
        test_size(sizes[i]);

    printf("\n--------------------------\n");
    printf("Total hostile callback tests: %d\n",
           passed + failed);
    printf("Passed: %d\n", passed);
    printf("Failed: %d\n", failed);

    if (failed == 0)
        printf("ALL HOSTILE CALLBACK TESTS PASSED\n");

    return failed == 0
        ? EXIT_SUCCESS
        : EXIT_FAILURE;
}
