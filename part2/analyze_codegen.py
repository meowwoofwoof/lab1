import subprocess
from pathlib import Path

directory = Path("analysis/codegen")

functions = {
    "trace_ref",
    "trace_product_ref",
    "trace_inline",
    "trace_product_inline",
    "trace_asm",
    "trace_product_asm"
}

objects = sorted(directory.glob("*.o"))
objects.append(Path("solver.o"))

print(
    f"{'Object file':<28}"
    f"{'Function':<25}"
    f"{'Bytes':>8}"
)

print("-" * 61)

for obj in objects:

    output = subprocess.check_output(
        [
            "nm",
            "-S",
            "--defined-only",
            "--radix=d",
            str(obj)
        ],
        text=True
    )

    for line in output.splitlines():

        parts = line.split()

        if len(parts) != 4:
            continue

        address, size, kind, name = parts

        if name not in functions:
            continue

        if kind not in ("T", "t"):
            continue

        print(
            f"{obj.name:<28}"
            f"{name:<25}"
            f"{int(size):>8}"
        )
