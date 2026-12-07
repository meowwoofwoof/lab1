import gdb

gdb.execute("set pagination off")
gdb.execute("set confirm off")
gdb.execute("set debuginfod enabled off")


def measure(value):
    bp = gdb.Breakpoint(
        "*solve_c", internal=True
    )

    gdb.execute("run", to_string=True)
    bp.delete()

    gdb.execute(f"set $edi = {value}")

    return_address = int(
        gdb.parse_and_eval(
            "*(unsigned long *)$rsp"
        )
    )

    count = 0

    while int(gdb.parse_and_eval("$pc")) != return_address:
        gdb.execute("si", to_string=True)
        count += 1

    result = int(gdb.parse_and_eval("$eax"))
    expected = bin(value).count("1")

    print(f"Input: {value}")
    print(f"Instructions: {count}")
    print(f"Result: {result}")
    print(f"Expected: {expected}")

    if result != expected:
        gdb.execute("quit 1")

    gdb.execute("kill", to_string=True)


measure(13)
measure(0xFFFFFFFF)

gdb.execute("quit 0")
