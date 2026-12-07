import subprocess
import sys

PROGRAM = "./lab"
TIMEOUT = 5

passed = 0
failed = 0


def check(name, args, success=True, expected=None):
    global passed, failed

    try:
        result = subprocess.run(
            [PROGRAM] + args,
            capture_output=True,
            text=True,
            timeout=TIMEOUT
        )

        output = result.stdout + result.stderr

        if success:
            ok = (
                result.returncode == 0
                and "Status: LAB_OK" in output
            )

            if expected is not None:
                ok = ok and (
                    f"Result: {expected}"
                    in output.splitlines()
                )
        else:
            ok = (
                result.returncode > 0
                and bool(result.stderr.strip())
            )

        if ok:
            passed += 1
            print(f"PASS: {name}")
        else:
            failed += 1
            print(f"FAIL: {name}")
            print(output)

    except subprocess.TimeoutExpired:
        failed += 1
        print(f"FAIL: {name} (timeout)")

    except OSError as error:
        failed += 1
        print(f"FAIL: {name}: {error}")


# Test all three implementations
for impl in ["asm", "inline", "ref"]:

    common = [
        "--impl", impl,
        "--seed", "42",
        "--quiet"
    ]

    # Empty matrix
    check(
        f"{impl}: empty matrix",
        common + ["--rows", "0", "--cols", "0"],
        expected=0
    )

    # Empty product
    check(
        f"{impl}: empty product",
        common + [
            "--rows", "0", "--cols", "0",
            "--product"
        ],
        expected=0
    )

    # Single element
    check(
        f"{impl}: single element",
        common + [
            "--rows", "1", "--cols", "1",
            "--min", "42", "--max", "42"
        ],
        expected=42
    )

    # Single element product
    check(
        f"{impl}: single product",
        common + [
            "--rows", "1", "--cols", "1",
            "--min", "-5", "--max", "-5",
            "--product"
        ],
        expected=25
    )

    # Ordinary trace
    check(
        f"{impl}: ordinary trace",
        common + [
            "--rows", "3", "--cols", "3",
            "--min", "1", "--max", "1"
        ],
        expected=3
    )

    # Padded matrix
    check(
        f"{impl}: ld > n",
        common + [
            "--rows", "3", "--cols", "3",
            "--ld", "5",
            "--min", "2", "--max", "2"
        ],
        expected=6
    )

    # Product with padding
    check(
        f"{impl}: padded product",
        common + [
            "--rows", "3", "--cols", "3",
            "--ld", "5",
            "--min", "2", "--max", "2",
            "--product"
        ],
        expected=36
    )

    # Minimum int32 value
    check(
        f"{impl}: INT32_MIN",
        common + [
            "--rows", "2", "--cols", "2",
            "--min", "-2147483648",
            "--max", "-2147483648"
        ],
        expected=-4294967296
    )

    # Maximum int32 value
    check(
        f"{impl}: INT32_MAX",
        common + [
            "--rows", "2", "--cols", "2",
            "--min", "2147483647",
            "--max", "2147483647"
        ],
        expected=4294967294
    )

    # 128-bit result
    check(
        f"{impl}: 128-bit product",
        common + [
            "--rows", "2", "--cols", "2",
            "--min", "-2147483648",
            "--max", "-2147483648",
            "--product"
        ],
        expected=18446744073709551616
    )

    # Full int32 range, seed zero
    check(
        f"{impl}: full int32 range",
        [
            "--impl", impl,
            "--rows", "3", "--cols", "3",
            "--min", "-2147483648",
            "--max", "2147483647",
            "--seed", "0",
            "--quiet"
        ]
    )


# Invalid arguments
invalid_tests = [
    (
        "Non-square matrix",
        ["--rows", "2", "--cols", "3"]
    ),
    (
        "Zero rows only",
        ["--rows", "0", "--cols", "1"]
    ),
    (
        "Zero columns only",
        ["--rows", "1", "--cols", "0"]
    ),
    (
        "Invalid ld",
        ["--rows", "3", "--cols", "3",
         "--ld", "2"]
    ),
    (
        "Minimum greater than maximum",
        ["--min", "10", "--max", "-10"]
    ),
    (
        "Negative rows",
        ["--rows", "-1"]
    ),
    (
        "Negative columns",
        ["--cols", "-1"]
    ),
    (
        "Invalid implementation",
        ["--impl", "unknown"]
    ),
    (
        "Unknown option",
        ["--unknown", "123"]
    ),
    (
        "Missing argument",
        ["--rows"]
    ),
    (
        "Non-numeric argument",
        ["--rows", "abc"]
    ),
    (
        "Invalid numeric suffix",
        ["--rows", "12abc"]
    ),
    (
        "Value above INT32_MAX",
        ["--max", "2147483648"]
    ),
    (
        "Value below INT32_MIN",
        ["--min", "-2147483649"]
    ),
    (
        "Invalid seed",
        ["--seed", "-1"]
    ),
    (
        "Seed overflow",
        ["--seed", "18446744073709551616"]
    ),
    (
        "Dimension overflow",
        ["--rows", "18446744073709551616"]
    ),
    (
        "Allocation element count overflow",
        ["--rows", "4294967296",
         "--cols", "4294967296",
         "--quiet"]
    ),
    (
        "Allocation byte size overflow",
        ["--rows", "2147483648",
         "--cols", "2147483648",
         "--quiet"]
    )
]

for name, args in invalid_tests:
    check(name, args, success=False)


# Reproducibility across implementations
for product in [False, True]:

    results = []

    try:
        for impl in ["asm", "inline", "ref"]:

            args = [
                PROGRAM,
                "--rows", "8",
                "--cols", "8",
                "--ld", "12",
                "--seed", "123456789",
                "--impl", impl,
                "--quiet"
            ]

            if product:
                args.append("--product")

            result = subprocess.run(
                args,
                capture_output=True,
                text=True,
                timeout=TIMEOUT
            )

            if result.returncode != 0:
                raise ValueError("Program failed")

            values = [
                line for line
                in result.stdout.splitlines()
                if line.startswith("Result: ")
            ]

            if len(values) != 1:
                raise ValueError("Missing result")

            results.append(values[0])

        name = (
            "Product reproducibility"
            if product
            else "Trace reproducibility"
        )

        if len(set(results)) == 1:
            passed += 1
            print(f"PASS: {name}")
        else:
            failed += 1
            print(f"FAIL: {name}")

    except (subprocess.TimeoutExpired,
            OSError, ValueError) as error:

        failed += 1
        print(f"FAIL: reproducibility: {error}")


print("\n--------------------------")
print(f"Total CLI tests: {passed + failed}")
print(f"Passed: {passed}")
print(f"Failed: {failed}")

if failed == 0:
    print("ALL CLI TESTS PASSED")

sys.exit(0 if failed == 0 else 1)
