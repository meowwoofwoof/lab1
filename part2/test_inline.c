#include "lab.h"
#include <stdio.h>
#include <stdint.h>
#include <stdlib.h>

static int passed = 0;
static int failed = 0;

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

/* Compare ordinary trace */
static void compare_trace(
    const char *name,
    const LabArgs *args
)
{
    TraceResult ref = trace_ref(args);
    TraceResult asm_result = trace_inline(args);

    check(name,
          ref.status == asm_result.status &&
          ref.value == asm_result.value);
}

/* Compare product trace */
static void compare_product(
    const char *name,
    const LabArgs *args
)
{
    ProductTraceResult ref =
        trace_product_ref(args);

    ProductTraceResult asm_result =
        trace_product_inline(args);

    check(name,
          ref.status == asm_result.status &&
          ref.value == asm_result.value);
}

/* Callback state */
typedef struct {
    size_t last;
    size_t calls;
    int valid;
} ProgressState;

static void progress(size_t done, void *ctx)
{
    ProgressState *state = ctx;

    if (done < state->last ||
        done - state->last > LAB_BLOCK_SIZE) {
        state->valid = 0;
    }

    state->last = done;
    ++state->calls;
}

int main(void)
{
    int32_t a[] = {
        1, 2,
        3, 4
    };

    int32_t b[] = {
        5, 6,
        7, 8
    };

    LabArgs args = {
        .tag = LAB_TAG,
        .a = a,
        .b = b,
        .rows = 2,
        .cols = 2,
        .callback = NULL,
        .ctx = NULL,
        .ld = 2
    };

    compare_trace("Ordinary trace", &args);
    compare_product("Ordinary product trace", &args);

    /* Negative values */
    int32_t negative[] = {
        -5, 2,
         3, -7
    };

    args.a = negative;

    compare_trace("Negative trace", &args);
    compare_product("Negative product", &args);

    /* Padded matrices */
    int32_t padded_a[] = {
        1, 2, 999, 999,
        3, 4, 999, 999
    };

    int32_t padded_b[] = {
        5, 6, 999, 999,
        7, 8, 999, 999
    };

    args.a = padded_a;
    args.b = padded_b;
    args.ld = 4;

    compare_trace("Trace with ld > n", &args);
    compare_product("Product with ld > n", &args);

    /* Extreme values */
    int32_t extreme[] = {
        INT32_MIN, INT32_MIN,
        INT32_MIN, INT32_MIN
    };

    args.a = extreme;
    args.b = extreme;
    args.ld = 2;

    compare_trace("INT32_MIN trace", &args);
    compare_product("128-bit product", &args);

    int32_t maximum[] = {
        INT32_MAX, INT32_MAX,
        INT32_MAX, INT32_MAX
    };

    args.a = maximum;
    args.b = maximum;

    compare_trace("INT32_MAX trace", &args);
    compare_product("INT32_MAX product", &args);

    args.b = extreme;

    compare_product("Negative 128-bit product", &args);

    /* Single element */
    int32_t single[] = {42};

    args.a = single;
    args.b = single;
    args.rows = 1;
    args.cols = 1;
    args.ld = 1;

    compare_trace("Single element trace", &args);
    compare_product("Single element product", &args);

    /* Empty matrix */
    args.a = NULL;
    args.b = NULL;
    args.rows = 0;
    args.cols = 0;
    args.ld = 0;

    compare_trace("Empty trace", &args);
    compare_product("Empty product", &args);

    /* Invalid arguments */
    args.a = a;
    args.b = b;
    args.rows = 2;
    args.cols = 2;
    args.ld = 2;

    args.tag = 999;

    compare_trace("Invalid tag trace", &args);
    compare_product("Invalid tag product", &args);

    args.tag = LAB_TAG;
    args.cols = 3;

    compare_trace("Non-square trace", &args);
    compare_product("Non-square product", &args);

    args.cols = 2;
    args.ld = 1;

    compare_trace("Invalid ld trace", &args);
    compare_product("Invalid ld product", &args);

    compare_trace("NULL arguments trace", NULL);
    compare_product("NULL arguments product", NULL);

    args.ld = 2;
    args.a = NULL;

    compare_trace("NULL matrix A", &args);
    compare_product("NULL product matrix A", &args);

    args.a = a;
    args.b = NULL;

    compare_product("NULL matrix B", &args);

    /* Storage size overflow */
    args.a = a;
    args.b = b;
    args.rows = SIZE_MAX;
    args.cols = SIZE_MAX;
    args.ld = SIZE_MAX;

    compare_trace("Storage overflow trace", &args);
    compare_product("Storage overflow product", &args);

    /* Callback checks */
    ProgressState state = {0, 0, 1};

    args.a = a;
    args.b = b;
    args.rows = 2;
    args.cols = 2;
    args.ld = 2;
    args.callback = progress;
    args.ctx = &state;

    TraceResult tr = trace_inline(&args);

    check("Trace callback",
          tr.status == LAB_OK &&
          tr.value == 5 &&
          state.valid &&
          state.last == 2 &&
          state.calls == 1);

    state = (ProgressState){0, 0, 1};

    ProductTraceResult pr =
        trace_product_inline(&args);

    check("Product callback",
          pr.status == LAB_OK &&
          pr.value == 69 &&
          state.valid &&
          state.last == 4 &&
          state.calls == 1);

    /* Callback across multiple blocks */
    size_t n = 100;

    int32_t *large_a = calloc(n * n, sizeof(int32_t));
    int32_t *large_b = calloc(n * n, sizeof(int32_t));

    if (large_a == NULL || large_b == NULL) {
        free(large_a);
        free(large_b);
        fprintf(stderr, "Allocation failed\n");
        return EXIT_FAILURE;
    }

    for (size_t i = 0; i < n * n; ++i) {
        large_a[i] = 1;
        large_b[i] = 1;
    }

    args.a = large_a;
    args.b = large_b;
    args.rows = n;
    args.cols = n;
    args.ld = n;

    state = (ProgressState){0, 0, 1};

    pr = trace_product_inline(&args);

    check("Multiple callback blocks",
          pr.status == LAB_OK &&
          pr.value == 10000 &&
          state.valid &&
          state.last == 10000 &&
          state.calls == 3);

    free(large_a);
    free(large_b);

    /* Empty callback */
    args.a = NULL;
    args.b = NULL;
    args.rows = 0;
    args.cols = 0;
    args.ld = 0;

    state = (ProgressState){0, 0, 1};

    tr = trace_inline(&args);

    check("Empty trace callback",
          tr.status == LAB_OK &&
          tr.value == 0 &&
          state.valid &&
          state.last == 0 &&
          state.calls == 1);

    state = (ProgressState){0, 0, 1};

    pr = trace_product_inline(&args);

    check("Empty product callback",
          pr.status == LAB_OK &&
          pr.value == 0 &&
          state.valid &&
          state.last == 0 &&
          state.calls == 1);

    /* Summary */
    printf("\n----------------------\n");
    printf("Total tests: %d\n", passed + failed);
    printf("Passed: %d\n", passed);
    printf("Failed: %d\n", failed);

    return failed == 0 ? EXIT_SUCCESS : EXIT_FAILURE;
}
