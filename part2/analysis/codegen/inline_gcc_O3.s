	.file	"inline.c"
	.text
	.p2align 4
	.globl	trace_inline
	.type	trace_inline, @function
trace_inline:
.LFB2:
	.cfi_startproc
	endbr64
	pushq	%r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	pushq	%r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	pushq	%rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	pushq	%rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	subq	$8, %rsp
	.cfi_def_cfa_offset 48
	testq	%rdi, %rdi
	je	.L16
	cmpl	$17, (%rdi)
	movq	%rdi, %r12
	jne	.L16
	movq	24(%rdi), %r13
	cmpq	32(%rdi), %r13
	jne	.L16
	movq	56(%rdi), %r8
	cmpq	%r13, %r8
	jb	.L16
	testq	%r13, %r13
	je	.L3
	movq	8(%rdi), %r9
	testq	%r9, %r9
	je	.L16
	movq	%r13, %rax
	mulq	%r8
	seto	%bpl
	movzbl	%bpl, %ebp
	testq	%rbp, %rbp
	jne	.L19
	xorl	%ebx, %ebx
	shrq	$62, %rax
	je	.L6
	jmp	.L19
	.p2align 4,,10
	.p2align 3
.L27:
	movq	40(%r12), %rax
	addq	%rdi, %rbp
	testq	%rax, %rax
	je	.L8
	movq	48(%r12), %rsi
	movq	%rbp, %rdi
	call	*%rax
.L8:
	cmpq	%r13, %rbp
	jnb	.L9
	movq	56(%r12), %r8
	movq	8(%r12), %r9
.L6:
	movq	%r13, %rdi
	movl	$4096, %eax
	movq	%rbx, %rdx
	movq	%rbp, %rcx
	subq	%rbp, %rdi
	cmpq	%rax, %rdi
	cmova	%rax, %rdi
	movq	%rdi, %rsi
#APP
# 56 "inline.c" 1
	xor %r10b, %r10b
	test %rsi, %rsi
	jz 3f
	1:
	mov %rcx, %rax
	imul %r8, %rax
	add %rcx, %rax
	movslq (%r9, %rax, 4), %rax
	add %rax, %rdx
	jo 2f
	inc %rcx
	dec %rsi
	jnz 1b
	jmp 3f
	2:
	movb $1, %r10b
	3:
	
# 0 "" 2
#NO_APP
	movq	%rdx, %rbx
	testb	%r10b, %r10b
	je	.L27
.L19:
	movl	$2, %eax
.L25:
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	xorl	%ebx, %ebx
	movq	%rbx, %rdx
	popq	%rbx
	.cfi_def_cfa_offset 32
	popq	%rbp
	.cfi_def_cfa_offset 24
	popq	%r12
	.cfi_def_cfa_offset 16
	popq	%r13
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L16:
	.cfi_restore_state
	movl	$3, %eax
	jmp	.L25
	.p2align 4,,10
	.p2align 3
.L3:
	movq	40(%rdi), %rax
	testq	%rax, %rax
	je	.L11
	movq	48(%rdi), %rsi
	xorl	%edi, %edi
	call	*%rax
.L11:
	xorl	%ebx, %ebx
.L9:
	addq	$8, %rsp
	.cfi_def_cfa_offset 40
	movq	%rbx, %rdx
	xorl	%eax, %eax
	popq	%rbx
	.cfi_def_cfa_offset 32
	popq	%rbp
	.cfi_def_cfa_offset 24
	popq	%r12
	.cfi_def_cfa_offset 16
	popq	%r13
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE2:
	.size	trace_inline, .-trace_inline
	.p2align 4
	.globl	trace_product_inline
	.type	trace_product_inline, @function
trace_product_inline:
.LFB4:
	.cfi_startproc
	endbr64
	movq	%rdi, %r10
	testq	%rsi, %rsi
	je	.L41
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
	movq	%rsi, %r14
	pushq	%r13
	.cfi_def_cfa_offset 32
	.cfi_offset 13, -32
	pushq	%r12
	.cfi_def_cfa_offset 40
	.cfi_offset 12, -40
	pushq	%rbp
	.cfi_def_cfa_offset 48
	.cfi_offset 6, -48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	subq	$40, %rsp
	.cfi_def_cfa_offset 96
	cmpl	$17, (%rsi)
	jne	.L46
	movq	24(%rsi), %r12
	cmpq	32(%rsi), %r12
	jne	.L46
	movq	56(%rsi), %r9
	cmpq	%r12, %r9
	jb	.L46
	testq	%r12, %r12
	je	.L30
	movq	8(%rsi), %r11
	testq	%r11, %r11
	je	.L46
	movq	16(%rsi), %rax
	movq	%rax, 8(%rsp)
	testq	%rax, %rax
	je	.L46
	movq	%r12, %rax
	mulq	%r9
	seto	%cl
	movzbl	%cl, %ecx
	jo	.L47
	shrq	$62, %rax
	jne	.L47
	movq	%r12, %r15
	imulq	%r12, %r15
	testq	%r15, %r15
	je	.L30
	xorl	%r8d, %r8d
	movq	%r15, (%rsp)
	xorl	%r13d, %r13d
	movq	8(%rsp), %r15
	movq	%r8, %rax
	movq	%rdi, 24(%rsp)
	movq	%rcx, %r8
	movq	%rax, %rcx
	jmp	.L38
	.p2align 4,,10
	.p2align 3
.L36:
	movq	16(%r14), %rax
	movq	56(%r14), %r9
	movq	8(%r14), %r11
	movq	%rax, 8(%rsp)
	movq	%rax, %r15
.L38:
	movq	(%rsp), %r10
	movl	$4096, %eax
	movq	%rcx, %rbx
	movq	%r8, %rbp
	subq	%r13, %r10
	cmpq	%rax, %r10
	cmova	%rax, %r10
	movq	%r13, %rax
	xorl	%edx, %edx
	divq	%r12
	movq	%r10, %rdi
	movq	%rax, %rcx
	movq	%rdx, %rsi
#APP
# 164 "inline.c" 1
	test %rdi, %rdi
	jz 3f
	1:
	mov %rcx, %rax
	imul %r9, %rax
	add %rsi, %rax
	movslq (%r11, %rax, 4), %r8
	mov %rsi, %rax
	imul %r9, %rax
	add %rcx, %rax
	movslq (%r15, %rax, 4), %rax
	imul %r8, %rax
	cqto
	add %rax, %rbp
	adc %rdx, %rbx
	inc %rsi
	cmp %r12, %rsi
	jb 2f
	xor %rsi, %rsi
	inc %rcx
	2:
	dec %rdi
	jnz 1b
	3:
	
# 0 "" 2
#NO_APP
	movq	40(%r14), %rax
	movq	%rbp, %r8
	movq	%rbx, %rcx
	addq	%r10, %r13
	testq	%rax, %rax
	je	.L35
	movq	%rbx, 16(%rsp)
	movq	48(%r14), %rsi
	movq	%r13, %rdi
	movq	%rbp, 8(%rsp)
	call	*%rax
	movq	16(%rsp), %rcx
	movq	8(%rsp), %r8
.L35:
	movq	(%rsp), %rax
	cmpq	%rax, %r13
	jb	.L36
	movq	24(%rsp), %r10
	movq	%rbp, %rax
	movq	%rbx, %rdx
	xorl	%ecx, %ecx
.L34:
	movq	%rax, 16(%r10)
	movq	%r10, %rax
	movl	%ecx, (%r10)
	movq	%rdx, 24(%r10)
	addq	$40, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	popq	%rbx
	.cfi_def_cfa_offset 48
	popq	%rbp
	.cfi_def_cfa_offset 40
	popq	%r12
	.cfi_def_cfa_offset 32
	popq	%r13
	.cfi_def_cfa_offset 24
	popq	%r14
	.cfi_def_cfa_offset 16
	popq	%r15
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L46:
	.cfi_restore_state
	movl	$3, %ecx
.L29:
	xorl	%eax, %eax
	xorl	%edx, %edx
	jmp	.L34
	.p2align 4,,10
	.p2align 3
.L30:
	movq	40(%r14), %rax
	testq	%rax, %rax
	je	.L40
	movq	%r10, (%rsp)
	movq	48(%r14), %rsi
	xorl	%edi, %edi
	call	*%rax
	movq	(%rsp), %r10
.L40:
	xorl	%eax, %eax
	xorl	%edx, %edx
	xorl	%ecx, %ecx
	jmp	.L34
	.p2align 4,,10
	.p2align 3
.L41:
	.cfi_def_cfa_offset 8
	.cfi_restore 3
	.cfi_restore 6
	.cfi_restore 12
	.cfi_restore 13
	.cfi_restore 14
	.cfi_restore 15
	xorl	%eax, %eax
	movl	$3, %ecx
	xorl	%edx, %edx
	movq	%rax, 16(%rdi)
	movq	%rdi, %rax
	movl	%ecx, (%rdi)
	movq	%rdx, 24(%rdi)
	ret
	.p2align 4,,10
	.p2align 3
.L47:
	.cfi_def_cfa_offset 96
	.cfi_offset 3, -56
	.cfi_offset 6, -48
	.cfi_offset 12, -40
	.cfi_offset 13, -32
	.cfi_offset 14, -24
	.cfi_offset 15, -16
	movl	$2, %ecx
	jmp	.L29
	.cfi_endproc
.LFE4:
	.size	trace_product_inline, .-trace_product_inline
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.1) 13.3.0"
	.section	.note.GNU-stack,"",@progbits
	.section	.note.gnu.property,"a"
	.align 8
	.long	1f - 0f
	.long	4f - 1f
	.long	5
0:
	.string	"GNU"
1:
	.align 8
	.long	0xc0000002
	.long	3f - 2f
2:
	.long	0x3
3:
	.align 8
4:
