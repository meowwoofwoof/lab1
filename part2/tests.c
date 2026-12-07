#include "lab.h"
#include <stdio.h>
#include <stdint.h>
#include <stdlib.h>

static int passed = 0;
static int failed = 0;

/* Check test result */
static void check(const char *name, int condition)
{
    if (condition) {
        printf("PASS: %s\n", name);
        ++passed;
    } else {
        printf("FAIL: %s\n", name);
        ++failed;
    }
}

/* Progress callback */
static void progress(size_t done, void *ctx)
{
    size_t *last_done = ctx;
    *last_done = done;
}

/* Tests */
int main(void)
{
    /* Test 1: ordinary matrix */
    int32_t a[] = {
        2, 4, 5,
        1, 3, 7,
        8, 6, 9
    };

    LabArgs args = {
        .tag = LAB_TAG,
        .a = a,
        .b = NULL,
        .rows = 3,
        .cols = 3,
        .callback = NULL,
        .ctx = NULL,
        .ld = 3
    };

    TraceResult r = trace_ref(&args);

    check("Ordinary matrix",
          r.status == LAB_OK && r.value == 14);

    /* Test 2: matrix with negative values */
    int32_t negative[] = {
        -5, 2,
         3, -7
    };

    args.a = negative;
    args.rows = 2;
    args.cols = 2;
    args.ld = 2;

    r = trace_ref(&args);

    check("Negative values",
          r.status == LAB_OK && r.value == -12);

    /* Test 3: matrix with ld > n */
    int32_t padded[] = {
        1, 2, 999, 999,
        3, 4, 999, 999
    };

    args.a = padded;
    args.ld = 4;

    r = trace_ref(&args);

    check("Matrix with ld > n",
          r.status == LAB_OK && r.value == 5);

    /* Test 4: product trace */
    int32_t matrix_a[] = {
        1, 2,
        3, 4
    };

    int32_t matrix_b[] = {
        5, 6,
        7, 8
    };

    args.a = matrix_a;
    args.b = matrix_b;
    args.ld = 2;

    ProductTraceResult pr =
        trace_product_ref(&args);

    check("Product trace",
          pr.status == LAB_OK && pr.value == 69);

    /* Test 5: product trace with padding */
    int32_t padded_b[] = {
        5, 6, 999, 999,
        7, 8, 999, 999
    };

    args.a = padded;
    args.b = padded_b;
    args.ld = 4;

    pr = trace_product_ref(&args);

    check("Product trace with ld > n",
          pr.status == LAB_OK && pr.value == 69);

    /* Test 6: empty matrix */
    args.rows = 0;
    args.cols = 0;
    args.ld = 0;
    args.a = NULL;
    args.b = NULL;

    r = trace_ref(&args);

    check("Empty matrix",
          r.status == LAB_OK && r.value == 0);

    pr = trace_product_ref(&args);

    check("Empty product",
          pr.status == LAB_OK && pr.value == 0);

    /* Test 7: one element */
    int32_t single[] = {42};

    args.a = single;
    args.rows = 1;
    args.cols = 1;
    args.ld = 1;

    r = trace_ref(&args);

    check("Single element",
          r.status == LAB_OK && r.value == 42);

    /* Test 8: invalid tag */
    args.tag = 999;

    r = trace_ref(&args);

    check("Invalid tag",
          r.status == LAB_EBADARG);

    args.tag = LAB_TAG;

    /* Test 9: invalid dimensions */
    args.rows = 2;
    args.cols = 3;
    args.ld = 3;

    r = trace_ref(&args);

    check("Non-square matrix",
          r.status == LAB_EBADARG);

    /* Test 10: invalid ld */
    args.rows = 2;
    args.cols = 2;
    args.ld = 1;

    r = trace_ref(&args);

    check("Invalid ld",
          r.status == LAB_EBADARG);

    /* Test 11: NULL structure */
    r = trace_ref(NULL);

    check("NULL arguments",
          r.status == LAB_EBADARG);

    /* Test 12: maximum int32 values */
    int32_t maximum[] = {
        INT32_MAX, 0,
        0, INT32_MAX
    };

    args.a = maximum;
    args.rows = 2;
    args.cols = 2;
    args.ld = 2;

    r = trace_ref(&args);

    check("INT32_MAX values",
          r.status == LAB_OK &&
          r.value == 4294967294LL);

    /* Test 13: minimum int32 values */
    int32_t minimum[] = {
        INT32_MIN, 0,
        0, INT32_MIN
    };

    args.a = minimum;

    r = trace_ref(&args);

    check("INT32_MIN values",
          r.status == LAB_OK &&
          r.value == -4294967296LL);

    /* Test 14: 128-bit product result */
    int32_t extreme[] = {
        INT32_MIN, INT32_MIN,
        INT32_MIN, INT32_MIN
    };

    args.a = extreme;
    args.b = extreme;

    pr = trace_product_ref(&args);

    check("128-bit product result",
          pr.status == LAB_OK &&
          pr.value == ((__int128)1 << 64));

    /* Test 15: callback */
    size_t last_done = 0;

    args.a = matrix_a;
    args.b = matrix_b;
    args.callback = progress;
    args.ctx = &last_done;

    r = trace_ref(&args);

    check("Trace callback",
          r.status == LAB_OK &&
          r.value == 5 &&
          last_done == 2);

    last_done = 0;

    pr = trace_product_ref(&args);

    check("Product callback",
          pr.status == LAB_OK &&
          pr.value == 69 &&
          last_done == 4);

    /* Summary */
    printf("\n----------------------\n");
    printf("Total tests: %d\n", passed + failed);
    printf("Passed: %d\n", passed);
    printf("Failed: %d\n", failed);

    return failed == 0 ? EXIT_SUCCESS : EXIT_FAILURE;
}
