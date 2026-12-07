#include "lab.h"

#include <stdio.h>
#include <stdint.h>
#include <stdlib.h>

typedef TraceResult (*TraceFn)(
    const LabArgs *
);

typedef ProductTraceResult (*ProductFn)(
    const LabArgs *
);

extern int check_trace_abi(
    TraceFn fn,
    const LabArgs *args
);

extern int check_product_abi(
    ProductFn fn,
    const LabArgs *args
);

static int passed = 0;
static int failed = 0;

static void report(
    const char *name,
    int mask
)
{
    if (mask == 0) {
        printf("PASS: %s\n", name);
        ++passed;
        return;
    }

    printf("FAIL: %s\n", name);

    if (mask & 1)
        printf("  RBX corrupted\n");

    if (mask & 2)
        printf("  RBP corrupted\n");

    if (mask & 4)
        printf("  R12 corrupted\n");

    if (mask & 8)
        printf("  R13 corrupted\n");

    if (mask & 16)
        printf("  R14 corrupted\n");

    if (mask & 32)
        printf("  R15 corrupted\n");

    ++failed;
}

static void progress(
    size_t done,
    void *ctx
)
{
    size_t *last = ctx;
    *last = done;
}

static void run_tests(
    const LabArgs *args
)
{
    report(
        "trace_ref",
        check_trace_abi(trace_ref, args)
    );

    report(
        "trace_asm",
        check_trace_abi(trace_asm, args)
    );

    report(
        "trace_inline",
        check_trace_abi(trace_inline, args)
    );

    report(
        "trace_product_ref",
        check_product_abi(
            trace_product_ref, args
        )
    );

    report(
        "trace_product_asm",
        check_product_abi(
            trace_product_asm, args
        )
    );

    report(
        "trace_product_inline",
        check_product_abi(
            trace_product_inline, args
        )
    );
}

int main(void)
{
    int32_t a[] = {
        1, 2, 3, 0,
        4, 5, 6, 0,
        7, 8, 9, 0
    };

    int32_t b[] = {
        9, 8, 7, 0,
        6, 5, 4, 0,
        3, 2, 1, 0
    };

    size_t last = 0;

    LabArgs args = {
        .tag = LAB_TAG,
        .a = a,
        .b = b,
        .rows = 3,
        .cols = 3,
        .ld = 4,
        .callback = NULL,
        .ctx = NULL
    };

    printf("=== Without callback ===\n");
    run_tests(&args);

    printf("\n=== With callback ===\n");

    args.callback = progress;
    args.ctx = &last;

    run_tests(&args);

    printf("\n=== Empty matrices ===\n");

    args.rows = 0;
    args.cols = 0;
    args.ld = 0;
    args.a = NULL;
    args.b = NULL;

    run_tests(&args);

    printf("\n=== Invalid arguments ===\n");

    args.tag = 0;

    run_tests(&args);

    printf("\n------------------------\n");
    printf("Total ABI tests: %d\n",
           passed + failed);
    printf("Passed: %d\n", passed);
    printf("Failed: %d\n", failed);

    if (failed == 0)
        printf("ALL ABI TESTS PASSED\n");

    return failed == 0
        ? EXIT_SUCCESS
        : EXIT_FAILURE;
}
