bits 64
default rel

section .text

global check_trace_abi
global check_product_abi

%macro SAVE_REGS 0
    push rbp
    push rbx
    push r12
    push r13
    push r14
    push r15
%endmacro

%macro RESTORE_REGS 0
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    pop rbp
%endmacro

%macro SET_REGS 0
    mov rbx, 0x1122334455667788
    mov rbp, 0x2233445566778899
    mov r12, 0x33445566778899AA
    mov r13, 0x445566778899AABB
    mov r14, 0x5566778899AABBCC
    mov r15, 0x66778899AABBCCDD
%endmacro

%macro CHECK_REGS 0
    xor eax, eax

    mov r10, 0x1122334455667788
    cmp rbx, r10
    je %%rbx_ok
    or eax, 1
%%rbx_ok:

    mov r10, 0x2233445566778899
    cmp rbp, r10
    je %%rbp_ok
    or eax, 2
%%rbp_ok:

    mov r10, 0x33445566778899AA
    cmp r12, r10
    je %%r12_ok
    or eax, 4
%%r12_ok:

    mov r10, 0x445566778899AABB
    cmp r13, r10
    je %%r13_ok
    or eax, 8
%%r13_ok:

    mov r10, 0x5566778899AABBCC
    cmp r14, r10
    je %%r14_ok
    or eax, 16
%%r14_ok:

    mov r10, 0x66778899AABBCCDD
    cmp r15, r10
    je %%r15_ok
    or eax, 32
%%r15_ok:
%endmacro


; int check_trace_abi(function, args)
; RDI = function pointer
; RSI = LabArgs pointer

check_trace_abi:
    SAVE_REGS

    sub rsp, 8

    mov r11, rdi
    mov rdi, rsi

    SET_REGS

    call r11

    CHECK_REGS

    add rsp, 8

    RESTORE_REGS
    ret


; int check_product_abi(function, args)
; RDI = function pointer
; RSI = LabArgs pointer

check_product_abi:
    SAVE_REGS

    ; 32 bytes for hidden result
    ; 8 bytes for alignment
    sub rsp, 40

    mov r11, rdi

    ; Hidden result pointer
    mov rdi, rsp

    ; RSI already contains LabArgs

    SET_REGS

    call r11

    CHECK_REGS

    add rsp, 40

    RESTORE_REGS
    ret
global hostile_callback

hostile_callback:

    ; RDI = done
    ; RSI = context

    ; Save progress
    mov [rsi], rdi
    inc qword [rsi + 8]

    ; Check stack alignment
    mov rax, rsp
    and rax, 15
    cmp rax, 8
    je .alignment_ok

    mov qword [rsi + 16], 1

.alignment_ok:

    ; Overwrite caller-saved registers
    mov rax, 0x1111111111111111
    mov rcx, 0x2222222222222222
    mov rdx, 0x3333333333333333
    mov rsi, 0x4444444444444444
    mov rdi, 0x5555555555555555
    mov r8,  0x6666666666666666
    mov r9,  0x7777777777777777
    mov r10, 0x8888888888888888
    mov r11, 0x9999999999999999

    ; Overwrite SIMD registers
    pcmpeqd xmm0, xmm0
    pcmpeqd xmm1, xmm1
    pcmpeqd xmm2, xmm2
    pcmpeqd xmm3, xmm3
    pcmpeqd xmm4, xmm4
    pcmpeqd xmm5, xmm5
    pcmpeqd xmm6, xmm6
    pcmpeqd xmm7, xmm7
    pcmpeqd xmm8, xmm8
    pcmpeqd xmm9, xmm9
    pcmpeqd xmm10, xmm10
    pcmpeqd xmm11, xmm11
    pcmpeqd xmm12, xmm12
    pcmpeqd xmm13, xmm13
    pcmpeqd xmm14, xmm14
    pcmpeqd xmm15, xmm15

    ; Modify arithmetic flags
    test rax, rax

    ret

section .note.GNU-stack noalloc noexec nowrite progbits
