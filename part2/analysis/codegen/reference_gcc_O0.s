	.file	"reference.c"
	.text
	.type	validate, @function
validate:
.LFB0:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movq	%rdi, -24(%rbp)
	movl	%esi, %eax
	movb	%al, -28(%rbp)
	cmpq	$0, -24(%rbp)
	jne	.L2
	movl	$3, %eax
	jmp	.L3
.L2:
	movq	-24(%rbp), %rax
	movl	(%rax), %eax
	cmpl	$17, %eax
	je	.L4
	movl	$3, %eax
	jmp	.L3
.L4:
	movq	-24(%rbp), %rax
	movq	24(%rax), %rdx
	movq	-24(%rbp), %rax
	movq	32(%rax), %rax
	cmpq	%rax, %rdx
	je	.L5
	movl	$3, %eax
	jmp	.L3
.L5:
	movq	-24(%rbp), %rax
	movq	56(%rax), %rdx
	movq	-24(%rbp), %rax
	movq	24(%rax), %rax
	cmpq	%rax, %rdx
	jnb	.L6
	movl	$3, %eax
	jmp	.L3
.L6:
	movq	-24(%rbp), %rax
	movq	24(%rax), %rax
	movq	%rax, -8(%rbp)
	cmpq	$0, -8(%rbp)
	jne	.L7
	movl	$0, %eax
	jmp	.L3
.L7:
	movq	-24(%rbp), %rax
	movq	8(%rax), %rax
	testq	%rax, %rax
	jne	.L8
	movl	$3, %eax
	jmp	.L3
.L8:
	cmpb	$0, -28(%rbp)
	je	.L9
	movq	-24(%rbp), %rax
	movq	16(%rax), %rax
	testq	%rax, %rax
	jne	.L9
	movl	$3, %eax
	jmp	.L3
.L9:
	movq	-24(%rbp), %rax
	movq	56(%rax), %rdx
	movl	$0, %ecx
	movq	%rdx, %rax
	mulq	-8(%rbp)
	jno	.L10
	movl	$1, %ecx
.L10:
	movq	%rcx, %rax
	testq	%rax, %rax
	je	.L12
	movl	$2, %eax
	jmp	.L3
.L12:
	movq	-24(%rbp), %rax
	movq	56(%rax), %rax
	imulq	-8(%rbp), %rax
	movabsq	$4611686018427387903, %rdx
	cmpq	%rax, %rdx
	jnb	.L13
	movl	$2, %eax
	jmp	.L3
.L13:
	movl	$0, %eax
.L3:
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE0:
	.size	validate, .-validate
	.globl	trace_ref
	.type	trace_ref, @function
trace_ref:
.LFB1:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%rbx
	subq	$104, %rsp
	.cfi_offset 3, -24
	movq	%rdi, -104(%rbp)
	movq	%fs:40, %rax
	movq	%rax, -24(%rbp)
	xorl	%eax, %eax
	movl	$0, -48(%rbp)
	movq	$0, -40(%rbp)
	movq	-104(%rbp), %rax
	movl	$0, %esi
	movq	%rax, %rdi
	call	validate
	movl	%eax, -48(%rbp)
	movl	-48(%rbp), %eax
	testl	%eax, %eax
	je	.L15
	movq	-48(%rbp), %rax
	movq	-40(%rbp), %rdx
	jmp	.L25
.L15:
	movq	-104(%rbp), %rax
	movq	24(%rax), %rax
	movq	%rax, -64(%rbp)
	movq	$0, -80(%rbp)
	movq	$0, -88(%rbp)
	movq	$0, -72(%rbp)
	jmp	.L17
.L22:
	movq	-104(%rbp), %rax
	movq	8(%rax), %rdx
	movq	-104(%rbp), %rax
	movq	56(%rax), %rax
	addq	$1, %rax
	imulq	-72(%rbp), %rax
	salq	$2, %rax
	addq	%rdx, %rax
	movl	(%rax), %eax
	cltq
	movq	%rax, -56(%rbp)
	movq	-88(%rbp), %rdx
	movl	$0, %ecx
	movq	-56(%rbp), %rax
	addq	%rdx, %rax
	jno	.L18
	movl	$1, %ecx
.L18:
	movq	%rax, -88(%rbp)
	movq	%rcx, %rax
	andl	$1, %eax
	testb	%al, %al
	je	.L20
	movl	$2, -48(%rbp)
	movq	-48(%rbp), %rax
	movq	-40(%rbp), %rdx
	jmp	.L25
.L20:
	addq	$1, -80(%rbp)
	movq	-104(%rbp), %rax
	movq	40(%rax), %rax
	testq	%rax, %rax
	je	.L21
	movq	-80(%rbp), %rax
	andl	$4095, %eax
	testq	%rax, %rax
	jne	.L21
	movq	-104(%rbp), %rax
	movq	40(%rax), %rcx
	movq	-104(%rbp), %rax
	movq	48(%rax), %rdx
	movq	-80(%rbp), %rax
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	*%rcx
.L21:
	addq	$1, -72(%rbp)
.L17:
	movq	-72(%rbp), %rax
	cmpq	-64(%rbp), %rax
	jb	.L22
	movq	-104(%rbp), %rax
	movq	40(%rax), %rax
	testq	%rax, %rax
	je	.L23
	cmpq	$0, -80(%rbp)
	je	.L24
	movq	-80(%rbp), %rax
	andl	$4095, %eax
	testq	%rax, %rax
	je	.L23
.L24:
	movq	-104(%rbp), %rax
	movq	40(%rax), %rcx
	movq	-104(%rbp), %rax
	movq	48(%rax), %rdx
	movq	-80(%rbp), %rax
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	*%rcx
.L23:
	movq	-88(%rbp), %rax
	movq	%rax, -40(%rbp)
	movq	-48(%rbp), %rax
	movq	-40(%rbp), %rdx
.L25:
	movq	%rax, %rsi
	movq	%rdx, %rdi
	movq	%rax, %rcx
	movq	%rdx, %rbx
	movl	%esi, %eax
	movq	%rbx, %rdx
	movq	-24(%rbp), %rcx
	subq	%fs:40, %rcx
	je	.L26
	call	__stack_chk_fail@PLT
.L26:
	movq	-8(%rbp), %rbx
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE1:
	.size	trace_ref, .-trace_ref
	.globl	trace_product_ref
	.type	trace_product_ref, @function
trace_product_ref:
.LFB2:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	subq	$112, %rsp
	movq	%rdi, -104(%rbp)
	movq	%rsi, -112(%rbp)
	movl	$0, -32(%rbp)
	movq	$0, -16(%rbp)
	movq	$0, -8(%rbp)
	movq	-112(%rbp), %rax
	movl	$1, %esi
	movq	%rax, %rdi
	call	validate
	movl	%eax, -32(%rbp)
	movl	-32(%rbp), %eax
	testl	%eax, %eax
	je	.L28
	movq	-104(%rbp), %rcx
	movq	-32(%rbp), %rax
	movq	-24(%rbp), %rdx
	movq	%rax, (%rcx)
	movq	%rdx, 8(%rcx)
	movq	-16(%rbp), %rax
	movq	-8(%rbp), %rdx
	movq	%rax, 16(%rcx)
	movq	%rdx, 24(%rcx)
	jmp	.L37
.L28:
	movq	-112(%rbp), %rax
	movq	24(%rax), %rax
	movq	%rax, -72(%rbp)
	movq	-112(%rbp), %rax
	movq	56(%rax), %rax
	movq	%rax, -64(%rbp)
	movq	$0, -96(%rbp)
	movq	$0, -48(%rbp)
	movq	$0, -40(%rbp)
	movq	$0, -88(%rbp)
	jmp	.L30
.L34:
	movq	$0, -80(%rbp)
	jmp	.L31
.L33:
	movq	-112(%rbp), %rax
	movq	8(%rax), %rdx
	movq	-88(%rbp), %rax
	imulq	-64(%rbp), %rax
	movq	%rax, %rcx
	movq	-80(%rbp), %rax
	addq	%rcx, %rax
	salq	$2, %rax
	addq	%rdx, %rax
	movl	(%rax), %eax
	movslq	%eax, %rdx
	movq	-112(%rbp), %rax
	movq	16(%rax), %rcx
	movq	-80(%rbp), %rax
	imulq	-64(%rbp), %rax
	movq	%rax, %rsi
	movq	-88(%rbp), %rax
	addq	%rsi, %rax
	salq	$2, %rax
	addq	%rcx, %rax
	movl	(%rax), %eax
	cltq
	imulq	%rdx, %rax
	movq	%rax, -56(%rbp)
	movq	-56(%rbp), %rax
	cqto
	addq	%rax, -48(%rbp)
	adcq	%rdx, -40(%rbp)
	addq	$1, -96(%rbp)
	movq	-112(%rbp), %rax
	movq	40(%rax), %rax
	testq	%rax, %rax
	je	.L32
	movq	-96(%rbp), %rax
	andl	$4095, %eax
	testq	%rax, %rax
	jne	.L32
	movq	-112(%rbp), %rax
	movq	40(%rax), %rcx
	movq	-112(%rbp), %rax
	movq	48(%rax), %rdx
	movq	-96(%rbp), %rax
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	*%rcx
.L32:
	addq	$1, -80(%rbp)
.L31:
	movq	-80(%rbp), %rax
	cmpq	-72(%rbp), %rax
	jb	.L33
	addq	$1, -88(%rbp)
.L30:
	movq	-88(%rbp), %rax
	cmpq	-72(%rbp), %rax
	jb	.L34
	movq	-112(%rbp), %rax
	movq	40(%rax), %rax
	testq	%rax, %rax
	je	.L35
	cmpq	$0, -96(%rbp)
	je	.L36
	movq	-96(%rbp), %rax
	andl	$4095, %eax
	testq	%rax, %rax
	je	.L35
.L36:
	movq	-112(%rbp), %rax
	movq	40(%rax), %rcx
	movq	-112(%rbp), %rax
	movq	48(%rax), %rdx
	movq	-96(%rbp), %rax
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	*%rcx
.L35:
	movq	-48(%rbp), %rax
	movq	-40(%rbp), %rdx
	movq	%rax, -16(%rbp)
	movq	%rdx, -8(%rbp)
	movq	-104(%rbp), %rcx
	movq	-32(%rbp), %rax
	movq	-24(%rbp), %rdx
	movq	%rax, (%rcx)
	movq	%rdx, 8(%rcx)
	movq	-16(%rbp), %rax
	movq	-8(%rbp), %rdx
	movq	%rax, 16(%rcx)
	movq	%rdx, 24(%rcx)
.L37:
	movq	-104(%rbp), %rax
	leave
	.cfi_def_cfa 7, 8
	ret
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
