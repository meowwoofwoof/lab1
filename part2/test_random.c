#include "lab.h"
#include "rng.h"

#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <inttypes.h>
#include <errno.h>

#define TEST_COUNT 100000
#define MAX_N 16
#define MAX_LD 24

/* Callback state */
typedef struct {
    size_t last;
    size_t calls;
    int valid;
} ProgressState;

/* Verify callback progress */
static void progress(size_t done, void *ctx)
{
    ProgressState *s = ctx;

    if (done < s->last ||
        done - s->last > LAB_BLOCK_SIZE)
        s->valid = 0;

    s->last = done;
    ++s->calls;
}

/* Verify final callback state */
static int valid_progress(
    const ProgressState *s,
    size_t expected
)
{
    size_t calls = expected / LAB_BLOCK_SIZE;

    if (expected == 0 ||
        expected % LAB_BLOCK_SIZE != 0)
        ++calls;

    return s->valid &&
           s->last == expected &&
           s->calls == calls;
}

/* Compare all trace implementations */
static int compare_trace(LabArgs *args)
{
    ProgressState s = {0, 0, 1};

    args->ctx = &s;

    TraceResult ref = trace_ref(args);
    int ref_ok = valid_progress(&s, args->rows);

    s = (ProgressState){0, 0, 1};

    TraceResult a = trace_asm(args);
    int asm_ok = valid_progress(&s, args->rows);

    s = (ProgressState){0, 0, 1};

    TraceResult in = trace_inline(args);
    int inline_ok = valid_progress(&s, args->rows);

    args->ctx = NULL;

    return ref.status == LAB_OK &&
           ref.status == a.status &&
           ref.status == in.status &&
           ref.value == a.value &&
           ref.value == in.value &&
           ref_ok && asm_ok && inline_ok;
}

/* Compare all product implementations */
static int compare_product(LabArgs *args)
{
    ProgressState s = {0, 0, 1};

    size_t total = args->rows * args->cols;

    args->ctx = &s;

    ProductTraceResult ref =
        trace_product_ref(args);

    int ref_ok = valid_progress(&s, total);

    s = (ProgressState){0, 0, 1};

    ProductTraceResult a =
        trace_product_asm(args);

    int asm_ok = valid_progress(&s, total);

    s = (ProgressState){0, 0, 1};

    ProductTraceResult in =
        trace_product_inline(args);

    int inline_ok = valid_progress(&s, total);

    args->ctx = NULL;

    return ref.status == LAB_OK &&
           ref.status == a.status &&
           ref.status == in.status &&
           ref.value == a.value &&
           ref.value == in.value &&
           ref_ok && asm_ok && inline_ok;
}

int main(int argc, char **argv)
{
    uint64_t seed = UINT64_C(123456789);

    if (argc > 2) {
        fprintf(stderr, "Invalid arguments\n");
        return EXIT_FAILURE;
    }

    if (argc == 2) {
        char *end;
        errno = 0;

        if (argv[1][0] < '0' ||
            argv[1][0] > '9') {
            fprintf(stderr, "Invalid seed\n");
            return EXIT_FAILURE;
        }

        seed = strtoull(argv[1], &end, 10);

        if (errno != 0 || *end != '\0') {
            fprintf(stderr, "Invalid seed\n");
            return EXIT_FAILURE;
        }
    }

    uint64_t state = seed;

    printf("Seed: %" PRIu64 "\n", seed);

    int32_t a[MAX_N * MAX_LD];
    int32_t b[MAX_N * MAX_LD];

    size_t trace_passed = 0;
    size_t product_passed = 0;

    for (size_t t = 0; t < TEST_COUNT; ++t) {

        size_t n = (size_t)rng_range(
            &state, 0, MAX_N
        );

        size_t ld = n + (size_t)rng_range(
            &state, 0, 8
        );

        /* Initialize padding */
        for (size_t i = 0;
             i < MAX_N * MAX_LD; ++i) {

            a[i] = INT32_MAX;
            b[i] = INT32_MIN;
        }

        int32_t min;
        int32_t max;

        /* Different value ranges */
        switch (t % 6) {
            case 0:
                min = INT32_MIN;
                max = INT32_MAX;
                break;

            case 1:
                min = -100;
                max = 100;
                break;

            case 2:
                min = INT32_MIN;
                max = INT32_MIN;
                break;

            case 3:
                min = INT32_MAX;
                max = INT32_MAX;
                break;

            case 4:
                min = 0;
                max = 0;
                break;

            default:
                min = -1;
                max = 1;
                break;
        }

        fill_matrix(
            a, n, n, ld,
            min, max, &state
        );

        fill_matrix(
            b, n, n, ld,
            min, max, &state
        );

        LabArgs args = {
            .tag = LAB_TAG,
            .a = a,
            .b = b,
            .rows = n,
            .cols = n,
            .callback = progress,
            .ctx = NULL,
            .ld = ld
        };

        if (!compare_trace(&args)) {
            fprintf(stderr,
                "FAIL: trace, test=%zu, "
                "n=%zu, ld=%zu, seed=%" PRIu64 "\n",
                t, n, ld, seed);

            return EXIT_FAILURE;
        }

        ++trace_passed;

        if (!compare_product(&args)) {
            fprintf(stderr,
                "FAIL: product, test=%zu, "
                "n=%zu, ld=%zu, seed=%" PRIu64 "\n",
                t, n, ld, seed);

            return EXIT_FAILURE;
        }

        ++product_passed;

        if ((t + 1) % 10000 == 0) {
            printf("Completed: %zu / %d\n",
                   t + 1, TEST_COUNT);
        }
    }

    printf("\n--------------------------\n");
    printf("Random input sets: %d\n", TEST_COUNT);
    printf("Trace passed: %zu\n", trace_passed);
    printf("Product passed: %zu\n", product_passed);

    printf("Total comparisons: %zu\n",
           trace_passed + product_passed);

    printf("Failed: 0\n");
    printf("ALL RANDOM TESTS PASSED\n");

    return EXIT_SUCCESS;
}
