import gdb

gdb.execute("set pagination off")
gdb.execute("set confirm off")
gdb.execute("set debuginfod enabled off")


def measure(function, value):
    gdb.execute("delete breakpoints", to_string=True)

    start_bp = gdb.Breakpoint("_start", internal=True)
    gdb.execute("run", to_string=True)

    gdb.execute(
        f"set {{unsigned int}}&input = {value}"
    )

    start_bp.delete()

    func_bp = gdb.Breakpoint(function, internal=True)
    gdb.execute("continue", to_string=True)
    func_bp.delete()

    # Read the outermost return address from the stack
    return_address = int(
        gdb.parse_and_eval("*(unsigned long *)$rsp")
    )

    count = 0

    while int(gdb.parse_and_eval("$pc")) != return_address:
        gdb.execute("si", to_string=True)
        count += 1

    gdb.execute("kill", to_string=True)

    return count


for value in [13, 0xFFFFFFFF]:
    print(f"\nInput: {value}")

    for function in ["solve_base", "solve_mod"]:
        count = measure(function, value)
        print(f"{function}: {count} instructions")

gdb.execute("quit 0")
