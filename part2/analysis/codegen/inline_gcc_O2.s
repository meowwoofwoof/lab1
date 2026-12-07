	.file	"inline.c"
	.text
	.p2align 4
	.type	validate.part.0, @function
validate.part.0:
.LFB5:
	.cfi_startproc
	movq	24(%rdi), %rax
	movl	$3, %ecx
	cmpq	32(%rdi), %rax
	jne	.L1
	movq	56(%rdi), %rdx
	cmpq	%rax, %rdx
	jb	.L1
	xorl	%ecx, %ecx
	testq	%rax, %rax
	je	.L1
	cmpq	$0, 8(%rdi)
	je	.L10
	testb	%sil, %sil
	jne	.L14
.L3:
	mulq	%rdx
	jo	.L5
	xorl	%ecx, %ecx
	shrq	$62, %rax
	setne	%cl
	addl	%ecx, %ecx
.L1:
	movl	%ecx, %eax
	ret
	.p2align 4,,10
	.p2align 3
.L14:
	cmpq	$0, 16(%rdi)
	jne	.L3
.L10:
	movl	$3, %ecx
	jmp	.L1
.L5:
	movl	$2, %ecx
	jmp	.L1
	.cfi_endproc
.LFE5:
	.size	validate.part.0, .-validate.part.0
	.p2align 4
	.globl	trace_inline
	.type	trace_inline, @function
trace_inline:
.LFB2:
	.cfi_startproc
	endbr64
	pushq	%r14
	.cfi_def_cfa_offset 16
	.cfi_offset 14, -16
	pushq	%r13
	.cfi_def_cfa_offset 24
	.cfi_offset 13, -24
	pushq	%r12
	.cfi_def_cfa_offset 32
	.cfi_offset 12, -32
	pushq	%rbp
	.cfi_def_cfa_offset 40
	.cfi_offset 6, -40
	pushq	%rbx
	.cfi_def_cfa_offset 48
	.cfi_offset 3, -48
	testq	%rdi, %rdi
	je	.L26
	cmpl	$17, (%rdi)
	movq	%rdi, %r13
	jne	.L26
	xorl	%esi, %esi
	call	validate.part.0
	movl	%eax, %ebp
	testl	%eax, %eax
	jne	.L33
	movq	24(%rdi), %r14
	testq	%r14, %r14
	je	.L19
	xorl	%ebx, %ebx
	xorl	%r12d, %r12d
	jmp	.L21
	.p2align 4,,10
	.p2align 3
.L34:
	movq	40(%r13), %rax
	addq	%rdi, %r12
	testq	%rax, %rax
	je	.L20
	movq	48(%r13), %rsi
	movq	%r12, %rdi
	call	*%rax
.L20:
	cmpq	%r14, %r12
	jnb	.L18
.L21:
	movq	%r14, %rdi
	movl	$4096, %eax
	movq	8(%r13), %r8
	movq	56(%r13), %r9
	subq	%r12, %rdi
	movq	%rbx, %rdx
	movq	%r12, %rcx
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
	imul %r9, %rax
	add %rcx, %rax
	movslq (%r8, %rax, 4), %rax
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
	je	.L34
	movl	$2, %ebp
.L33:
	xorl	%ebx, %ebx
.L18:
	movl	%ebp, %eax
	movq	%rbx, %rdx
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	popq	%rbp
	.cfi_def_cfa_offset 32
	popq	%r12
	.cfi_def_cfa_offset 24
	popq	%r13
	.cfi_def_cfa_offset 16
	popq	%r14
	.cfi_def_cfa_offset 8
	ret
	.p2align 4,,10
	.p2align 3
.L26:
	.cfi_restore_state
	movl	$3, %ebp
	jmp	.L33
.L19:
	movq	40(%rdi), %rax
	testq	%rax, %rax
	je	.L33
	movq	48(%rdi), %rsi
	xorl	%edi, %edi
	call	*%rax
	jmp	.L33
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
	je	.L46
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
	jne	.L47
	movl	$1, %esi
	movq	%r14, %rdi
	call	validate.part.0
	movl	%eax, %r11d
	testl	%eax, %eax
	jne	.L45
	movq	24(%r14), %r12
	movq	%r12, %r15
	imulq	%r12, %r15
	testq	%r15, %r15
	je	.L39
	movl	%eax, 20(%rsp)
	xorl	%r13d, %r13d
	xorl	%ecx, %ecx
	movq	%r10, 24(%rsp)
	movq	%r15, (%rsp)
	movq	%r14, %r15
	movq	%r12, %r14
	movq	%r13, %r12
	.p2align 4,,10
	.p2align 3
.L41:
	movq	(%rsp), %r11
	movl	$4096, %eax
	movq	%rcx, %rbp
	movq	%r13, %rbx
	movq	8(%r15), %r10
	movq	16(%r15), %r13
	subq	%r12, %r11
	movq	56(%r15), %r9
	cmpq	%rax, %r11
	cmova	%rax, %r11
	movq	%r12, %rax
	xorl	%edx, %edx
	divq	%r14
	movq	%r11, %rdi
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
	movslq (%r10, %rax, 4), %r8
	mov %rsi, %rax
	imul %r9, %rax
	add %rcx, %rax
	movslq (%r13, %rax, 4), %rax
	imul %r8, %rax
	cqto
	add %rax, %rbp
	adc %rdx, %rbx
	inc %rsi
	cmp %r14, %rsi
	jb 2f
	xor %rsi, %rsi
	inc %rcx
	2:
	dec %rdi
	jnz 1b
	3:
	
# 0 "" 2
#NO_APP
	movq	40(%r15), %rax
	movq	%rbp, %rcx
	movq	%rbx, %r13
	addq	%r11, %r12
	testq	%rax, %rax
	je	.L40
	movq	%rbp, 8(%rsp)
	movq	48(%r15), %rsi
	movq	%r12, %rdi
	call	*%rax
	movq	8(%rsp), %rcx
.L40:
	movq	(%rsp), %rax
	cmpq	%rax, %r12
	jb	.L41
	movl	20(%rsp), %r11d
	movq	24(%rsp), %r10
	movq	%rbp, %rax
	movq	%rbx, %rdx
.L38:
	movq	%rax, 16(%r10)
	movq	%r10, %rax
	movl	%r11d, (%r10)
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
.L47:
	.cfi_restore_state
	movl	$3, %r11d
.L45:
	xorl	%eax, %eax
	xorl	%edx, %edx
	jmp	.L38
	.p2align 4,,10
	.p2align 3
.L39:
	movq	40(%r14), %rax
	testq	%rax, %rax
	je	.L45
	movq	%r10, 8(%rsp)
	movq	48(%r14), %rsi
	xorl	%edi, %edi
	movl	%r11d, (%rsp)
	call	*%rax
	movl	(%rsp), %r11d
	movq	8(%rsp), %r10
	xorl	%eax, %eax
	xorl	%edx, %edx
	jmp	.L38
	.p2align 4,,10
	.p2align 3
.L46:
	.cfi_def_cfa_offset 8
	.cfi_restore 3
	.cfi_restore 6
	.cfi_restore 12
	.cfi_restore 13
	.cfi_restore 14
	.cfi_restore 15
	xorl	%eax, %eax
	movl	$3, %r11d
	xorl	%edx, %edx
	movq	%rax, 16(%rdi)
	movq	%rdi, %rax
	movl	%r11d, (%rdi)
	movq	%rdx, 24(%rdi)
	ret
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
