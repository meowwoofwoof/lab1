#include <stdint.h>

extern uint32_t solve_c(uint32_t x);

volatile uint32_t input = 13;
volatile uint32_t result;

int main(void)
{
    result = solve_c(input);
    return 0;
}
