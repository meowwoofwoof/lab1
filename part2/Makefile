.RECIPEPREFIX := >

CC = gcc
CLANG = clang
NASM = nasm
AR = ar
PYTHON = python3

CFLAGS = -std=gnu11 -Wall -Wextra -Werror \
         -O2 -g -march=x86-64

ASMFLAGS = -f elf64 -g -F dwarf

CORE = reference.o inline.o rng.o solver.o

TESTS = tests test_asm test_inline \
        test_random test_abi test_hostile \
        test_guard

.PHONY: all test check clean libraries \
        benchmark analysis sanitize valgrind \
        test-clang help

all: lab $(TESTS) libraries

# Generate structure offsets
offsets: offsets.c lab.h
>$(CC) $(CFLAGS) offsets.c -o offsets

offsets.inc: offsets
>./offsets > offsets.inc

# Assemble NASM implementation
solver.o: solver.asm offsets.inc
>$(NASM) $(ASMFLAGS) solver.asm -o solver.o

abi_tests.o: abi_tests.asm
>$(NASM) $(ASMFLAGS) abi_tests.asm -o abi_tests.o

# Compile C sources
reference.o: reference.c lab.h
>$(CC) $(CFLAGS) -fPIC -c reference.c -o $@

inline.o: inline.c lab.h
>$(CC) $(CFLAGS) -fPIC -c inline.c -o $@

rng.o: rng.c rng.h
>$(CC) $(CFLAGS) -fPIC -c rng.c -o $@

# Main application
lab: main.c $(CORE)
>$(CC) $(CFLAGS) main.c $(CORE) -o $@

# Reference tests
tests: tests.c reference.o
>$(CC) $(CFLAGS) tests.c reference.o -o $@

# Assembly tests
test_asm: test_asm.c $(CORE)
>$(CC) $(CFLAGS) test_asm.c $(CORE) -o $@

# Inline assembly tests
test_inline.c: test_asm.c
>sed -e 's/trace_product_asm/trace_product_inline/g' \
>    -e 's/trace_asm/trace_inline/g' $< > $@

test_inline: test_inline.c $(CORE)
>$(CC) $(CFLAGS) test_inline.c $(CORE) -o $@

# Random differential tests
test_random: test_random.c $(CORE)
>$(CC) $(CFLAGS) test_random.c $(CORE) -o $@

# ABI tests
test_abi: test_abi.c $(CORE) abi_tests.o
>$(CC) $(CFLAGS) test_abi.c $(CORE) abi_tests.o -o $@

# Hostile callback tests
test_hostile: test_hostile.c $(CORE) abi_tests.o
>$(CC) $(CFLAGS) test_hostile.c $(CORE) abi_tests.o -o $@

# Guard page tests
test_guard: test_guard.c $(CORE)
>$(CC) $(CFLAGS) test_guard.c $(CORE) -o $@

# Run all functional tests
test: lab $(TESTS)
>./tests
>./test_asm
>./test_inline
>./test_random
>./test_abi
>./test_hostile
>./test_guard
>$(PYTHON) test_cli.py

check: test

# Clang verification
test-clang: solver.o abi_tests.o
>$(CLANG) $(CFLAGS) test_random.c reference.c \
>    inline.c rng.c solver.o -o test_random_clang
>./test_random_clang

>$(CLANG) $(CFLAGS) test_abi.c reference.c \
>    inline.c solver.o abi_tests.o -o test_abi_clang
>./test_abi_clang

>$(CLANG) $(CFLAGS) test_hostile.c reference.c \
>    inline.c solver.o abi_tests.o -o test_hostile_clang
>./test_hostile_clang

>$(CLANG) $(CFLAGS) test_guard.c reference.c \
>    inline.c solver.o -o test_guard_clang
>./test_guard_clang

# Static library
liblab.a: $(CORE)
>$(AR) rcs $@ $(CORE)

# Shared library
liblab.so: $(CORE)
>$(CC) -shared -Wl,-soname,liblab.so \
>    -Wl,-z,defs -o $@ $(CORE)

lab_static: main.c liblab.a
>$(CC) $(CFLAGS) main.c ./liblab.a -o $@

lab_dynamic: main.c liblab.so
>$(CC) $(CFLAGS) main.c -L. -llab \
>    -Wl,-rpath,'$$ORIGIN' -o $@

libraries: liblab.a liblab.so lab_static lab_dynamic

# Benchmark
benchmark_gcc: benchmark.c $(CORE)
>$(CC) $(CFLAGS) benchmark.c $(CORE) -o $@

benchmark_clang: benchmark.c reference.c \
                 inline.c rng.c solver.o
>$(CLANG) $(CFLAGS) benchmark.c reference.c \
>    inline.c rng.c solver.o -o $@

benchmark: benchmark_gcc benchmark_clang
>mkdir -p analysis/benchmark
>./benchmark_gcc > analysis/benchmark/gcc_O2.txt
>./benchmark_clang > analysis/benchmark/clang_O2.txt
>cat analysis/benchmark/gcc_O2.txt
>cat analysis/benchmark/clang_O2.txt

# ELF and disassembly analysis
analysis: libraries
>mkdir -p analysis
>readelf -h liblab.so > analysis/elf_header.txt
>readelf -SW lab_dynamic > analysis/elf_sections.txt
>readelf -rW lab_dynamic > analysis/relocations_dynamic.txt
>readelf -rW lab_static > analysis/relocations_static.txt
>readelf -rW liblab.so > analysis/relocations_library.txt
>readelf -rW solver.o > analysis/relocations_solver.txt
>objdump -d -M intel lab_static > analysis/disasm_static.txt
>objdump -d -M intel lab_dynamic > analysis/disasm_dynamic.txt
>objdump -d -M intel liblab.so > analysis/disasm_library.txt
>nm -D --defined-only liblab.so > analysis/library_symbols.txt

# Sanitizer verification
sanitize: solver.o
>mkdir -p analysis
>$(CC) -std=gnu11 -Wall -Wextra -O1 -g \
>    -march=x86-64 \
>    -fsanitize=address,undefined \
>    -fno-sanitize-recover=all \
>    -fno-omit-frame-pointer \
>    test_random.c reference.c inline.c \
>    rng.c solver.o -o test_random_san
>./test_random_san 42 > analysis/sanitizer_gcc.txt 2>&1
>cat analysis/sanitizer_gcc.txt

# Valgrind verification
valgrind: lab test_hostile
>mkdir -p analysis
>for impl in ref asm inline; do \
>    valgrind --leak-check=full \
>    --show-leak-kinds=all \
>    --track-origins=yes \
>    --error-exitcode=99 \
>    --log-file=analysis/valgrind_$$impl.txt \
>    ./lab --rows 100 --cols 100 \
>    --ld 105 --seed 42 \
>    --impl $$impl --product --quiet \
>    || exit 1; \
>done
>valgrind --leak-check=full \
>    --error-exitcode=99 ./test_hostile

# Remove generated build files
clean:
>rm -f *.o offsets offsets.inc
>rm -f lab lab_static lab_dynamic
>rm -f liblab.a liblab.so
>rm -f $(TESTS)
>rm -f test_random_clang test_abi_clang
>rm -f test_hostile_clang test_guard_clang
>rm -f test_inline_clang
>rm -f test_random_san test_random_san_clang lab_san
>rm -f benchmark_gcc benchmark_clang

# Available commands
help:
>@echo "make all        - Build project and libraries"
>@echo "make test       - Run all functional tests"
>@echo "make check      - Alias for make test"
>@echo "make test-clang - Verify using Clang"
>@echo "make libraries  - Build static and shared libraries"
>@echo "make benchmark  - Measure performance"
>@echo "make analysis   - Generate ELF analysis"
>@echo "make sanitize   - Run ASan and UBSan"
>@echo "make valgrind   - Check memory"
>@echo "make clean      - Remove build files"
>@echo "make help       - Show available commands"
