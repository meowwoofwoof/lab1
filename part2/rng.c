#include "rng.h"
#include <assert.h>

/* SplitMix64 generator */
uint64_t rng_next(uint64_t *state)
{
    uint64_t z =
        (*state += UINT64_C(0x9E3779B97F4A7C15));

    z = (z ^ (z >> 30)) *
        UINT64_C(0xBF58476D1CE4E5B9);

    z = (z ^ (z >> 27)) *
        UINT64_C(0x94D049BB133111EB);

    return z ^ (z >> 31);
}

/* Generate a value in [min, max] */
int32_t rng_range(
    uint64_t *state,
    int32_t min,
    int32_t max
)
{
    assert(min <= max);

    uint64_t range =
        (uint64_t)((int64_t)max -
                   (int64_t)min) + 1;

    uint64_t threshold = -range % range;
    uint64_t value;

    do {
        value = rng_next(state);
    } while (value < threshold);

    return (int32_t)(
        (int64_t)min +
        (int64_t)(value % range)
    );
}

/* Fill a matrix with random values */
void fill_matrix(
    int32_t *matrix,
    size_t rows,
    size_t cols,
    size_t ld,
    int32_t min,
    int32_t max,
    uint64_t *state
)
{
    for (size_t i = 0; i < rows; ++i) {
        for (size_t j = 0; j < cols; ++j) {

            matrix[i * ld + j] =
                rng_range(state, min, max);
        }
    }
}
