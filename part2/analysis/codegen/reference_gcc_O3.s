	.file	"reference.c"
	.text
	.p2align 4
	.globl	trace_ref
	.type	trace_ref, @function
trace_ref:
.LFB1:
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
	subq	$8, %rsp
	.cfi_def_cfa_offset 64
	testq	%rdi, %rdi
	je	.L23
	cmpl	$17, (%rdi)
	movq	%rdi, %r12
	jne	.L23
	movq	24(%rdi), %r14
	cmpq	32(%rdi), %r14
	jne	.L23
	movq	56(%rdi), %rdx
	cmpq	%r14, %rdx
	jb	.L23
	testq	%r14, %r14
	je	.L3
	movq	8(%rdi), %rcx
	testq	%rcx, %rcx
	je	.L23
	movq	%rdx, %rax
	mulq	%r14
	seto	%bpl
	movzbl	%bpl, %ebp
	jo	.L24
	shrq	$62, %rax
	jne	.L24
	movslq	(%rcx), %rbx
.L10:
	movq	40(%r12), %r13
	addq	$1, %rbp
	testq	%r13, %r13
	je	.L15
	testl	$4095, %ebp
	jne	.L15
	movq	48(%r12), %rsi
	movq	%rbp, %rdi
	call	*%r13
.L15:
	cmpq	%r14, %rbp
	je	.L11
	movq	56(%r12), %rax
	movq	8(%r12), %rcx
	leaq	1(%rax), %rdx
	movq	%rdx, %rax
	imulq	%rbp, %rax
	movslq	(%rcx,%rax,4), %rax
	addq	%rbx, %rax
	seto	%r15b
	movq	%rax, %rbx
	movzbl	%r15b, %r15d
	jo	.L24
	testq	%r13, %r13
	jne	.L10
	addq	$1, %rbp
	cmpq	%r14, %rbp
	jnb	.L11
	.p2align 4,,10
	.p2align 3
.L40:
	movq	%rdx, %rax
	imulq	%rbp, %rax
	movslq	(%rcx,%rax,4), %rax
	addq	%rax, %rbx
	jo	.L39
	addq	$1, %rbp
	cmpq	%r14, %rbp
	jb	.L40
.L11:
	movq	40(%r12), %rax
	movq	%rbx, %r15
	testq	%rax, %rax
	je	.L17
	testl	$4095, %ebp
	je	.L17
.L18:
	movq	48(%r12), %rsi
	movq	%rbp, %rdi
	call	*%rax
.L17:
	xorl	%eax, %eax
	jmp	.L36
	.p2align 4,,10
	.p2align 3
.L23:
	movl	$3, %eax
.L2:
	xorl	%r15d, %r15d
.L36:
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 56
	movq	%r15, %rdx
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
.L39:
	.cfi_restore_state
	movl	$2, %eax
	jmp	.L36
	.p2align 4,,10
	.p2align 3
.L24:
	movl	$2, %eax
	jmp	.L2
	.p2align 4,,10
	.p2align 3
.L3:
	movq	40(%rdi), %rax
	xorl	%ebp, %ebp
	xorl	%r15d, %r15d
	testq	%rax, %rax
	jne	.L18
	xorl	%eax, %eax
	jmp	.L36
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
	subq	$88, %rsp
	.cfi_def_cfa_offset 144
	testq	%rsi, %rsi
	je	.L65
	cmpl	$17, (%rsi)
	movq	%rsi, %r12
	jne	.L65
	movq	24(%rsi), %rbp
	cmpq	32(%rsi), %rbp
	jne	.L65
	movq	56(%rsi), %rax
	movq	%rax, 56(%rsp)
	cmpq	%rbp, %rax
	jb	.L65
	testq	%rbp, %rbp
	je	.L43
	movq	8(%rsi), %rdi
	testq	%rdi, %rdi
	je	.L65
	movq	16(%rsi), %rsi
	testq	%rsi, %rsi
	je	.L65
	mulq	%rbp
	jo	.L80
	shrq	$62, %rax
	jne	.L80
	movq	56(%rsp), %rax
	movq	%rbx, 72(%rsp)
	xorl	%r10d, %r10d
	xorl	%r11d, %r11d
	movq	$0, 40(%rsp)
	movq	40(%r12), %rcx
	movq	$0, 64(%rsp)
	leaq	0(,%rax,4), %r15
	movq	$0, 48(%rsp)
	movq	$0, 32(%rsp)
	movq	32(%rsp), %rax
	.p2align 4,,10
	.p2align 3
.L48:
	leaq	0(,%rax,4), %r14
	movq	48(%rsp), %rax
	movq	40(%rsp), %r13
	xorl	%ebx, %ebx
	leaq	1(%rax), %r8
	movq	%r8, %rax
	movq	%r15, %r8
	movq	%rbp, %r15
	movq	%rax, %rbp
.L56:
	movslq	(%rsi,%r14), %rdx
	movslq	(%rdi,%r13), %rax
	imulq	%rdx, %rax
	cqto
	addq	%rax, %r10
	leaq	0(%rbp,%rbx), %rax
	adcq	%rdx, %r11
	testq	%rcx, %rcx
	je	.L67
	testl	$4095, %eax
	jne	.L68
	addq	$1, %rbx
	movq	%r10, (%rsp)
	movq	48(%r12), %rsi
	movq	%rax, %rdi
	movq	%r8, 24(%rsp)
	movq	%r11, 8(%rsp)
	call	*%rcx
	cmpq	%r15, %rbx
	movq	40(%r12), %rcx
	movq	(%rsp), %r10
	movq	8(%rsp), %r11
	movq	24(%rsp), %r8
	je	.L84
	movq	8(%r12), %rdi
	movq	16(%r12), %rsi
	addq	$4, %r13
	addq	%r8, %r14
	jmp	.L56
	.p2align 4,,10
	.p2align 3
.L65:
	movl	$3, %eax
.L42:
	xorl	%r10d, %r10d
	xorl	%r11d, %r11d
.L47:
	movl	%eax, (%rbx)
	movq	%rbx, %rax
	movq	%r10, 16(%rbx)
	movq	%r11, 24(%rbx)
	addq	$88, %rsp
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
.L43:
	.cfi_restore_state
	movq	40(%rsi), %rax
	xorl	%r10d, %r10d
	xorl	%r11d, %r11d
	testq	%rax, %rax
	je	.L58
.L57:
	movq	%r10, (%rsp)
	movq	48(%r12), %rsi
	movq	%rbp, %rdi
	movq	%r11, 8(%rsp)
	call	*%rax
	movq	(%rsp), %r10
	movq	8(%rsp), %r11
.L58:
	xorl	%eax, %eax
	jmp	.L47
	.p2align 4,,10
	.p2align 3
.L68:
	leaq	1(%rbx), %rdx
	movq	%rcx, %rax
	cmpq	%r15, %rdx
	je	.L85
.L54:
	testq	%rcx, %rcx
	jne	.L49
	movq	56(%rsp), %r14
	movq	64(%rsp), %r9
	movq	%r15, %rbp
	movq	%r8, %r15
	movq	32(%rsp), %r13
	movq	%r14, %rcx
	imulq	%rdx, %rcx
	addq	%r9, %rdx
	movslq	(%rdi,%rdx,4), %rdx
	leaq	(%rcx,%r13), %r8
	movslq	(%rsi,%r8,4), %r8
	imulq	%rdx, %r8
	leaq	2(%rbx), %rdx
	movq	%r8, %r9
	sarq	$63, %r9
	addq	%r8, %r10
	adcq	%r9, %r11
	cmpq	%rbp, %rdx
	jnb	.L50
	movq	40(%rsp), %rbx
	addq	%r14, %rcx
	addq	%r13, %rcx
	leaq	(%rsi,%rcx,4), %rsi
	addq	%rbx, %rdi
	.p2align 4,,10
	.p2align 3
.L51:
	movslq	(%rdi,%rdx,4), %rcx
	movslq	(%rsi), %r8
	imulq	%r8, %rcx
	movq	%rcx, %rbx
	sarq	$63, %rbx
	addq	%rcx, %r10
	adcq	%rbx, %r11
	addq	$1, %rdx
	addq	%r15, %rsi
	cmpq	%rdx, %rbp
	jne	.L51
.L50:
	addq	$1, 32(%rsp)
	movq	32(%rsp), %rbx
	movq	56(%rsp), %rsi
	addq	%rbp, 48(%rsp)
	addq	%rsi, 64(%rsp)
	addq	%r15, 40(%rsp)
	cmpq	%rbp, %rbx
	je	.L55
	movq	%rax, %rcx
	movq	8(%r12), %rdi
	movq	16(%r12), %rsi
	movq	%rbx, %rax
	jmp	.L48
	.p2align 4,,10
	.p2align 3
.L67:
	leaq	1(%rbx), %rdx
	xorl	%eax, %eax
	cmpq	%r15, %rdx
	jne	.L54
.L85:
	movq	%r15, %rbp
	movq	%r8, %r15
	jmp	.L50
	.p2align 4,,10
	.p2align 3
.L49:
	addq	$4, %r13
	addq	%r8, %r14
	movq	%rax, %rcx
	movq	%rdx, %rbx
	jmp	.L56
	.p2align 4,,10
	.p2align 3
.L84:
	movq	%r15, %rbp
	movq	%rcx, %rax
	movq	%r8, %r15
	jmp	.L50
.L55:
	movq	72(%rsp), %rbx
	testq	%rax, %rax
	je	.L58
	imulq	%rbp, %rbp
	testq	%rbp, %rbp
	je	.L57
	testl	$4095, %ebp
	jne	.L57
	xorl	%eax, %eax
	jmp	.L47
.L80:
	movl	$2, %eax
	jmp	.L42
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
