	.text
	.file	"inline.c"
	.globl	trace_inline                    # -- Begin function trace_inline
	.p2align	4, 0x90
	.type	trace_inline,@function
trace_inline:                           # @trace_inline
	.cfi_startproc
# %bb.0:
	pushq	%rbp
	.cfi_def_cfa_offset 16
	pushq	%r15
	.cfi_def_cfa_offset 24
	pushq	%r14
	.cfi_def_cfa_offset 32
	pushq	%r13
	.cfi_def_cfa_offset 40
	pushq	%r12
	.cfi_def_cfa_offset 48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	pushq	%rax
	.cfi_def_cfa_offset 64
	.cfi_offset %rbx, -56
	.cfi_offset %r12, -48
	.cfi_offset %r13, -40
	.cfi_offset %r14, -32
	.cfi_offset %r15, -24
	.cfi_offset %rbp, -16
	movl	$3, %ebx
	testq	%rdi, %rdi
	je	.LBB0_15
# %bb.1:
	cmpl	$17, (%rdi)
	jne	.LBB0_15
# %bb.2:
	movq	24(%rdi), %r14
	cmpq	32(%rdi), %r14
	jne	.LBB0_15
# %bb.3:
	movq	56(%rdi), %rcx
	xorl	%edx, %edx
	cmpq	%r14, %rcx
	jb	.LBB0_16
# %bb.4:
	testq	%r14, %r14
	je	.LBB0_22
# %bb.5:
	cmpq	$0, 8(%rdi)
	je	.LBB0_15
# %bb.6:
	movq	%r14, %rax
	mulq	%rcx
	movl	$2, %ebx
	jo	.LBB0_15
# %bb.7:
	imulq	%r14, %rcx
	shrq	$62, %rcx
	jne	.LBB0_15
# %bb.8:
	movl	$4096, %r12d                    # imm = 0x1000
	xorl	%r15d, %r15d
	xorl	%edx, %edx
	jmp	.LBB0_12
	.p2align	4, 0x90
.LBB0_11:                               #   in Loop: Header=BB0_12 Depth=1
	cmpq	%r14, %r15
	jae	.LBB0_21
.LBB0_12:                               # =>This Inner Loop Header: Depth=1
	movq	%r14, %rcx
	subq	%r15, %rcx
	cmpq	$4096, %rcx                     # imm = 0x1000
	cmovaeq	%r12, %rcx
	movq	8(%rdi), %rsi
	movq	56(%rdi), %r8
	movq	%r15, %r9
	movq	%rcx, %r10
	#APP
	xorb	%r11b, %r11b
	testq	%r10, %r10
	je	.Ltmp0
.Ltmp1:
	movq	%r9, %rax
	imulq	%r8, %rax
	addq	%r9, %rax
	movslq	(%rsi,%rax,4), %rax
	addq	%rax, %rdx
	jo	.Ltmp2
	incq	%r9
	decq	%r10
	jne	.Ltmp1
	jmp	.Ltmp0
.Ltmp2:
	movb	$1, %r11b
.Ltmp0:

	#NO_APP
	testb	%r11b, %r11b
	jne	.LBB0_15
# %bb.13:                               #   in Loop: Header=BB0_12 Depth=1
	addq	%rcx, %r15
	movq	40(%rdi), %rax
	testq	%rax, %rax
	je	.LBB0_11
# %bb.14:                               #   in Loop: Header=BB0_12 Depth=1
	movq	48(%rdi), %rsi
	movq	%rdi, %r13
	movq	%r15, %rdi
	movq	%rdx, %rbp
	callq	*%rax
	movq	%r13, %rdi
	movq	%rbp, %rdx
	jmp	.LBB0_11
.LBB0_15:
	xorl	%edx, %edx
.LBB0_16:
	movl	%ebx, %eax
	addq	$8, %rsp
	.cfi_def_cfa_offset 56
	popq	%rbx
	.cfi_def_cfa_offset 48
	popq	%r12
	.cfi_def_cfa_offset 40
	popq	%r13
	.cfi_def_cfa_offset 32
	popq	%r14
	.cfi_def_cfa_offset 24
	popq	%r15
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	retq
.LBB0_21:
	.cfi_def_cfa_offset 64
	xorl	%ebx, %ebx
	testq	%r14, %r14
	jne	.LBB0_16
.LBB0_22:
	movq	40(%rdi), %rax
	testq	%rax, %rax
	je	.LBB0_24
# %bb.23:
	movq	48(%rdi), %rsi
	xorl	%ebx, %ebx
	xorl	%edi, %edi
	movq	%rdx, %r14
	callq	*%rax
	movq	%r14, %rdx
	jmp	.LBB0_16
.LBB0_24:
	xorl	%ebx, %ebx
	jmp	.LBB0_16
.Lfunc_end0:
	.size	trace_inline, .Lfunc_end0-trace_inline
	.cfi_endproc
                                        # -- End function
	.globl	trace_product_inline            # -- Begin function trace_product_inline
	.p2align	4, 0x90
	.type	trace_product_inline,@function
trace_product_inline:                   # @trace_product_inline
	.cfi_startproc
# %bb.0:
	pushq	%rbp
	.cfi_def_cfa_offset 16
	pushq	%r15
	.cfi_def_cfa_offset 24
	pushq	%r14
	.cfi_def_cfa_offset 32
	pushq	%r13
	.cfi_def_cfa_offset 40
	pushq	%r12
	.cfi_def_cfa_offset 48
	pushq	%rbx
	.cfi_def_cfa_offset 56
	subq	$24, %rsp
	.cfi_def_cfa_offset 80
	.cfi_offset %rbx, -56
	.cfi_offset %r12, -48
	.cfi_offset %r13, -40
	.cfi_offset %r14, -32
	.cfi_offset %r15, -24
	.cfi_offset %rbp, -16
	movq	%rdi, %rax
	xorps	%xmm0, %xmm0
	movaps	%xmm0, 16(%rdi)
	movaps	%xmm0, (%rdi)
	movl	$3, %ecx
	testq	%rsi, %rsi
	je	.LBB1_10
# %bb.1:
	movq	%rsi, %rbx
	cmpl	$17, (%rsi)
	jne	.LBB1_10
# %bb.2:
	movq	24(%rbx), %r14
	cmpq	32(%rbx), %r14
	jne	.LBB1_10
# %bb.3:
	movq	56(%rbx), %rsi
	cmpq	%r14, %rsi
	jae	.LBB1_4
.LBB1_10:
	movl	%ecx, (%rax)
.LBB1_24:
	addq	$24, %rsp
	.cfi_def_cfa_offset 56
	popq	%rbx
	.cfi_def_cfa_offset 48
	popq	%r12
	.cfi_def_cfa_offset 40
	popq	%r13
	.cfi_def_cfa_offset 32
	popq	%r14
	.cfi_def_cfa_offset 24
	popq	%r15
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_def_cfa_offset 8
	retq
.LBB1_4:
	.cfi_def_cfa_offset 80
	testq	%r14, %r14
	je	.LBB1_11
# %bb.5:
	cmpq	$0, 8(%rbx)
	je	.LBB1_10
# %bb.6:
	cmpq	$0, 16(%rbx)
	je	.LBB1_10
# %bb.7:
	movq	%rax, %rdi
	movq	%r14, %rax
	mulq	%rsi
	movl	$2, %ecx
	jo	.LBB1_8
# %bb.9:
	imulq	%r14, %rsi
	shrq	$62, %rsi
	movq	%rdi, %rax
	jne	.LBB1_10
.LBB1_11:
	movq	%r14, %rbp
	imulq	%r14, %rbp
	testq	%rbp, %rbp
	je	.LBB1_12
# %bb.13:
	movq	%rax, 8(%rsp)                   # 8-byte Spill
	xorl	%r15d, %r15d
	xorl	%r13d, %r13d
	xorl	%eax, %eax
	movq	%rax, (%rsp)                    # 8-byte Spill
	movq	%rbp, 16(%rsp)                  # 8-byte Spill
	jmp	.LBB1_14
	.p2align	4, 0x90
.LBB1_19:                               #   in Loop: Header=BB1_14 Depth=1
	movq	16(%rsp), %rbp                  # 8-byte Reload
	cmpq	%rbp, %r15
	jae	.LBB1_20
.LBB1_14:                               # =>This Inner Loop Header: Depth=1
	subq	%r15, %rbp
	cmpq	$4096, %rbp                     # imm = 0x1000
	movl	$4096, %eax                     # imm = 0x1000
	cmovaeq	%rax, %rbp
	movq	8(%rbx), %r9
	movq	16(%rbx), %r10
	movq	56(%rbx), %r11
	movq	%r15, %rax
	orq	%r14, %rax
	shrq	$32, %rax
	je	.LBB1_15
# %bb.16:                               #   in Loop: Header=BB1_14 Depth=1
	movq	%r15, %rax
	xorl	%edx, %edx
	divq	%r14
	movq	%rdx, %rcx
	movq	%rax, %rsi
	jmp	.LBB1_17
	.p2align	4, 0x90
.LBB1_15:                               #   in Loop: Header=BB1_14 Depth=1
	movl	%r15d, %eax
	xorl	%edx, %edx
	divl	%r14d
	movl	%edx, %ecx
	movl	%eax, %esi
.LBB1_17:                               #   in Loop: Header=BB1_14 Depth=1
	movq	%rbp, %rdi
	movq	(%rsp), %r12                    # 8-byte Reload
	#APP
	testq	%rdi, %rdi
	je	.Ltmp3
.Ltmp4:
	movq	%rsi, %rax
	imulq	%r11, %rax
	addq	%rcx, %rax
	movslq	(%r9,%rax,4), %r8
	movq	%rcx, %rax
	imulq	%r11, %rax
	addq	%rsi, %rax
	movslq	(%r10,%rax,4), %rax
	imulq	%r8, %rax
	cqto
	addq	%rax, %r12
	adcq	%rdx, %r13
	incq	%rcx
	cmpq	%r14, %rcx
	jb	.Ltmp5
	xorq	%rcx, %rcx
	incq	%rsi
.Ltmp5:
	decq	%rdi
	jne	.Ltmp4
.Ltmp3:

	#NO_APP
	movq	%r12, (%rsp)                    # 8-byte Spill
	addq	%rbp, %r15
	movq	40(%rbx), %rax
	testq	%rax, %rax
	je	.LBB1_19
# %bb.18:                               #   in Loop: Header=BB1_14 Depth=1
	movq	48(%rbx), %rsi
	movq	%r15, %rdi
	callq	*%rax
	jmp	.LBB1_19
.LBB1_20:
	testq	%rbp, %rbp
	movq	8(%rsp), %rax                   # 8-byte Reload
	movq	(%rsp), %r15                    # 8-byte Reload
	jne	.LBB1_23
	jmp	.LBB1_21
.LBB1_12:
	xorl	%r13d, %r13d
	xorl	%r15d, %r15d
.LBB1_21:
	movq	40(%rbx), %rcx
	testq	%rcx, %rcx
	je	.LBB1_23
# %bb.22:
	movq	48(%rbx), %rsi
	xorl	%edi, %edi
	movq	%rax, %rbx
	callq	*%rcx
	movq	%rbx, %rax
.LBB1_23:
	movq	%r13, 24(%rax)
	movq	%r15, 16(%rax)
	jmp	.LBB1_24
.LBB1_8:
	movq	%rdi, %rax
	movl	%ecx, (%rdi)
	jmp	.LBB1_24
.Lfunc_end1:
	.size	trace_product_inline, .Lfunc_end1-trace_product_inline
	.cfi_endproc
                                        # -- End function
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
