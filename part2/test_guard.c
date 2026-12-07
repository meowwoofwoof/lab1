#define _GNU_SOURCE

#include "lab.h"

#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <sys/mman.h>
#include <sys/wait.h>
#include <unistd.h>
#include <signal.h>

typedef struct {
    void *base;
    size_t length;
    int32_t *data;
} GuardedMatrix;

typedef TraceResult (*TraceFn)(
    const LabArgs *
);

typedef ProductTraceResult (*ProductFn)(
    const LabArgs *
);

static int passed = 0;
static int failed = 0;

/* Allocate memory between guard pages */
static GuardedMatrix allocate_guarded(
    size_t elements,
    int at_end
)
{
    long page = sysconf(_SC_PAGESIZE);

    if (page <= 0) {
        fprintf(stderr, "Invalid page size\n");
        exit(EXIT_FAILURE);
    }

    size_t page_size = (size_t)page;
    size_t bytes = elements * sizeof(int32_t);

    size_t pages =
        (bytes + page_size - 1) / page_size;

    if (pages == 0)
        pages = 1;

    size_t length =
        (pages + 2) * page_size;

    void *base = mmap(
        NULL,
        length,
        PROT_NONE,
        MAP_PRIVATE | MAP_ANONYMOUS,
        -1,
        0
    );

    if (base == MAP_FAILED) {
        perror("mmap");
        exit(EXIT_FAILURE);
    }

    char *usable =
        (char *)base + page_size;

    if (mprotect(
            usable,
            pages * page_size,
            PROT_READ | PROT_WRITE
        ) != 0) {

        perror("mprotect");
        munmap(base, length);
        exit(EXIT_FAILURE);
    }

    int32_t *data;

    if (at_end) {
        data = (int32_t *)(
            usable + pages * page_size - bytes
        );
    } else {
        data = (int32_t *)usable;
    }

    return (GuardedMatrix){
        .base = base,
        .length = length,
        .data = data
    };
}

/* Release guarded memory */
static void release_guarded(
    GuardedMatrix *m
)
{
    munmap(m->base, m->length);
}

/* Run one test in an isolated process */
static void run_case(
    const char *name,
    TraceFn trace,
    ProductFn product,
    size_t n,
    size_t ld,
    int at_end
)
{
    fflush(NULL);

    pid_t pid = fork();

    if (pid < 0) {
        perror("fork");
        exit(EXIT_FAILURE);
    }

    if (pid == 0) {

        alarm(5);

        GuardedMatrix a =
            allocate_guarded(n * ld, at_end);

        GuardedMatrix b =
            allocate_guarded(n * ld, at_end);

        for (size_t i = 0; i < n * ld; ++i) {
            a.data[i] = 777;
            b.data[i] = -777;
        }

        for (size_t i = 0; i < n; ++i) {
            for (size_t j = 0; j < n; ++j) {
                a.data[i * ld + j] = 2;
                b.data[i * ld + j] = 3;
            }
        }

        LabArgs args = {
            .tag = LAB_TAG,
            .a = a.data,
            .b = b.data,
            .rows = n,
            .cols = n,
            .ld = ld,
            .callback = NULL,
            .ctx = NULL
        };

        int ok = 1;

        if (trace != NULL) {

            TraceResult r = trace(&args);

            ok = r.status == LAB_OK &&
                 r.value == (int64_t)(2 * n);
        }

        if (product != NULL) {

            ProductTraceResult r =
                product(&args);

            ok = ok &&
                 r.status == LAB_OK &&
                 r.value == (__int128)6 * n * n;
        }

        release_guarded(&a);
        release_guarded(&b);

        _exit(ok ? 0 : 1);
    }

    int status;

    if (waitpid(pid, &status, 0) < 0) {
        perror("waitpid");
        exit(EXIT_FAILURE);
    }

    if (WIFEXITED(status) &&
        WEXITSTATUS(status) == 0) {

        printf(
            "PASS: %s n=%zu ld=%zu edge=%s\n",
            name, n, ld,
            at_end ? "right" : "left"
        );

        ++passed;

    } else {

        printf(
            "FAIL: %s n=%zu ld=%zu edge=%s",
            name, n, ld,
            at_end ? "right" : "left"
        );

        if (WIFSIGNALED(status))
            printf(" signal=%d",
                   WTERMSIG(status));

        putchar('\n');

        ++failed;
    }
}

int main(void)
{
    size_t sizes[] = {1, 3, 16, 32, 65};

    size_t count =
        sizeof(sizes) / sizeof(sizes[0]);

    for (size_t i = 0; i < count; ++i) {

        size_t n = sizes[i];

        for (size_t padding = 0;
             padding <= 3;
             padding += 3) {

            size_t ld = n + padding;

            for (int edge = 0;
                 edge <= 1;
                 ++edge) {

                run_case(
                    "trace_ref",
                    trace_ref, NULL,
                    n, ld, edge
                );

                run_case(
                    "trace_asm",
                    trace_asm, NULL,
                    n, ld, edge
                );

                run_case(
                    "trace_inline",
                    trace_inline, NULL,
                    n, ld, edge
                );

                run_case(
                    "product_ref",
                    NULL, trace_product_ref,
                    n, ld, edge
                );

                run_case(
                    "product_asm",
                    NULL, trace_product_asm,
                    n, ld, edge
                );

                run_case(
                    "product_inline",
                    NULL, trace_product_inline,
                    n, ld, edge
                );
            }
        }
    }

    printf("\n-------------------------\n");
    printf("Total guard page tests: %d\n",
           passed + failed);
    printf("Passed: %d\n", passed);
    printf("Failed: %d\n", failed);

    if (failed == 0)
        printf("ALL GUARD PAGE TESTS PASSED\n");

    return failed == 0
        ? EXIT_SUCCESS
        : EXIT_FAILURE;
}
