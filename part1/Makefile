.RECIPEPREFIX := >

NASM = nasm
LD = ld
GCC = gcc
CLANG = clang
GDB = gdb

NASMFLAGS = -f elf64 -g -F dwarf
LDFLAGS = -static -no-pie

CFLAGS = -O2 -march=x86-64 -mno-popcnt -fno-stack-protector

SEED ?= 123456789

.PHONY: all test check clean selftest FORCE compare listings measure

all: main

# Normal assembly program
main.o: main.asm
>$(NASM) $(NASMFLAGS) main.asm -o main.o

main: main.o
>$(LD) $(LDFLAGS) main.o -o main

# Self-test mode
selftest.o: main.asm FORCE
>$(NASM) $(NASMFLAGS) -DSELFTEST=1 -DSEED=$(SEED) main.asm -o selftest.o

selftest: selftest.o
>$(LD) $(LDFLAGS) selftest.o -o selftest

# Internal tests
test: main selftest
>./main
>./selftest
>@echo "All internal tests passed"

# Independent external tests
check: main
>$(GDB) -q -nx -batch -x check.py ./main

# C reference implementations
reference_gcc.o: reference.c
>$(GCC) $(CFLAGS) -c reference.c -o reference_gcc.o

reference_clang.o: reference.c
>$(CLANG) $(CFLAGS) -c reference.c -o reference_clang.o

reference_clang_no_unroll.o: reference.c
>$(CLANG) $(CFLAGS) -fno-unroll-loops -c reference.c -o reference_clang_no_unroll.o

# Executables for measurements
compare_gcc: driver.c reference_gcc.o
>$(GCC) -O0 -g -no-pie driver.c reference_gcc.o -o compare_gcc

compare_clang: driver.c reference_clang.o
>$(CLANG) -O0 -g -no-pie driver.c reference_clang.o -o compare_clang

compare_clang_no_unroll: driver.c reference_clang_no_unroll.o
>$(CLANG) -O0 -g -no-pie driver.c reference_clang_no_unroll.o -o compare_clang_no_unroll

compare: compare_gcc compare_clang compare_clang_no_unroll

# Machine code sizes and disassembly
listings: main compare
>mkdir -p analysis
>nm -S --size-sort --radix=d main > analysis/sizes.txt
>nm -S --radix=d reference_gcc.o > analysis/gcc_size.txt
>nm -S --radix=d reference_clang.o > analysis/clang_size.txt
>nm -S --radix=d reference_clang_no_unroll.o > analysis/clang_no_unroll_size.txt
>objdump -d -M intel --disassemble=solve_base main > analysis/base.txt
>objdump -d -M intel --disassemble=solve_mod main > analysis/mod.txt
>objdump -d -M intel reference_gcc.o > analysis/gcc.txt
>objdump -d -M intel reference_clang.o > analysis/clang.txt
>objdump -d -M intel reference_clang_no_unroll.o > analysis/clang_no_unroll.txt
>@echo "Listings saved to analysis/"

# Instruction count measurements
measure: main compare
>mkdir -p analysis
>$(GDB) -q -nx -batch -x measure.py ./main > analysis/measure_asm_full.txt
>$(GDB) -q -nx -batch -x measure_c.py ./compare_gcc > analysis/measure_gcc_full.txt
>$(GDB) -q -nx -batch -x measure_c.py ./compare_clang > analysis/measure_clang_full.txt
>$(GDB) -q -nx -batch -x measure_c.py ./compare_clang_no_unroll > analysis/measure_clang_no_unroll_full.txt
>grep -E '^Input:|^solve_(base|mod):' analysis/measure_asm_full.txt > analysis/instructions.txt
>grep -E '^Input:|^Instructions:|^Result:|^Expected:' analysis/measure_gcc_full.txt > analysis/instructions_gcc.txt
>grep -E '^Input:|^Instructions:|^Result:|^Expected:' analysis/measure_clang_full.txt > analysis/instructions_clang.txt
>grep -E '^Input:|^Instructions:|^Result:|^Expected:' analysis/measure_clang_no_unroll_full.txt > analysis/instructions_clang_no_unroll.txt
>@echo "Measurements saved to analysis/"

# Remove generated binaries and object files
clean:
>rm -f main main.o selftest selftest.o
>rm -f reference_gcc.o reference_clang.o reference_clang_no_unroll.o
>rm -f compare_gcc compare_clang compare_clang_no_unroll

FORCE:
