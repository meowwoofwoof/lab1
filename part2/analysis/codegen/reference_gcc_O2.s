	.file	"reference.c"
	.text
	.p2align 4
	.type	validate.part.0, @function
validate.part.0:
.LFB3:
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
.LFE3:
	.size	validate.part.0, .-validate.part.0
	.p2align 4
	.globl	trace_ref
	.type	trace_ref, @function
trace_ref:
.LFB1:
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
	je	.L28
	cmpl	$17, (%rdi)
	movq	%rdi, %r12
	jne	.L28
	xorl	%esi, %esi
	call	validate.part.0
	movl	%eax, %ebp
	testl	%eax, %eax
	jne	.L41
	movq	40(%rdi), %rax
	movq	24(%rdi), %r14
	movq	%rax, %rdx
	testq	%r14, %r14
	je	.L42
	movq	8(%rdi), %rdx
	xorl	%ebx, %ebx
	movslq	(%rdx), %r13
	jmp	.L22
	.p2align 4,,10
	.p2align 3
.L26:
	movq	56(%r12), %rax
	leaq	1(%rax), %rdx
	movq	8(%r12), %rax
	imulq	%rbx, %rdx
	movslq	(%rax,%rdx,4), %rdx
	addq	%r13, %rdx
	movq	%rdx, %r13
	jo	.L30
	movq	40(%r12), %rax
.L22:
	addq	$1, %rbx
	testq	%rax, %rax
	je	.L25
	testl	$4095, %ebx
	jne	.L25
	movq	48(%r12), %rsi
	movq	%rbx, %rdi
	call	*%rax
.L25:
	cmpq	%rbx, %r14
	jne	.L26
	movq	40(%r12), %rdx
	testq	%rdx, %rdx
	je	.L18
	testl	$4095, %ebx
	je	.L18
.L20:
	movq	48(%r12), %rsi
	movq	%rbx, %rdi
	call	*%rdx
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	movl	%ebp, %eax
	movq	%r13, %rdx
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
.L28:
	.cfi_restore_state
	movl	$3, %ebp
.L41:
	xorl	%r13d, %r13d
.L18:
	popq	%rbx
	.cfi_remember_state
	.cfi_def_cfa_offset 40
	movl	%ebp, %eax
	movq	%r13, %rdx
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
.L30:
	.cfi_restore_state
	movl	$2, %ebp
	jmp	.L41
.L42:
	xorl	%ebx, %ebx
	xorl	%r13d, %r13d
	testq	%rax, %rax
	jne	.L20
	jmp	.L18
	.cfi_endproc
.LFE1:
	.size	trace_ref, .-trace_ref
	.p2align 4
	.globl	trace_product_ref
	.type	trace_product_ref, @function
trace_product_ref:
.LFB2:
	.cfi_startproc
	endbr64
	pushq	%r15
	.cfi_def_cfa_offset 16
	.cfi_offset 15, -16
	pushq	%r14
	.cfi_def_cfa_offset 24
	.cfi_offset 14, -24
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
	movq	%rdi, %rbx
	subq	$72, %rsp
	.cfi_def_cfa_offset 128
	testq	%rsi, %rsi
	je	.L55
	cmpl	$17, (%rsi)
	movq	%rsi, %r13
	jne	.L55
	movl	$1, %esi
	movq	%r13, %rdi
	call	validate.part.0
	movl	%eax, %r12d
	testl	%eax, %eax
	jne	.L44
	movq	24(%r13), %rdi
	movq	56(%r13), %r11
	movq	40(%r13), %rcx
	testq	%rdi, %rdi
	je	.L47
	movl	%eax, 52(%rsp)
	xorl	%r10d, %r10d
	xorl	%esi, %esi
	xorl	%r14d, %r14d
	movq	%rbx, 56(%rsp)
	leaq	0(,%r11,4), %r9
	xorl	%r15d, %r15d
	movq	%rdi, %r12
	movq	%r11, 40(%rsp)
	movq	%r13, %r11
	.p2align 4,,10
	.p2align 3
.L48:
	movq	%rdi, 16(%rsp)
	movq	%r12, %rbx
	leaq	0(,%r10,4), %r13
	leaq	0(,%rsi,4), %rbp
	movq	%rsi, 24(%rsp)
	subq	%rdi, %rbx
	movq	%r10, 32(%rsp)
	movq	%r13, %r10
	movq	%rbp, %r13
	movq	%r12, %rbp
	movq	%r9, %r12
	.p2align 4,,10
	.p2align 3
.L50:
	movq	8(%r11), %rax
	movq	16(%r11), %rdx
	movslq	(%rax,%r10), %rax
	movslq	(%rdx,%r13), %rdx
	imulq	%rdx, %rax
	cqto
	addq	%rax, %r14
	adcq	%rdx, %r15
	addq	$1, %rbx
	testq	%rcx, %rcx
	je	.L49
	testl	$4095, %ebx
	jne	.L49
	movq	%r10, 8(%rsp)
	movq	48(%r11), %rsi
	movq	%rbx, %rdi
	movq	%r11, (%rsp)
	call	*%rcx
	movq	(%rsp), %r11
	movq	8(%rsp), %r10
	movq	40(%r11), %rcx
.L49:
	addq	$4, %r10
	addq	%r12, %r13
	cmpq	%rbp, %rbx
	jne	.L50
	movq	24(%rsp), %rsi
	movq	16(%rsp), %rdi
	movq	%r12, %r9
	movq	32(%rsp), %r10
	movq	40(%rsp), %rax
	addq	$1, %rsi
	leaq	(%rbx,%rdi), %r12
	addq	%rax, %r10
	cmpq	%rsi, %rdi
	jne	.L48
	movl	52(%rsp), %r12d
	movq	56(%rsp), %rbx
	movq	%r11, %r13
	testq	%rcx, %rcx
	je	.L46
	imulq	%rdi, %rdi
	testq	%rdi, %rdi
	je	.L52
	testl	$4095, %edi
	je	.L46
.L52:
	movq	48(%r13), %rsi
	call	*%rcx
.L46:
	movl	%r12d, (%rbx)
	movq	%rbx, %rax
	movq	%r14, 16(%rbx)
	movq	%r15, 24(%rbx)
	addq	$72, %rsp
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
.L55:
	.cfi_restore_state
	movl	$3, %r12d
.L44:
	xorl	%r14d, %r14d
	xorl	%r15d, %r15d
	jmp	.L46
.L47:
	xorl	%r14d, %r14d
	xorl	%r15d, %r15d
	testq	%rcx, %rcx
	jne	.L52
	jmp	.L46
	.cfi_endproc
.LFE2:
	.size	trace_product_ref, .-trace_product_ref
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
