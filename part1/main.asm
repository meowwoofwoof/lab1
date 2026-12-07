; Laboratory work 1
; N = 17, variant 1, modifier H
; Count set bits in a 32-bit unsigned integer

%ifndef SEED
    %define SEED 123456789
%endif

%if SEED <= 0 || SEED > 0xFFFFFFFF
    %error "Seed must be a nonzero uint32 value"
%endif

%define TEST_COUNT 1000000

section .data
    global input:data (4)
    global seed:data (4)

    input dd 13
    seed dd SEED

    ; Boundary test values
    edge_cases:
        dd 0
        dd 1
        dd 0xFFFFFFFF
        dd 0x80000000
        dd 0x7FFFFFFF
        dd 0xAAAAAAAA
        dd 0x55555555
        dd 0x0000FFFF
        dd 0xFFFF0000
        dd 0x80000001
    edge_cases_end:

    EDGE_COUNT equ (edge_cases_end - edge_cases) / 4

section .bss
    global res_base:data (1)
    global res_mod:data (1)
    global ok:data (1)
    global mismatches:data (8)

    res_base resb 1
    res_mod resb 1
    ok resb 1
    align 8
    mismatches resq 1

section .text
    global _start
    global done
    global solve_base:function (solve_base_end - solve_base)
    global solve_mod:function (solve_mod_end - solve_mod)

; ========================================
; Program entry point
; ========================================

_start:

%ifdef SELFTEST

    mov qword [mismatches], 0

    ; Test boundary values
    xor r12d, r12d

.edge_loop:
    mov eax, [edge_cases + r12 * 4]
    mov [input], eax

    call check_one

    inc r12
    cmp r12, EDGE_COUNT
    jb .edge_loop

    ; Test all 32 powers of two
    mov r12d, 1
    mov r13d, 32

.power_loop:
    mov [input], r12d
    call check_one

    shl r12d, 1
    dec r13d
    jnz .power_loop

    ; Test one million random values
    mov r12d, TEST_COUNT

.random_loop:
    call random32
    mov [input], eax

    call check_one

    dec r12
    jnz .random_loop

    ; Check total number of mismatches
    cmp qword [mismatches], 0
    sete byte [ok]

%else

    ; Normal execution mode
    call check_one

%endif

    ; Exit code: 0 on success, 1 on failure
    movzx edi, byte [ok]
    xor edi, 1
    mov eax, 60

done:
    syscall

; ========================================
; Compare both implementations
; ========================================

check_one:
    push rbp
    mov rbp, rsp

    mov edi, [input]
    call solve_base
    mov [res_base], al

    mov edi, [input]
    call solve_mod
    mov [res_mod], al

    cmp al, [res_base]
    sete byte [ok]

    je .equal
    inc qword [mismatches]

.equal:
    pop rbp
    ret

; ========================================
; Basic implementation
; ========================================

solve_base:
    xor eax, eax
    mov ecx, 32

.count_loop:
    mov edx, edi
    and edx, 1
    add eax, edx
    shr edi, 1
    dec ecx
    jnz .count_loop

    ret

solve_base_end:

; ========================================
; Recursive implementation
; Modifier H
; System V AMD64 ABI
; ========================================

solve_mod:
    push rbp
    mov rbp, rsp

    push rbx
    sub rsp, 8

    ; Base case
    test edi, edi
    jz .zero

    ; Save the lowest bit
    mov ebx, edi
    and ebx, 1

    ; Shift input right
    shr edi, 1

    ; Recursive call
    call solve_mod

    ; Add the saved bit
    add eax, ebx
    jmp .return

.zero:
    xor eax, eax

.return:
    add rsp, 8
    pop rbx
    pop rbp
    ret

solve_mod_end:

; ========================================
; Xorshift32 pseudorandom number generator
; ========================================

random32:
    mov eax, [seed]

    mov edx, eax
    shl edx, 13
    xor eax, edx

    mov edx, eax
    shr edx, 17
    xor eax, edx

    mov edx, eax
    shl edx, 5
    xor eax, edx

    mov [seed], eax
    ret

section .note.GNU-stack noalloc noexec nowrite progbits
