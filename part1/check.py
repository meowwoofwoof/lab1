import gdb
import re

# Read symbol sizes from the executable's symbol table
import subprocess

symbols = {}
output = subprocess.check_output(
    ["nm", "-S", "--defined-only", "./main"],
    text=True
)

for line in output.splitlines():
    fields = line.split()
    if len(fields) == 4:
        address, size, kind, name = fields
        symbols[name] = int(size, 16)


def read_symbol(name):
    address = int(gdb.parse_and_eval("&" + name))
    size = symbols[name]
    data = gdb.selected_inferior().read_memory(
        address, size
    )
    return int.from_bytes(bytes(data), "little")


def write_symbol(name, value):
    address = int(gdb.parse_and_eval("&" + name))
    size = symbols[name]
    data = value.to_bytes(size, "little")
    gdb.selected_inferior().write_memory(address, data)


# Independent reference implementation
def reference(value):
    return bin(value).count("1")


# Boundary and special test cases
test_cases = [
    0,
    1,
    2,
    3,
    7,
    13,
    15,
    16,
    31,
    32,
    255,
    256,
    1023,
    65535,
    65536,
    0xFFFFFFFF,
    0x80000000,
    0x7FFFFFFF,
    0xAAAAAAAA,
    0x55555555,
    0xFFFF0000,
    0x0000FFFF,
    0x80000001,
    0x12345678,
    0xDEADBEEF,
]

# Add all powers of two
test_cases += [1 << i for i in range(32)]

test_cases = list(dict.fromkeys(test_cases))

gdb.execute("set pagination off")
gdb.execute("set confirm off")
gdb.execute("set debuginfod enabled off")

gdb.Breakpoint("_start", internal=True)
gdb.Breakpoint("done", internal=True)

failed = 0

for value in test_cases:
    gdb.execute("run", to_string=True)

    # Change input without rebuilding
    write_symbol("input", value)

    gdb.execute("continue", to_string=True)

    expected = reference(value)
    base = read_symbol("res_base")
    mod = read_symbol("res_mod")
    ok = read_symbol("ok")

    passed = (
        base == expected
        and mod == expected
        and ok == 1
    )

    if not passed:
        failed += 1

    status = "PASS" if passed else "FAIL"

    print(
        f"{status}: input={value:#010x}, "
        f"expected={expected}, "
        f"base={base}, mod={mod}, ok={ok}"
    )

    gdb.execute("kill", to_string=True)

print("-" * 60)
print(f"Total tests: {len(test_cases)}")
print(f"Passed: {len(test_cases) - failed}")
print(f"Failed: {failed}")

gdb.execute("quit " + str(int(failed != 0)))
