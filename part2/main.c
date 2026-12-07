#include "lab.h"
#include "rng.h"

#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <stdbool.h>
#include <string.h>
#include <errno.h>
#include <time.h>
#include <inttypes.h>

typedef struct {
    size_t rows;
    size_t cols;
    size_t ld;
    int32_t min;
    int32_t max;
    uint64_t seed;
    bool seed_set;
    bool ld_set;
    bool quiet;
    bool product;
    const char *impl;
} Options;

/* Print command-line help */
static void usage(const char *program)
{
    printf("Usage: %s [options]\n", program);
    printf("  --rows N       Number of rows\n");
    printf("  --cols N       Number of columns\n");
    printf("  --ld N         Leading dimension\n");
    printf("  --min N        Minimum value\n");
    printf("  --max N        Maximum value\n");
    printf("  --seed N       Random seed\n");
    printf("  --impl NAME    asm, inline, ref\n");
    printf("  --product      Trace of matrix product\n");
    printf("  --quiet        Suppress matrix output\n");
    printf("  --help         Show help\n");
}

/* Parse unsigned integer */
static bool parse_u64(
    const char *text,
    uint64_t *result
)
{
    if (text[0] < '0' || text[0] > '9')
        return false;

    errno = 0;
    char *end;

    unsigned long long value =
        strtoull(text, &end, 10);

    if (errno != 0 || *end != '\0')
        return false;

    *result = (uint64_t)value;

    return true;
}

/* Parse size_t */
static bool parse_size(
    const char *text,
    size_t *result
)
{
    uint64_t value;

    if (!parse_u64(text, &value))
        return false;

    if (value > SIZE_MAX)
        return false;

    *result = (size_t)value;

    return true;
}

/* Parse signed int32_t */
static bool parse_i32(
    const char *text,
    int32_t *result
)
{
    errno = 0;
    char *end;

    long long value =
        strtoll(text, &end, 10);

    if (errno != 0 ||
        end == text ||
        *end != '\0' ||
        value < INT32_MIN ||
        value > INT32_MAX)
        return false;

    *result = (int32_t)value;

    return true;
}

/* Parse command-line options */
static bool parse_options(
    int argc,
    char **argv,
    Options *o
)
{
    for (int i = 1; i < argc; ++i) {

        const char *arg = argv[i];

        if (strcmp(arg, "--quiet") == 0) {
            o->quiet = true;
            continue;
        }

        if (strcmp(arg, "--product") == 0) {
            o->product = true;
            continue;
        }

        if (i + 1 >= argc)
            return false;

        const char *value = argv[++i];

        if (strcmp(arg, "--rows") == 0) {
            if (!parse_size(value, &o->rows))
                return false;

        } else if (strcmp(arg, "--cols") == 0) {
            if (!parse_size(value, &o->cols))
                return false;

        } else if (strcmp(arg, "--ld") == 0) {
            if (!parse_size(value, &o->ld))
                return false;

            o->ld_set = true;

        } else if (strcmp(arg, "--min") == 0) {
            if (!parse_i32(value, &o->min))
                return false;

        } else if (strcmp(arg, "--max") == 0) {
            if (!parse_i32(value, &o->max))
                return false;

        } else if (strcmp(arg, "--seed") == 0) {
            if (!parse_u64(value, &o->seed))
                return false;

            o->seed_set = true;

        } else if (strcmp(arg, "--impl") == 0) {
            o->impl = value;

        } else {
            return false;
        }
    }

    if (!o->ld_set)
        o->ld = o->cols;

    if (!o->seed_set)
        o->seed = (uint64_t)time(NULL);

    if (o->min > o->max)
        return false;

    if (o->rows != o->cols)
        return false;

    if (o->ld < o->cols)
        return false;

    if (strcmp(o->impl, "asm") != 0 &&
        strcmp(o->impl, "inline") != 0 &&
        strcmp(o->impl, "ref") != 0)
        return false;

    return true;
}

/* Check allocation size */
static bool matrix_size(
    size_t rows,
    size_t ld,
    size_t *bytes
)
{
    size_t elements;

    if (__builtin_mul_overflow(
            rows, ld, &elements))
        return false;

    if (__builtin_mul_overflow(
            elements, sizeof(int32_t), bytes))
        return false;

    return true;
}

/* Print signed 128-bit integer */
static void print_i128(__int128 value)
{
    unsigned __int128 number;

    if (value < 0) {
        putchar('-');

        number =
            0 - (unsigned __int128)value;
    } else {
        number = (unsigned __int128)value;
    }

    char digits[40];
    size_t count = 0;

    do {
        digits[count++] =
            '0' + (unsigned)(number % 10);

        number /= 10;

    } while (number != 0);

    while (count > 0)
        putchar(digits[--count]);
}

/* Print matrix */
static void print_matrix(
    const char *name,
    const int32_t *a,
    size_t rows,
    size_t cols,
    size_t ld
)
{
    printf("%s:\n", name);

    for (size_t i = 0; i < rows; ++i) {

        for (size_t j = 0; j < cols; ++j) {

            printf("%" PRId32 " ",
                   a[i * ld + j]);
        }

        putchar('\n');
    }
}

/* Progress callback */
static void progress(size_t done, void *ctx)
{
    size_t *last = ctx;
    *last = done;
}

/* Convert status to text */
static const char *status_name(LabStatus status)
{
    switch (status) {
        case LAB_OK:
            return "LAB_OK";

        case LAB_EEMPTY:
            return "LAB_EEMPTY";

        case LAB_EOVERFLOW:
            return "LAB_EOVERFLOW";

        case LAB_EBADARG:
            return "LAB_EBADARG";

        default:
            return "UNKNOWN";
    }
}

/* Select trace implementation */
static TraceResult run_trace(
    const LabArgs *args,
    const char *impl
)
{
    if (strcmp(impl, "asm") == 0)
        return trace_asm(args);

    if (strcmp(impl, "inline") == 0)
        return trace_inline(args);

    return trace_ref(args);
}

/* Select product implementation */
static ProductTraceResult run_product(
    const LabArgs *args,
    const char *impl
)
{
    if (strcmp(impl, "asm") == 0)
        return trace_product_asm(args);

    if (strcmp(impl, "inline") == 0)
        return trace_product_inline(args);

    return trace_product_ref(args);
}

int main(int argc, char **argv)
{
    Options o = {
        .rows = 3,
        .cols = 3,
        .ld = 3,
        .min = -10,
        .max = 10,
        .seed = 0,
        .seed_set = false,
        .ld_set = false,
        .quiet = false,
        .product = false,
        .impl = "asm"
    };

    if (argc == 2 &&
        strcmp(argv[1], "--help") == 0) {

        usage(argv[0]);
        return EXIT_SUCCESS;
    }

    if (!parse_options(argc, argv, &o)) {
        fprintf(stderr, "Invalid arguments\n");
        usage(argv[0]);
        return EXIT_FAILURE;
    }

    size_t bytes;

    if (!matrix_size(o.rows, o.ld, &bytes)) {
        fprintf(stderr, "Matrix size overflow\n");
        return EXIT_FAILURE;
    }

    int32_t *a = NULL;
    int32_t *b = NULL;

    if (bytes != 0) {

        a = calloc(1, bytes);

        if (o.product)
            b = calloc(1, bytes);

        if (a == NULL ||
            (o.product && b == NULL)) {

            fprintf(stderr, "Allocation failed\n");

            free(a);
            free(b);

            return EXIT_FAILURE;
        }
    }

    uint64_t state = o.seed;

    fill_matrix(
        a, o.rows, o.cols, o.ld,
        o.min, o.max, &state
    );

    if (o.product) {
        fill_matrix(
            b, o.rows, o.cols, o.ld,
            o.min, o.max, &state
        );
    }

    printf("Seed: %" PRIu64 "\n", o.seed);
    printf("Rows: %zu\n", o.rows);
    printf("Cols: %zu\n", o.cols);
    printf("LD: %zu\n", o.ld);
    printf("Implementation: %s\n", o.impl);

    if (!o.quiet) {

        print_matrix(
            "Matrix A",
            a, o.rows, o.cols, o.ld
        );

        if (o.product) {
            print_matrix(
                "Matrix B",
                b, o.rows, o.cols, o.ld
            );
        }
    }

    size_t last_done = 0;

    LabArgs args = {
        .tag = LAB_TAG,
        .a = a,
        .b = b,
        .rows = o.rows,
        .cols = o.cols,
        .callback = progress,
        .ctx = &last_done,
        .ld = o.ld
    };

    LabStatus status;

    if (o.product) {

        ProductTraceResult r =
            run_product(&args, o.impl);

        status = r.status;

        printf("Status: %s\n",
               status_name(status));

        if (status == LAB_OK) {
            printf("Result: ");
            print_i128(r.value);
            putchar('\n');
        }

    } else {

        TraceResult r =
            run_trace(&args, o.impl);

        status = r.status;

        printf("Status: %s\n",
               status_name(status));

        if (status == LAB_OK)
            printf("Result: %" PRId64 "\n",
                   r.value);
    }

    printf("Processed: %zu\n", last_done);

    free(a);
    free(b);

    return status == LAB_OK
        ? EXIT_SUCCESS
        : EXIT_FAILURE;
}
