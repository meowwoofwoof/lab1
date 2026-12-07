#define _POSIX_C_SOURCE 200809L

#include "lab.h"
#include "rng.h"

#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <time.h>

#define REPEATS 7

typedef TraceResult (*TraceFn)(
    const LabArgs *
);

typedef ProductTraceResult (*ProductFn)(
    const LabArgs *
);

static volatile uint64_t sink;

/* Monotonic time in nanoseconds */
static uint64_t now_ns(void)
{
    struct timespec ts;

    if (clock_gettime(
            CLOCK_MONOTONIC, &ts) != 0) {

        perror("clock_gettime");
        exit(EXIT_FAILURE);
    }

    return (uint64_t)ts.tv_sec *
           UINT64_C(1000000000) +
           (uint64_t)ts.tv_nsec;
}

/* Compare measurements */
static int compare_double(
    const void *a,
    const void *b
)
{
    double x = *(const double *)a;
    double y = *(const double *)b;

    return (x > y) - (x < y);
}

/* Calculate median */
static double median(double *values)
{
    qsort(
        values,
        REPEATS,
        sizeof(double),
        compare_double
    );

    return values[REPEATS / 2];
}

/* Benchmark ordinary trace */
static double bench_trace(
    TraceFn fn,
    const LabArgs *args,
    size_t iterations,
    int64_t expected
)
{
    double samples[REPEATS];

    TraceResult warmup = fn(args);

    if (warmup.status != LAB_OK ||
        warmup.value != expected) {

        fprintf(stderr, "Incorrect trace\n");
        exit(EXIT_FAILURE);
    }

    for (size_t r = 0; r < REPEATS; ++r) {

        uint64_t start = now_ns();

        for (size_t i = 0;
             i < iterations; ++i) {

            TraceResult result = fn(args);

            sink ^= (uint64_t)result.value;
        }

        uint64_t finish = now_ns();

        samples[r] =
            (double)(finish - start) /
            (double)iterations;
    }

    return median(samples);
}

/* Benchmark trace of product */
static double bench_product(
    ProductFn fn,
    const LabArgs *args,
    size_t iterations,
    __int128 expected
)
{
    double samples[REPEATS];

    ProductTraceResult warmup = fn(args);

    if (warmup.status != LAB_OK ||
        warmup.value != expected) {

        fprintf(stderr, "Incorrect product\n");
        exit(EXIT_FAILURE);
    }

    for (size_t r = 0; r < REPEATS; ++r) {

        uint64_t start = now_ns();

        for (size_t i = 0;
             i < iterations; ++i) {

            ProductTraceResult result =
                fn(args);

            sink ^= (uint64_t)result.value;
        }

        uint64_t finish = now_ns();

        samples[r] =
            (double)(finish - start) /
            (double)iterations;
    }

    return median(samples);
}

/* Print comparison table */
static void print_results(
    const char *operation,
    double ref,
    double as,
    double in
)
{
    printf("\n%s\n", operation);

    printf("%-12s %15s %12s\n",
           "Method", "Time (ns)", "Speedup");

    printf("%-12s %15.2f %11.3fx\n",
           "C", ref, 1.0);

    printf("%-12s %15.2f %11.3fx\n",
           "NASM", as, ref / as);

    printf("%-12s %15.2f %11.3fx\n",
           "Inline ASM", in, ref / in);
}

static void benchmark_size(size_t n)
{
    size_t ld = n + 3;
    size_t elements = n * ld;

    int32_t *a =
        calloc(elements, sizeof(*a));

    int32_t *b =
        calloc(elements, sizeof(*b));

    if (a == NULL || b == NULL) {

        free(a);
        free(b);

        fprintf(stderr, "Allocation failed\n");
        exit(EXIT_FAILURE);
    }

    uint64_t state = 42;

    fill_matrix(
        a, n, n, ld,
        -100, 100, &state
    );

    fill_matrix(
        b, n, n, ld,
        -100, 100, &state
    );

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

    TraceResult tr = trace_ref(&args);

    ProductTraceResult pr =
        trace_product_ref(&args);

    if (tr.status != LAB_OK ||
        pr.status != LAB_OK) {

        fprintf(stderr, "Reference failed\n");
        free(a);
        free(b);
        exit(EXIT_FAILURE);
    }

    size_t trace_iterations =
        1000000 / n;

    size_t product_iterations =
        1000000 / (n * n);

    if (trace_iterations < 10)
        trace_iterations = 10;

    if (product_iterations < 3)
        product_iterations = 3;

    printf("\n============================\n");
    printf("Matrix: %zu x %zu\n", n, n);
    printf("LD: %zu\n", ld);
    printf("Trace iterations: %zu\n",
           trace_iterations);
    printf("Product iterations: %zu\n",
           product_iterations);

    double tr_ref = bench_trace(
        trace_ref, &args,
        trace_iterations, tr.value
    );

    double tr_asm = bench_trace(
        trace_asm, &args,
        trace_iterations, tr.value
    );

    double tr_inline = bench_trace(
        trace_inline, &args,
        trace_iterations, tr.value
    );

    print_results(
        "Ordinary trace",
        tr_ref, tr_asm, tr_inline
    );

    double pr_ref = bench_product(
        trace_product_ref, &args,
        product_iterations, pr.value
    );

    double pr_asm = bench_product(
        trace_product_asm, &args,
        product_iterations, pr.value
    );

    double pr_inline = bench_product(
        trace_product_inline, &args,
        product_iterations, pr.value
    );

    print_results(
        "Trace of product",
        pr_ref, pr_asm, pr_inline
    );

    free(a);
    free(b);
}

int main(void)
{
    size_t sizes[] = {
        16, 64, 128, 256, 512
    };

    size_t count =
        sizeof(sizes) / sizeof(sizes[0]);

    printf("Matrix benchmark\n");
    printf("Seed: 42\n");
    printf("Repeats: %d\n", REPEATS);
    printf("Measurement: median\n");
    printf("Callback: disabled\n");

    for (size_t i = 0; i < count; ++i)
        benchmark_size(sizes[i]);

    printf("\nBENCHMARK COMPLETED\n");

    return EXIT_SUCCESS;
}
