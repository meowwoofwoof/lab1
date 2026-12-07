	.text
	.file	"reference.c"
	.globl	trace_ref                       # -- Begin function trace_ref
	.p2align	4, 0x90
	.type	trace_ref,@function
trace_ref:                              # @trace_ref
	.cfi_startproc
# %bb.0:
	pushq	%r15
	.cfi_def_cfa_offset 16
	pushq	%r14
	.cfi_def_cfa_offset 24
	pushq	%r13
	.cfi_def_cfa_offset 32
	pushq	%r12
	.cfi_def_cfa_offset 40
	pushq	%rbx
	.cfi_def_cfa_offset 48
	.cfi_offset %rbx, -48
	.cfi_offset %r12, -40
	.cfi_offset %r13, -32
	.cfi_offset %r14, -24
	.cfi_offset %r15, -16
	testq	%rdi, %rdi
	je	.LBB0_1
# %bb.2:
	cmpl	$17, (%rdi)
	jne	.LBB0_1
# %bb.3:
	movq	24(%rdi), %r14
	cmpq	32(%rdi), %r14
	jne	.LBB0_1
# %bb.4:
	movq	56(%rdi), %rcx
	cmpq	%r14, %rcx
	jae	.LBB0_5
.LBB0_1:
	xorl	%edx, %edx
	movl	$3, %ebx
.LBB0_22:
	movl	%ebx, %eax
	popq	%rbx
	.cfi_def_cfa_offset 40
	popq	%r12
	.cfi_def_cfa_offset 32
	popq	%r13
	.cfi_def_cfa_offset 24
	popq	%r14
	.cfi_def_cfa_offset 16
	popq	%r15
	.cfi_def_cfa_offset 8
	retq
.LBB0_5:
	.cfi_def_cfa_offset 48
	xorl	%ebx, %ebx
	testq	%r14, %r14
	je	.LBB0_6
# %bb.7:
	cmpq	$0, 8(%rdi)
	je	.LBB0_1
# %bb.8:
	movq	%r14, %rax
	mulq	%rcx
	jo	.LBB0_9
# %bb.10:
	imulq	%r14, %rcx
	shrq	$62, %rcx
	jne	.LBB0_9
# %bb.11:
	xorl	%r15d, %r15d
	xorl	%edx, %edx
	jmp	.LBB0_12
	.p2align	4, 0x90
.LBB0_17:                               #   in Loop: Header=BB0_12 Depth=1
	cmpq	%r15, %r14
	je	.LBB0_18
.LBB0_12:                               # =>This Inner Loop Header: Depth=1
	movq	%rdx, %rax
	movq	8(%rdi), %rcx
	movq	56(%rdi), %rdx
	incq	%rdx
	imulq	%r15, %rdx
	movslq	(%rcx,%rdx,4), %rdx
	addq	%rax, %rdx
	jo	.LBB0_13
# %bb.14:                               #   in Loop: Header=BB0_12 Depth=1
	incq	%r15
	movq	40(%rdi), %rax
	testq	%rax, %rax
	je	.LBB0_17
# %bb.15:                               #   in Loop: Header=BB0_12 Depth=1
	movl	%r15d, %ecx
	andl	$4095, %ecx                     # imm = 0xFFF
	jne	.LBB0_17
# %bb.16:                               #   in Loop: Header=BB0_12 Depth=1
	movq	48(%rdi), %rsi
	movq	%rdi, %r12
	movq	%r15, %rdi
	movq	%rdx, %r13
	callq	*%rax
	movq	%r12, %rdi
	movq	%r13, %rdx
	jmp	.LBB0_17
.LBB0_6:
	xorl	%edx, %edx
.LBB0_18:
	movq	40(%rdi), %rax
	testq	%rax, %rax
	je	.LBB0_22
# %bb.19:
	testq	%r14, %r14
	je	.LBB0_21
# %bb.20:
	movl	%r14d, %ecx
	andl	$4095, %ecx                     # imm = 0xFFF
	je	.LBB0_22
.LBB0_21:
	movq	48(%rdi), %rsi
	movq	%r14, %rdi
	movq	%rdx, %r14
	callq	*%rax
	movq	%r14, %rdx
	jmp	.LBB0_22
.LBB0_9:
	movl	$2, %ebx
	xorl	%edx, %edx
	jmp	.LBB0_22
.LBB0_13:
	xorl	%edx, %edx
	movl	$2, %ebx
	jmp	.LBB0_22
.Lfunc_end0:
	.size	trace_ref, .Lfunc_end0-trace_ref
	.cfi_endproc
                                        # -- End function
	.globl	trace_product_ref               # -- Begin function trace_product_ref
	.p2align	4, 0x90
	.type	trace_product_ref,@function
trace_product_ref:                      # @trace_product_ref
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
	subq	$56, %rsp
	.cfi_def_cfa_offset 112
	.cfi_offset %rbx, -56
	.cfi_offset %r12, -48
	.cfi_offset %r13, -40
	.cfi_offset %r14, -32
	.cfi_offset %r15, -24
	.cfi_offset %rbp, -16
	xorps	%xmm0, %xmm0
	movaps	%xmm0, 16(%rdi)
	movaps	%xmm0, (%rdi)
	movl	$3, %eax
	testq	%rsi, %rsi
	je	.LBB1_10
# %bb.1:
	movq	%rsi, %r12
	cmpl	$17, (%rsi)
	jne	.LBB1_10
# %bb.2:
	movq	24(%r12), %r8
	cmpq	32(%r12), %r8
	jne	.LBB1_10
# %bb.3:
	movq	56(%r12), %r10
	cmpq	%r8, %r10
	jae	.LBB1_4
.LBB1_10:
	movl	%eax, (%rdi)
.LBB1_23:
	movq	%rdi, %rax
	addq	$56, %rsp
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
	.cfi_def_cfa_offset 112
	testq	%r8, %r8
	je	.LBB1_5
# %bb.6:
	cmpq	$0, 8(%r12)
	je	.LBB1_10
# %bb.7:
	cmpq	$0, 16(%r12)
	je	.LBB1_10
# %bb.8:
	movq	%r8, %rax
	mulq	%r10
	movl	$2, %eax
	jo	.LBB1_10
# %bb.9:
	movq	%r10, %rcx
	imulq	%r8, %rcx
	shrq	$62, %rcx
	jne	.LBB1_10
# %bb.11:
	movq	%rdi, 8(%rsp)                   # 8-byte Spill
	leaq	(,%r10,4), %rax
	movq	%rax, 16(%rsp)                  # 8-byte Spill
	xorl	%r14d, %r14d
	xorl	%edi, %edi
	xorl	%r15d, %r15d
	xorl	%ebp, %ebp
	xorl	%ebx, %ebx
	movq	%r10, 40(%rsp)                  # 8-byte Spill
	movq	%r8, 32(%rsp)                   # 8-byte Spill
	jmp	.LBB1_12
	.p2align	4, 0x90
.LBB1_17:                               #   in Loop: Header=BB1_12 Depth=1
	movq	24(%rsp), %r15                  # 8-byte Reload
	incq	%r15
	addq	16(%rsp), %r14                  # 8-byte Folded Reload
	cmpq	%r8, %r15
	je	.LBB1_18
.LBB1_12:                               # =>This Loop Header: Depth=1
                                        #     Child Loop BB1_13 Depth 2
	movq	%r15, 24(%rsp)                  # 8-byte Spill
	xorl	%r13d, %r13d
	movq	%r14, 48(%rsp)                  # 8-byte Spill
	jmp	.LBB1_13
	.p2align	4, 0x90
.LBB1_16:                               #   in Loop: Header=BB1_13 Depth=2
	incq	%r13
	addq	%r10, %r15
	cmpq	%r13, %r8
	je	.LBB1_17
.LBB1_13:                               #   Parent Loop BB1_12 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	%rbx, %rcx
	movq	%rbp, %rdx
	movq	8(%r12), %rax
	addq	%r14, %rax
	movslq	(%rax,%r13,4), %rsi
	movq	16(%r12), %r11
	movq	40(%r12), %rax
	movslq	(%r11,%r15,4), %rbp
	imulq	%rsi, %rbp
	movq	%rbp, %rbx
	sarq	$63, %rbx
	addq	%rdx, %rbp
	adcq	%rcx, %rbx
	incq	%rdi
	testq	%rax, %rax
	je	.LBB1_16
# %bb.14:                               #   in Loop: Header=BB1_13 Depth=2
	movl	%edi, %ecx
	andl	$4095, %ecx                     # imm = 0xFFF
	jne	.LBB1_16
# %bb.15:                               #   in Loop: Header=BB1_13 Depth=2
	movq	48(%r12), %rsi
	movq	%rdi, %r14
	callq	*%rax
	movq	%r14, %rdi
	movq	48(%rsp), %r14                  # 8-byte Reload
	movq	40(%rsp), %r10                  # 8-byte Reload
	movq	32(%rsp), %r8                   # 8-byte Reload
	jmp	.LBB1_16
.LBB1_5:
	movq	%rdi, 8(%rsp)                   # 8-byte Spill
	xorl	%ebp, %ebp
	xorl	%ebx, %ebx
	xorl	%edi, %edi
.LBB1_18:
	movq	40(%r12), %rax
	testq	%rax, %rax
	je	.LBB1_22
# %bb.19:
	testq	%rdi, %rdi
	je	.LBB1_21
# %bb.20:
	movl	%edi, %ecx
	andl	$4095, %ecx                     # imm = 0xFFF
	je	.LBB1_22
.LBB1_21:
	movq	48(%r12), %rsi
	callq	*%rax
.LBB1_22:
	movq	8(%rsp), %rdi                   # 8-byte Reload
	movq	%rbp, 16(%rdi)
	movq	%rbx, 24(%rdi)
	jmp	.LBB1_23
.Lfunc_end1:
	.size	trace_product_ref, .Lfunc_end1-trace_product_ref
	.cfi_endproc
                                        # -- End function
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
