#ifndef LAB_H
#define LAB_H

#include <stdint.h>
#include <stddef.h>

#define LAB_TAG 17
#define LAB_BLOCK_SIZE 4096

typedef enum {
    LAB_OK = 0,
    LAB_EEMPTY = 1,
    LAB_EOVERFLOW = 2,
    LAB_EBADARG = 3
} LabStatus;

/* Progress callback */
typedef void (*ProgressCallback)(
    size_t done,
    void *ctx
);

/* Input parameters */
typedef struct {
    uint32_t tag;
    const int32_t *a;
    const int32_t *b;
    size_t rows;
    size_t cols;
    ProgressCallback callback;
    void *ctx;
    size_t ld;
} LabArgs;

/* Trace result */
typedef struct {
    LabStatus status;
    int64_t value;
} TraceResult;

/* Product trace result */
typedef struct {
    LabStatus status;
    __int128 value;
} ProductTraceResult;

/* Reference C implementations */
TraceResult trace_ref(const LabArgs *args);

ProductTraceResult trace_product_ref(
    const LabArgs *args
);

/* Assembly implementations */
TraceResult trace_asm(const LabArgs *args);

ProductTraceResult trace_product_asm(
    const LabArgs *args
);

/* Inline assembly implementations */
TraceResult trace_inline(const LabArgs *args);

ProductTraceResult trace_product_inline(
    const LabArgs *args
);

#endif
