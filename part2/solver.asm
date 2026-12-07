; Laboratory work 1, part 2
; Variant 17: matrix trace
; System V AMD64 ABI

bits 64
default rel

%include "offsets.inc"

section .text

global trace_asm:function (trace_asm_end - trace_asm)
global trace_product_asm:function (trace_product_asm_end - trace_product_asm)

; ========================================
; Validate arguments
;
; RDI = LabArgs*
; ESI = product flag
; EAX = status
; ========================================

validate_args:
    test rdi, rdi
    jz .badarg

    cmp dword [rdi + ARG_TAG], LAB_TAG
    jne .badarg

    mov rax, [rdi + ARG_ROWS]
    cmp rax, [rdi + ARG_COLS]
    jne .badarg

    cmp [rdi + ARG_LD], rax
    jb .badarg

    test rax, rax
    jz .valid

    cmp qword [rdi + ARG_A], 0
    je .badarg

    test esi, esi
    jz .check_size

    cmp qword [rdi + ARG_B], 0
    je .badarg

.check_size:
    mov rcx, [rdi + ARG_LD]
    mul rcx

    test rdx, rdx
    jnz .overflow

    mov rcx, rax
    shr rcx, 62
    jnz .overflow

.valid:
    mov eax, LAB_OK
    ret

.badarg:
    mov eax, LAB_EBADARG
    ret

.overflow:
    mov eax, LAB_EOVERFLOW
    ret


; ========================================
; TraceResult trace_asm(const LabArgs *args)
;
; RDI = args
; RAX = status
; RDX = result
; ========================================

trace_asm:
    push rbp
    mov rbp, rsp

    push rbx
    push r12
    push r13
    push r14
    push r15
    sub rsp, 8

    mov rbx, rdi

    xor esi, esi
    call validate_args

    test eax, eax
    jnz .error

    mov r12, [rbx + ARG_ROWS]

    xor r13d, r13d
    xor r14d, r14d

    test r12, r12
    jz .final_callback

    mov r15, [rbx + ARG_A]

.loop:
    ; Calculate diagonal index: i * ld + i
    mov rax, r13
    imul rax, [rbx + ARG_LD]
    add rax, r13

    ; Read signed int32_t element
    movsxd rax, dword [r15 + rax * 4]

    ; Accumulate signed 64-bit result
    add r14, rax
    jo .overflow

    inc r13

    ; Callback after each block
    test r13, LAB_BLOCK_SIZE - 1
    jnz .next

    mov rax, [rbx + ARG_CALLBACK]
    test rax, rax
    jz .next

    mov rdi, r13
    mov rsi, [rbx + ARG_CTX]
    call rax

.next:
    cmp r13, r12
    jb .loop

    ; Avoid duplicate final callback
    test r13, LAB_BLOCK_SIZE - 1
    jz .success

.final_callback:
    mov rax, [rbx + ARG_CALLBACK]
    test rax, rax
    jz .success

    mov rdi, r13
    mov rsi, [rbx + ARG_CTX]
    call rax

.success:
    mov eax, LAB_OK
    mov rdx, r14
    jmp .return

.overflow:
    mov eax, LAB_EOVERFLOW

.error:
    xor edx, edx

.return:
    add rsp, 8
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    pop rbp
    ret

trace_asm_end:


; ========================================
; ProductTraceResult trace_product_asm(...)
;
; RDI = hidden result pointer
; RSI = args
; RAX = hidden result pointer on return
;
; Stack local variables:
; [rbp - 48] = sum low 64 bits
; [rbp - 56] = sum high 64 bits
; [rbp - 64] = j
; [rbp - 72] = done
; ========================================

trace_product_asm:
    push rbp
    mov rbp, rsp

    push rbx
    push r12
    push r13
    push r14
    push r15
    sub rsp, 40

    mov rbx, rdi
    mov r12, rsi

    ; Initialize result
    mov dword [rbx + PRODUCT_STATUS], LAB_OK
    mov qword [rbx + PRODUCT_VALUE], 0
    mov qword [rbx + PRODUCT_VALUE + 8], 0

    ; Validate input
    mov rdi, r12
    mov esi, 1
    call validate_args

    test eax, eax
    jnz .error

    mov r13, [r12 + ARG_ROWS]
    mov r14, [r12 + ARG_LD]

    xor r15d, r15d

    mov qword [rbp - 48], 0
    mov qword [rbp - 56], 0
    mov qword [rbp - 64], 0
    mov qword [rbp - 72], 0

    test r13, r13
    jz .final_callback

.outer_loop:
    mov qword [rbp - 64], 0

.inner_loop:
    ; Load A[i * ld + j]
    mov rax, r15
    imul rax, r14
    add rax, [rbp - 64]

    mov rcx, [r12 + ARG_A]
    movsxd r8, dword [rcx + rax * 4]

    ; Load B[j * ld + i]
    mov rax, [rbp - 64]
    imul rax, r14
    add rax, r15

    mov rcx, [r12 + ARG_B]
    movsxd r9, dword [rcx + rax * 4]

    ; Signed multiplication
    imul r8, r9

    ; Sign-extend product to 128 bits
    mov rax, r8
    cqo

    ; Accumulate 128-bit sum
    add qword [rbp - 48], rax
    adc qword [rbp - 56], rdx

    inc qword [rbp - 72]

    ; Progress callback
    mov rax, [rbp - 72]
    test rax, LAB_BLOCK_SIZE - 1
    jnz .next_element

    mov rax, [r12 + ARG_CALLBACK]
    test rax, rax
    jz .next_element

    mov rdi, [rbp - 72]
    mov rsi, [r12 + ARG_CTX]
    call rax

.next_element:
    inc qword [rbp - 64]

    cmp [rbp - 64], r13
    jb .inner_loop

    inc r15
    cmp r15, r13
    jb .outer_loop

    ; Avoid duplicate final callback
    mov rax, [rbp - 72]
    test rax, LAB_BLOCK_SIZE - 1
    jz .success

.final_callback:
    mov rax, [r12 + ARG_CALLBACK]
    test rax, rax
    jz .success

    mov rdi, [rbp - 72]
    mov rsi, [r12 + ARG_CTX]
    call rax

.success:
    mov rax, [rbp - 48]
    mov [rbx + PRODUCT_VALUE], rax

    mov rax, [rbp - 56]
    mov [rbx + PRODUCT_VALUE + 8], rax

    mov dword [rbx + PRODUCT_STATUS], LAB_OK
    jmp .return

.error:
    mov [rbx + PRODUCT_STATUS], eax

.return:
    mov rax, rbx

    add rsp, 40
    pop r15
    pop r14
    pop r13
    pop r12
    pop rbx
    pop rbp
    ret

trace_product_asm_end:


section .note.GNU-stack noalloc noexec nowrite progbits
