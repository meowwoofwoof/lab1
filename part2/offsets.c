#include "lab.h"
#include <stdio.h>
#include <stddef.h>

#define OFFSET(name, type, field) \
    printf("%%define %-25s %zu\n", \
           name, offsetof(type, field))

#define SIZE(name, type) \
    printf("%%define %-25s %zu\n", \
           name, sizeof(type))

int main(void)
{
    printf("; Automatically generated offsets\n\n");

    OFFSET("ARG_TAG", LabArgs, tag);
    OFFSET("ARG_A", LabArgs, a);
    OFFSET("ARG_B", LabArgs, b);
    OFFSET("ARG_ROWS", LabArgs, rows);
    OFFSET("ARG_COLS", LabArgs, cols);
    OFFSET("ARG_CALLBACK", LabArgs, callback);
    OFFSET("ARG_CTX", LabArgs, ctx);
    OFFSET("ARG_LD", LabArgs, ld);

    SIZE("ARGS_SIZE", LabArgs);

    printf("\n");

    OFFSET("TRACE_STATUS", TraceResult, status);
    OFFSET("TRACE_VALUE", TraceResult, value);

    SIZE("TRACE_SIZE", TraceResult);

    printf("\n");

    OFFSET("PRODUCT_STATUS", ProductTraceResult, status);
    OFFSET("PRODUCT_VALUE", ProductTraceResult, value);

    SIZE("PRODUCT_SIZE", ProductTraceResult);

    printf("\n");

    printf("%%define LAB_TAG %u\n", LAB_TAG);
    printf("%%define LAB_OK %d\n", LAB_OK);
    printf("%%define LAB_EEMPTY %d\n", LAB_EEMPTY);
    printf("%%define LAB_EOVERFLOW %d\n", LAB_EOVERFLOW);
    printf("%%define LAB_EBADARG %d\n", LAB_EBADARG);
    printf("%%define LAB_BLOCK_SIZE %u\n", LAB_BLOCK_SIZE);

    return 0;
}
