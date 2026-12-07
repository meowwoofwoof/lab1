	.text
	.file	"reference.c"
	.globl	trace_ref                       # -- Begin function trace_ref
	.p2align	4, 0x90
	.type	trace_ref,@function
trace_ref:                              # @trace_ref
	.cfi_startproc
# %bb.0:
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	subq	$64, %rsp
	movq	%rdi, -24(%rbp)
	leaq	-16(%rbp), %rdi
	xorl	%esi, %esi
	movl	$16, %edx
	callq	memset@PLT
	movq	-24(%rbp), %rdi
	xorl	%esi, %esi
	callq	validate
	movl	%eax, -16(%rbp)
	cmpl	$0, -16(%rbp)
	je	.LBB0_2
# %bb.1:
	jmp	.LBB0_16
.LBB0_2:
	movq	-24(%rbp), %rax
	movq	24(%rax), %rax
	movq	%rax, -32(%rbp)
	movq	$0, -40(%rbp)
	movq	$0, -48(%rbp)
	movq	$0, -56(%rbp)
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	movq	-56(%rbp), %rax
	cmpq	-32(%rbp), %rax
	jae	.LBB0_11
# %bb.4:                                #   in Loop: Header=BB0_3 Depth=1
	movq	-24(%rbp), %rax
	movq	8(%rax), %rax
	movq	-56(%rbp), %rcx
	movq	-24(%rbp), %rdx
	imulq	56(%rdx), %rcx
	addq	-56(%rbp), %rcx
	movslq	(%rax,%rcx,4), %rax
	movq	%rax, -64(%rbp)
	movq	-48(%rbp), %rcx
	addq	-64(%rbp), %rcx
	seto	%al
	movq	%rcx, -48(%rbp)
	testb	$1, %al
	jne	.LBB0_5
	jmp	.LBB0_6
.LBB0_5:
	movl	$2, -16(%rbp)
	jmp	.LBB0_16
.LBB0_6:                                #   in Loop: Header=BB0_3 Depth=1
	movq	-40(%rbp), %rax
	addq	$1, %rax
	movq	%rax, -40(%rbp)
	movq	-24(%rbp), %rax
	cmpq	$0, 40(%rax)
	je	.LBB0_9
# %bb.7:                                #   in Loop: Header=BB0_3 Depth=1
	movq	-40(%rbp), %rax
	andq	$4095, %rax                     # imm = 0xFFF
	cmpq	$0, %rax
	jne	.LBB0_9
# %bb.8:                                #   in Loop: Header=BB0_3 Depth=1
	movq	-24(%rbp), %rax
	movq	40(%rax), %rax
	movq	-40(%rbp), %rdi
	movq	-24(%rbp), %rcx
	movq	48(%rcx), %rsi
	callq	*%rax
.LBB0_9:                                #   in Loop: Header=BB0_3 Depth=1
	jmp	.LBB0_10
.LBB0_10:                               #   in Loop: Header=BB0_3 Depth=1
	movq	-56(%rbp), %rax
	addq	$1, %rax
	movq	%rax, -56(%rbp)
	jmp	.LBB0_3
.LBB0_11:
	movq	-24(%rbp), %rax
	cmpq	$0, 40(%rax)
	je	.LBB0_15
# %bb.12:
	cmpq	$0, -40(%rbp)
	je	.LBB0_14
# %bb.13:
	movq	-40(%rbp), %rax
	andq	$4095, %rax                     # imm = 0xFFF
	cmpq	$0, %rax
	je	.LBB0_15
.LBB0_14:
	movq	-24(%rbp), %rax
	movq	40(%rax), %rax
	movq	-40(%rbp), %rdi
	movq	-24(%rbp), %rcx
	movq	48(%rcx), %rsi
	callq	*%rax
.LBB0_15:
	movq	-48(%rbp), %rax
	movq	%rax, -8(%rbp)
.LBB0_16:
	movl	-16(%rbp), %eax
	movq	-8(%rbp), %rdx
	addq	$64, %rsp
	popq	%rbp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end0:
	.size	trace_ref, .Lfunc_end0-trace_ref
	.cfi_endproc
                                        # -- End function
	.p2align	4, 0x90                         # -- Begin function validate
	.type	validate,@function
validate:                               # @validate
	.cfi_startproc
# %bb.0:
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	movb	%sil, %al
	movq	%rdi, -16(%rbp)
	andb	$1, %al
	movb	%al, -17(%rbp)
	cmpq	$0, -16(%rbp)
	jne	.LBB1_2
# %bb.1:
	movl	$3, -4(%rbp)
	jmp	.LBB1_20
.LBB1_2:
	movq	-16(%rbp), %rax
	cmpl	$17, (%rax)
	je	.LBB1_4
# %bb.3:
	movl	$3, -4(%rbp)
	jmp	.LBB1_20
.LBB1_4:
	movq	-16(%rbp), %rax
	movq	24(%rax), %rax
	movq	-16(%rbp), %rcx
	cmpq	32(%rcx), %rax
	je	.LBB1_6
# %bb.5:
	movl	$3, -4(%rbp)
	jmp	.LBB1_20
.LBB1_6:
	movq	-16(%rbp), %rax
	movq	56(%rax), %rax
	movq	-16(%rbp), %rcx
	cmpq	24(%rcx), %rax
	jae	.LBB1_8
# %bb.7:
	movl	$3, -4(%rbp)
	jmp	.LBB1_20
.LBB1_8:
	movq	-16(%rbp), %rax
	movq	24(%rax), %rax
	movq	%rax, -32(%rbp)
	cmpq	$0, -32(%rbp)
	jne	.LBB1_10
# %bb.9:
	movl	$0, -4(%rbp)
	jmp	.LBB1_20
.LBB1_10:
	movq	-16(%rbp), %rax
	cmpq	$0, 8(%rax)
	jne	.LBB1_12
# %bb.11:
	movl	$3, -4(%rbp)
	jmp	.LBB1_20
.LBB1_12:
	testb	$1, -17(%rbp)
	je	.LBB1_15
# %bb.13:
	movq	-16(%rbp), %rax
	cmpq	$0, 16(%rax)
	jne	.LBB1_15
# %bb.14:
	movl	$3, -4(%rbp)
	jmp	.LBB1_20
.LBB1_15:
	movq	-16(%rbp), %rax
	movq	56(%rax), %rax
	movq	%rax, -40(%rbp)                 # 8-byte Spill
	movq	$-1, %rax
	xorl	%ecx, %ecx
	movl	%ecx, %edx
	divq	-32(%rbp)
	movq	%rax, %rcx
	movq	-40(%rbp), %rax                 # 8-byte Reload
	cmpq	%rcx, %rax
	jbe	.LBB1_17
# %bb.16:
	movl	$2, -4(%rbp)
	jmp	.LBB1_20
.LBB1_17:
	movq	-32(%rbp), %rax
	movq	-16(%rbp), %rcx
	imulq	56(%rcx), %rax
	movabsq	$4611686018427387903, %rcx      # imm = 0x3FFFFFFFFFFFFFFF
	cmpq	%rcx, %rax
	jbe	.LBB1_19
# %bb.18:
	movl	$2, -4(%rbp)
	jmp	.LBB1_20
.LBB1_19:
	movl	$0, -4(%rbp)
.LBB1_20:
	movl	-4(%rbp), %eax
	popq	%rbp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end1:
	.size	validate, .Lfunc_end1-validate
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
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	subq	$96, %rsp
	movq	%rdi, -80(%rbp)                 # 8-byte Spill
	movq	%rdi, %rax
	movq	%rax, -88(%rbp)                 # 8-byte Spill
	movq	%rsi, -8(%rbp)
	xorl	%esi, %esi
	movl	$32, %edx
	callq	memset@PLT
	movq	-8(%rbp), %rdi
	movl	$1, %esi
	callq	validate
	movq	-80(%rbp), %rdi                 # 8-byte Reload
	movl	%eax, (%rdi)
	cmpl	$0, (%rdi)
	je	.LBB2_2
# %bb.1:
	jmp	.LBB2_18
.LBB2_2:
	movq	-8(%rbp), %rax
	movq	24(%rax), %rax
	movq	%rax, -16(%rbp)
	movq	-8(%rbp), %rax
	movq	56(%rax), %rax
	movq	%rax, -24(%rbp)
	movq	$0, -32(%rbp)
	movq	$0, -40(%rbp)
	movq	$0, -48(%rbp)
	movq	$0, -56(%rbp)
.LBB2_3:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB2_5 Depth 2
	movq	-56(%rbp), %rax
	cmpq	-16(%rbp), %rax
	jae	.LBB2_13
# %bb.4:                                #   in Loop: Header=BB2_3 Depth=1
	movq	$0, -64(%rbp)
.LBB2_5:                                #   Parent Loop BB2_3 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
	movq	-64(%rbp), %rax
	cmpq	-16(%rbp), %rax
	jae	.LBB2_11
# %bb.6:                                #   in Loop: Header=BB2_5 Depth=2
	movq	-8(%rbp), %rcx
	movq	-56(%rbp), %rsi
	movq	-24(%rbp), %rdi
	movq	%rsi, %r8
	imulq	%rdi, %r8
	movq	-64(%rbp), %rdx
	addq	%rdx, %r8
	movq	8(%rcx), %rax
	movq	16(%rcx), %rcx
	movslq	(%rax,%r8,4), %rax
	imulq	%rdi, %rdx
	addq	%rsi, %rdx
	movslq	(%rcx,%rdx,4), %rcx
	imulq	%rcx, %rax
	movq	%rax, -72(%rbp)
	movq	-72(%rbp), %rsi
	movq	%rsi, %rdx
	sarq	$63, %rdx
	movq	-48(%rbp), %rcx
	movq	-40(%rbp), %rax
	addq	%rsi, %rcx
	adcq	%rdx, %rax
	movq	%rcx, -48(%rbp)
	movq	%rax, -40(%rbp)
	movq	-32(%rbp), %rax
	addq	$1, %rax
	movq	%rax, -32(%rbp)
	movq	-8(%rbp), %rax
	cmpq	$0, 40(%rax)
	je	.LBB2_9
# %bb.7:                                #   in Loop: Header=BB2_5 Depth=2
	movq	-32(%rbp), %rax
	andq	$4095, %rax                     # imm = 0xFFF
	cmpq	$0, %rax
	jne	.LBB2_9
# %bb.8:                                #   in Loop: Header=BB2_5 Depth=2
	movq	-8(%rbp), %rax
	movq	40(%rax), %rax
	movq	-32(%rbp), %rdi
	movq	-8(%rbp), %rcx
	movq	48(%rcx), %rsi
	callq	*%rax
.LBB2_9:                                #   in Loop: Header=BB2_5 Depth=2
	jmp	.LBB2_10
.LBB2_10:                               #   in Loop: Header=BB2_5 Depth=2
	movq	-64(%rbp), %rax
	addq	$1, %rax
	movq	%rax, -64(%rbp)
	jmp	.LBB2_5
.LBB2_11:                               #   in Loop: Header=BB2_3 Depth=1
	jmp	.LBB2_12
.LBB2_12:                               #   in Loop: Header=BB2_3 Depth=1
	movq	-56(%rbp), %rax
	addq	$1, %rax
	movq	%rax, -56(%rbp)
	jmp	.LBB2_3
.LBB2_13:
	movq	-8(%rbp), %rax
	cmpq	$0, 40(%rax)
	je	.LBB2_17
# %bb.14:
	cmpq	$0, -32(%rbp)
	je	.LBB2_16
# %bb.15:
	movq	-32(%rbp), %rax
	andq	$4095, %rax                     # imm = 0xFFF
	cmpq	$0, %rax
	je	.LBB2_17
.LBB2_16:
	movq	-8(%rbp), %rax
	movq	40(%rax), %rax
	movq	-32(%rbp), %rdi
	movq	-8(%rbp), %rcx
	movq	48(%rcx), %rsi
	callq	*%rax
.LBB2_17:
	movq	-80(%rbp), %rax                 # 8-byte Reload
	movq	-48(%rbp), %rcx
	movq	-40(%rbp), %rdx
	movq	%rdx, 24(%rax)
	movq	%rcx, 16(%rax)
.LBB2_18:
	movq	-88(%rbp), %rax                 # 8-byte Reload
	addq	$96, %rsp
	popq	%rbp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end2:
	.size	trace_product_ref, .Lfunc_end2-trace_product_ref
	.cfi_endproc
                                        # -- End function
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym validate
