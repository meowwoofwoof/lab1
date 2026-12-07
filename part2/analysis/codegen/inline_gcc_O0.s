	.file	"inline.c"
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
	.type	trace_block, @function
trace_block:
.LFB1:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	movq	%rdi, -40(%rbp)
	movq	%rsi, -48(%rbp)
	movq	%rdx, -56(%rbp)
	movq	%rcx, -64(%rbp)
	movq	%r8, -72(%rbp)
	movq	-72(%rbp), %rax
	movq	(%rax), %rax
	movq	%rax, -16(%rbp)
	movq	-56(%rbp), %rax
	movq	%rax, -8(%rbp)
	movq	-40(%rbp), %rdi
	movq	-48(%rbp), %r8
	movq	-16(%rbp), %rcx
	movq	-8(%rbp), %rdx
	movq	-64(%rbp), %rax
	movq	%rcx, %rsi
	movq	%rdx, %rcx
	movq	%rax, %rdx
#APP
# 56 "inline.c" 1
	xor %r9b, %r9b
	test %rdx, %rdx
	jz 3f
	1:
	mov %rcx, %rax
	imul %r8, %rax
	add %rcx, %rax
	movslq (%rdi, %rax, 4), %rax
	add %rax, %rsi
	jo 2f
	inc %rcx
	dec %rdx
	jnz 1b
	jmp 3f
	2:
	movb $1, %r9b
	3:
	
# 0 "" 2
#NO_APP
	movq	%rsi, -16(%rbp)
	movq	%rcx, -8(%rbp)
	movq	%rdx, -64(%rbp)
	movb	%r9b, -17(%rbp)
	cmpb	$0, -17(%rbp)
	je	.L15
	movl	$0, %eax
	jmp	.L16
.L15:
	movq	-72(%rbp), %rax
	movq	-16(%rbp), %rdx
	movq	%rdx, (%rax)
	movl	$1, %eax
.L16:
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE1:
	.size	trace_block, .-trace_block
	.globl	trace_inline
	.type	trace_inline, @function
trace_inline:
.LFB2:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%rbx
	subq	$88, %rsp
	.cfi_offset 3, -24
	movq	%rdi, -88(%rbp)
	movq	%fs:40, %rax
	movq	%rax, -24(%rbp)
	xorl	%eax, %eax
	movl	$0, -48(%rbp)
	movq	$0, -40(%rbp)
	movq	-88(%rbp), %rax
	movl	$0, %esi
	movq	%rax, %rdi
	call	validate
	movl	%eax, -48(%rbp)
	movl	-48(%rbp), %eax
	testl	%eax, %eax
	je	.L18
	movq	-48(%rbp), %rax
	movq	-40(%rbp), %rdx
	jmp	.L26
.L18:
	movq	-88(%rbp), %rax
	movq	24(%rax), %rax
	movq	%rax, -56(%rbp)
	movq	$0, -72(%rbp)
	movq	$0, -80(%rbp)
	jmp	.L20
.L24:
	movq	-56(%rbp), %rax
	subq	-72(%rbp), %rax
	movq	%rax, -64(%rbp)
	cmpq	$4096, -64(%rbp)
	jbe	.L21
	movq	$4096, -64(%rbp)
.L21:
	movq	-88(%rbp), %rax
	movq	56(%rax), %rsi
	movq	-88(%rbp), %rax
	movq	8(%rax), %rax
	leaq	-80(%rbp), %rdi
	movq	-64(%rbp), %rcx
	movq	-72(%rbp), %rdx
	movq	%rdi, %r8
	movq	%rax, %rdi
	call	trace_block
	xorl	$1, %eax
	testb	%al, %al
	je	.L22
	movl	$2, -48(%rbp)
	movq	-48(%rbp), %rax
	movq	-40(%rbp), %rdx
	jmp	.L26
.L22:
	movq	-64(%rbp), %rax
	addq	%rax, -72(%rbp)
	movq	-88(%rbp), %rax
	movq	40(%rax), %rax
	testq	%rax, %rax
	je	.L20
	movq	-88(%rbp), %rax
	movq	40(%rax), %rcx
	movq	-88(%rbp), %rax
	movq	48(%rax), %rdx
	movq	-72(%rbp), %rax
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	*%rcx
.L20:
	movq	-72(%rbp), %rax
	cmpq	-56(%rbp), %rax
	jb	.L24
	cmpq	$0, -56(%rbp)
	jne	.L25
	movq	-88(%rbp), %rax
	movq	40(%rax), %rax
	testq	%rax, %rax
	je	.L25
	movq	-88(%rbp), %rax
	movq	40(%rax), %rdx
	movq	-88(%rbp), %rax
	movq	48(%rax), %rax
	movq	%rax, %rsi
	movl	$0, %edi
	call	*%rdx
.L25:
	movq	-80(%rbp), %rax
	movq	%rax, -40(%rbp)
	movq	-48(%rbp), %rax
	movq	-40(%rbp), %rdx
.L26:
	movq	%rax, %rsi
	movq	%rdx, %rdi
	movq	%rax, %rcx
	movq	%rdx, %rbx
	movl	%esi, %eax
	movq	%rbx, %rdx
	movq	-24(%rbp), %rcx
	subq	%fs:40, %rcx
	je	.L27
	call	__stack_chk_fail@PLT
.L27:
	movq	-8(%rbp), %rbx
	leave
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE2:
	.size	trace_inline, .-trace_inline
	.type	product_block, @function
product_block:
.LFB3:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%r13
	pushq	%r12
	pushq	%rbx
	.cfi_offset 13, -24
	.cfi_offset 12, -32
	.cfi_offset 3, -40
	movq	%rdi, -64(%rbp)
	movq	%rsi, -72(%rbp)
	movq	%rdx, -80(%rbp)
	movq	%rcx, -88(%rbp)
	movq	%r8, -96(%rbp)
	movq	%r9, -104(%rbp)
	movq	16(%rbp), %rax
	movq	(%rax), %rax
	movq	%rax, -56(%rbp)
	movq	24(%rbp), %rax
	movq	(%rax), %rax
	movq	%rax, -48(%rbp)
	movq	-96(%rbp), %rax
	movl	$0, %edx
	divq	-80(%rbp)
	movq	%rax, -40(%rbp)
	movq	-96(%rbp), %rax
	movl	$0, %edx
	divq	-80(%rbp)
	movq	%rdx, -32(%rbp)
	movq	-64(%rbp), %r11
	movq	-72(%rbp), %rbx
	movq	-80(%rbp), %r12
	movq	-88(%rbp), %r13
	movq	-56(%rbp), %rdi
	movq	-48(%rbp), %rsi
	movq	-40(%rbp), %rcx
	movq	-32(%rbp), %rdx
	movq	-104(%rbp), %rax
	movq	%rdi, %r10
	movq	%rsi, %r9
	movq	%rcx, %rdi
	movq	%rdx, %rsi
	movq	%rax, %rcx
#APP
# 164 "inline.c" 1
	test %rcx, %rcx
	jz 3f
	1:
	mov %rdi, %rax
	imul %r13, %rax
	add %rsi, %rax
	movslq (%r11, %rax, 4), %r8
	mov %rsi, %rax
	imul %r13, %rax
	add %rdi, %rax
	movslq (%rbx, %rax, 4), %rax
	imul %r8, %rax
	cqto
	add %rax, %r10
	adc %rdx, %r9
	inc %rsi
	cmp %r12, %rsi
	jb 2f
	xor %rsi, %rsi
	inc %rdi
	2:
	dec %rcx
	jnz 1b
	3:
	
# 0 "" 2
#NO_APP
	movq	%r10, -56(%rbp)
	movq	%r9, -48(%rbp)
	movq	%rdi, -40(%rbp)
	movq	%rsi, -32(%rbp)
	movq	%rcx, -104(%rbp)
	movq	16(%rbp), %rax
	movq	-56(%rbp), %rdx
	movq	%rdx, (%rax)
	movq	24(%rbp), %rax
	movq	-48(%rbp), %rdx
	movq	%rdx, (%rax)
	nop
	popq	%rbx
	popq	%r12
	popq	%r13
	popq	%rbp
	.cfi_def_cfa 7, 8
	ret
	.cfi_endproc
.LFE3:
	.size	product_block, .-product_block
	.globl	trace_product_inline
	.type	trace_product_inline, @function
trace_product_inline:
.LFB4:
	.cfi_startproc
	endbr64
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register 6
	pushq	%rbx
	subq	$136, %rsp
	.cfi_offset 3, -24
	movq	%rdi, -136(%rbp)
	movq	%rsi, -144(%rbp)
	movq	%fs:40, %rax
	movq	%rax, -24(%rbp)
	xorl	%eax, %eax
	movl	$0, -64(%rbp)
	movq	$0, -48(%rbp)
	movq	$0, -40(%rbp)
	movq	-144(%rbp), %rax
	movl	$1, %esi
	movq	%rax, %rdi
	call	validate
	movl	%eax, -64(%rbp)
	movl	-64(%rbp), %eax
	testl	%eax, %eax
	je	.L30
	movq	-136(%rbp), %rcx
	movq	-64(%rbp), %rax
	movq	-56(%rbp), %rdx
	movq	%rax, (%rcx)
	movq	%rdx, 8(%rcx)
	movq	-48(%rbp), %rax
	movq	-40(%rbp), %rdx
	movq	%rax, 16(%rcx)
	movq	%rdx, 24(%rcx)
	jmp	.L37
.L30:
	movq	-144(%rbp), %rax
	movq	24(%rax), %rax
	movq	%rax, -96(%rbp)
	movq	-96(%rbp), %rax
	imulq	%rax, %rax
	movq	%rax, -88(%rbp)
	movq	$0, -112(%rbp)
	movq	$0, -128(%rbp)
	movq	$0, -120(%rbp)
	jmp	.L32
.L35:
	movq	-88(%rbp), %rax
	subq	-112(%rbp), %rax
	movq	%rax, -104(%rbp)
	cmpq	$4096, -104(%rbp)
	jbe	.L33
	movq	$4096, -104(%rbp)
.L33:
	movq	-144(%rbp), %rax
	movq	56(%rax), %rcx
	movq	-144(%rbp), %rax
	movq	16(%rax), %rsi
	movq	-144(%rbp), %rax
	movq	8(%rax), %rax
	movq	-104(%rbp), %r9
	movq	-112(%rbp), %r8
	movq	-96(%rbp), %rdx
	leaq	-120(%rbp), %rdi
	pushq	%rdi
	leaq	-128(%rbp), %rdi
	pushq	%rdi
	movq	%rax, %rdi
	call	product_block
	addq	$16, %rsp
	movq	-104(%rbp), %rax
	addq	%rax, -112(%rbp)
	movq	-144(%rbp), %rax
	movq	40(%rax), %rax
	testq	%rax, %rax
	je	.L32
	movq	-144(%rbp), %rax
	movq	40(%rax), %rcx
	movq	-144(%rbp), %rax
	movq	48(%rax), %rdx
	movq	-112(%rbp), %rax
	movq	%rdx, %rsi
	movq	%rax, %rdi
	call	*%rcx
.L32:
	movq	-112(%rbp), %rax
	cmpq	-88(%rbp), %rax
	jb	.L35
	cmpq	$0, -88(%rbp)
	jne	.L36
	movq	-144(%rbp), %rax
	movq	40(%rax), %rax
	testq	%rax, %rax
	je	.L36
	movq	-144(%rbp), %rax
	movq	40(%rax), %rdx
	movq	-144(%rbp), %rax
	movq	48(%rax), %rax
	movq	%rax, %rsi
	movl	$0, %edi
	call	*%rdx
.L36:
	movq	-120(%rbp), %rax
	movq	%rax, %rax
	movl	$0, %edx
	movq	%rax, %rdx
	xorl	%eax, %eax
	movq	-128(%rbp), %rcx
	movq	%rcx, %rcx
	movl	$0, %ebx
	orq	%rcx, %rax
	orq	%rbx, %rdx
	movq	%rax, -80(%rbp)
	movq	%rdx, -72(%rbp)
	movq	-80(%rbp), %rax
	movq	-72(%rbp), %rdx
	movq	%rax, -48(%rbp)
	movq	%rdx, -40(%rbp)
	movq	-136(%rbp), %rcx
	movq	-64(%rbp), %rax
	movq	-56(%rbp), %rdx
	movq	%rax, (%rcx)
	movq	%rdx, 8(%rcx)
	movq	-48(%rbp), %rax
	movq	-40(%rbp), %rdx
	movq	%rax, 16(%rcx)
	movq	%rdx, 24(%rcx)
.L37:
	movq	-24(%rbp), %rax
	subq	%fs:40, %rax
	je	.L38
	call	__stack_chk_fail@PLT
.L38:
	movq	-136(%rbp), %rax
	movq	-8(%rbp), %rbx
	leave
	.cfi_def_cfa 7, 8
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
