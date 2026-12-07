#include <stdio.h>
#include <stdint.h>
#include <inttypes.h>
#include <string.h>

/* Signed overflow experiment */
__attribute__((noinline))
int signed_check(int32_t x)
{
    return x + 1 > x;
}

/* Unsigned overflow experiment */
__attribute__((noinline))
int unsigned_check(uint32_t x)
{
    return x + 1 > x;
}

/* Safe overflow detection */
__attribute__((noinline))
int safe_add(int32_t x, int32_t y)
{
    int32_t result;

    if (__builtin_add_overflow(x, y, &result)) {
        printf("Overflow detected\n");
        return 0;
    }

    printf("Safe result: %" PRId32 "\n", result);

    return 1;
}

/* Safe multiplication using wider type */
__attribute__((noinline))
int64_t safe_multiply(int32_t a, int32_t b)
{
    return (int64_t)a * (int64_t)b;
}

int main(int argc, char **argv)
{
    if (argc == 2 &&
        strcmp(argv[1], "--signed") == 0) {

        volatile int32_t x = INT32_MAX;

        printf("Signed input: %" PRId32 "\n", x);
        printf("Signed check: %d\n",
               signed_check(x));

        return 0;
    }

    printf("=== Unsigned overflow ===\n");

    volatile uint32_t u = UINT32_MAX;

    printf("Input: %" PRIu32 "\n", u);
    printf("After addition: %" PRIu32 "\n",
           (uint32_t)(u + 1));
    printf("Unsigned check: %d\n",
           unsigned_check(u));

    printf("\n=== Safe addition ===\n");

    safe_add(10, 20);
    safe_add(INT32_MAX, 1);
    safe_add(INT32_MIN, -1);

    printf("\n=== Safe multiplication ===\n");

    printf("INT32_MAX squared: %" PRId64 "\n",
           safe_multiply(INT32_MAX, INT32_MAX));

    printf("INT32_MIN squared: %" PRId64 "\n",
           safe_multiply(INT32_MIN, INT32_MIN));

    return 0;
}
