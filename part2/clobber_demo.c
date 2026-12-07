#include <stdio.h>
#include <stdint.h>
#include <inttypes.h>

__attribute__((noinline))
uint64_t bad_clobber(uint64_t x)
{
    uint64_t before = x;

    __asm__ volatile (
        "addq $10, (%0)"
        :
        : "r" (&x)
        : "cc"
    );

    return x - before;
}

__attribute__((noinline))
uint64_t good_clobber(uint64_t x)
{
    uint64_t before = x;

    __asm__ volatile (
        "addq $10, (%0)"
        :
        : "r" (&x)
        : "cc", "memory"
    );

    return x - before;
}

int main(void)
{
    uint64_t x = 42;

    uint64_t bad = bad_clobber(x);
    uint64_t good = good_clobber(x);

    printf("Input: %" PRIu64 "\n", x);
    printf("Expected difference: 10\n");

    printf("Bad clobber: %" PRIu64 "\n", bad);
    printf("Good clobber: %" PRIu64 "\n", good);

    printf("Bad version: %s\n",
           bad == 10 ? "PASS" : "FAIL");

    printf("Good version: %s\n",
           good == 10 ? "PASS" : "FAIL");

    return good == 10 ? 0 : 1;
}
