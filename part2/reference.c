#include "lab.h"
#include <stdint.h>
#include <stdbool.h>
#include <limits.h>

/* Validate input parameters */
static LabStatus validate(
    const LabArgs *args,
    bool product
)
{
    if (args == NULL)
        return LAB_EBADARG;

    if (args->tag != LAB_TAG)
        return LAB_EBADARG;

    if (args->rows != args->cols)
        return LAB_EBADARG;

    if (args->ld < args->rows)
        return LAB_EBADARG;

    size_t n = args->rows;

    if (n == 0)
        return LAB_OK;

    if (args->a == NULL)
        return LAB_EBADARG;

    if (product && args->b == NULL)
        return LAB_EBADARG;

    /* Check matrix storage size */
    if (args->ld > SIZE_MAX / n)
        return LAB_EOVERFLOW;

    if (n * args->ld > SIZE_MAX / sizeof(int32_t))
        return LAB_EOVERFLOW;

    return LAB_OK;
}

/* Reference: trace of a matrix */
TraceResult trace_ref(const LabArgs *args)
{
    TraceResult result = {LAB_OK, 0};

    result.status = validate(args, false);

    if (result.status != LAB_OK)
        return result;

    size_t n = args->rows;
    size_t done = 0;
    int64_t sum = 0;

    for (size_t i = 0; i < n; ++i) {

        int64_t value = args->a[i * args->ld + i];

        if (__builtin_add_overflow(sum, value, &sum)) {
            result.status = LAB_EOVERFLOW;
            return result;
        }

        ++done;

        if (args->callback != NULL &&
            done % LAB_BLOCK_SIZE == 0) {

            args->callback(done, args->ctx);
        }
    }

    if (args->callback != NULL &&
        (done == 0 || done % LAB_BLOCK_SIZE != 0)) {

        args->callback(done, args->ctx);
    }

    result.value = sum;

    return result;
}

/* Reference: trace of a matrix product */
ProductTraceResult trace_product_ref(
    const LabArgs *args
)
{
    ProductTraceResult result = {LAB_OK, 0};

    result.status = validate(args, true);

    if (result.status != LAB_OK)
        return result;

    size_t n = args->rows;
    size_t ld = args->ld;
    size_t done = 0;

    __int128 sum = 0;

    for (size_t i = 0; i < n; ++i) {
        for (size_t j = 0; j < n; ++j) {

            int64_t product =
                (int64_t)args->a[i * ld + j] *
                (int64_t)args->b[j * ld + i];

            sum += (__int128)product;

            ++done;

            if (args->callback != NULL &&
                done % LAB_BLOCK_SIZE == 0) {

                args->callback(done, args->ctx);
            }
        }
    }

    if (args->callback != NULL &&
        (done == 0 || done % LAB_BLOCK_SIZE != 0)) {

        args->callback(done, args->ctx);
    }

    result.value = sum;

    return result;
}
