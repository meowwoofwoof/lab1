#ifndef RNG_H
#define RNG_H

#include <stdint.h>
#include <stddef.h>

uint64_t rng_next(uint64_t *state);

int32_t rng_range(
    uint64_t *state,
    int32_t min,
    int32_t max
);

void fill_matrix(
    int32_t *matrix,
    size_t rows,
    size_t cols,
    size_t ld,
    int32_t min,
    int32_t max,
    uint64_t *state
);

#endif
