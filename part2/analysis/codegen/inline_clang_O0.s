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
	jmp	.LBB0_15
.LBB0_2:
	movq	-24(%rbp), %rax
	movq	24(%rax), %rax
	movq	%rax, -32(%rbp)
	movq	$0, -40(%rbp)
	movq	$0, -48(%rbp)
.LBB0_3:                                # =>This Inner Loop Header: Depth=1
	movq	-40(%rbp), %rax
	cmpq	-32(%rbp), %rax
	jae	.LBB0_11
# %bb.4:                                #   in Loop: Header=BB0_3 Depth=1
	movq	-32(%rbp), %rax
	subq	-40(%rbp), %rax
	movq	%rax, -56(%rbp)
	cmpq	$4096, -56(%rbp)                # imm = 0x1000
	jbe	.LBB0_6
# %bb.5:                                #   in Loop: Header=BB0_3 Depth=1
	movq	$4096, -56(%rbp)                # imm = 0x1000
.LBB0_6:                                #   in Loop: Header=BB0_3 Depth=1
	movq	-24(%rbp), %rax
	movq	8(%rax), %rdi
	movq	-24(%rbp), %rax
	movq	56(%rax), %rsi
	movq	-40(%rbp), %rdx
	movq	-56(%rbp), %rcx
	leaq	-48(%rbp), %r8
	callq	trace_block
	testb	$1, %al
	jne	.LBB0_8
# %bb.7:
	movl	$2, -16(%rbp)
	jmp	.LBB0_15
.LBB0_8:                                #   in Loop: Header=BB0_3 Depth=1
	movq	-56(%rbp), %rax
	addq	-40(%rbp), %rax
	movq	%rax, -40(%rbp)
	movq	-24(%rbp), %rax
	cmpq	$0, 40(%rax)
	je	.LBB0_10
# %bb.9:                                #   in Loop: Header=BB0_3 Depth=1
	movq	-24(%rbp), %rax
	movq	40(%rax), %rax
	movq	-40(%rbp), %rdi
	movq	-24(%rbp), %rcx
	movq	48(%rcx), %rsi
	callq	*%rax
.LBB0_10:                               #   in Loop: Header=BB0_3 Depth=1
	jmp	.LBB0_3
.LBB0_11:
	cmpq	$0, -32(%rbp)
	jne	.LBB0_14
# %bb.12:
	movq	-24(%rbp), %rax
	cmpq	$0, 40(%rax)
	je	.LBB0_14
# %bb.13:
	movq	-24(%rbp), %rax
	movq	40(%rax), %rax
	movq	-24(%rbp), %rcx
	movq	48(%rcx), %rsi
	xorl	%ecx, %ecx
	movl	%ecx, %edi
	callq	*%rax
.LBB0_14:
	movq	-48(%rbp), %rax
	movq	%rax, -8(%rbp)
.LBB0_15:
	movl	-16(%rbp), %eax
	movq	-8(%rbp), %rdx
	addq	$64, %rsp
	popq	%rbp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end0:
	.size	trace_inline, .Lfunc_end0-trace_inline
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
	.p2align	4, 0x90                         # -- Begin function trace_block
	.type	trace_block,@function
trace_block:                            # @trace_block
	.cfi_startproc
# %bb.0:
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	movq	%rdi, -16(%rbp)
	movq	%rsi, -24(%rbp)
	movq	%rdx, -32(%rbp)
	movq	%rcx, -40(%rbp)
	movq	%r8, -48(%rbp)
	movq	-48(%rbp), %rax
	movq	(%rax), %rax
	movq	%rax, -56(%rbp)
	movq	-32(%rbp), %rax
	movq	%rax, -64(%rbp)
	movq	-56(%rbp), %rsi
	movq	-64(%rbp), %rdx
	movq	-40(%rbp), %rcx
	movq	-16(%rbp), %r8
	movq	-24(%rbp), %r9
	#APP
	xorb	%dil, %dil
	testq	%rcx, %rcx
	je	.Ltmp0
.Ltmp1:
	movq	%rdx, %rax
	imulq	%r9, %rax
	addq	%rdx, %rax
	movslq	(%r8,%rax,4), %rax
	addq	%rax, %rsi
	jo	.Ltmp2
	incq	%rdx
	decq	%rcx
	jne	.Ltmp1
	jmp	.Ltmp0
.Ltmp2:
	movb	$1, %dil
.Ltmp0:

	#NO_APP
	movb	%dil, -66(%rbp)                 # 1-byte Spill
	movb	-66(%rbp), %al                  # 1-byte Reload
	movq	%rsi, -56(%rbp)
	movq	%rdx, -64(%rbp)
	movq	%rcx, -40(%rbp)
	movb	%al, -65(%rbp)
	cmpb	$0, -65(%rbp)
	je	.LBB2_2
# %bb.1:
	movb	$0, -1(%rbp)
	jmp	.LBB2_3
.LBB2_2:
	movq	-56(%rbp), %rcx
	movq	-48(%rbp), %rax
	movq	%rcx, (%rax)
	movb	$1, -1(%rbp)
.LBB2_3:
	movb	-1(%rbp), %al
	andb	$1, %al
	movzbl	%al, %eax
	popq	%rbp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end2:
	.size	trace_block, .Lfunc_end2-trace_block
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
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	subq	$112, %rsp
	movq	%rdi, -88(%rbp)                 # 8-byte Spill
	movq	%rdi, %rax
	movq	%rax, -96(%rbp)                 # 8-byte Spill
	movq	%rsi, -8(%rbp)
	xorl	%esi, %esi
	movl	$32, %edx
	callq	memset@PLT
	movq	-8(%rbp), %rdi
	movl	$1, %esi
	callq	validate
	movq	-88(%rbp), %rdi                 # 8-byte Reload
	movl	%eax, (%rdi)
	cmpl	$0, (%rdi)
	je	.LBB3_2
# %bb.1:
	jmp	.LBB3_13
.LBB3_2:
	movq	-8(%rbp), %rax
	movq	24(%rax), %rax
	movq	%rax, -16(%rbp)
	movq	-16(%rbp), %rax
	imulq	-16(%rbp), %rax
	movq	%rax, -24(%rbp)
	movq	$0, -32(%rbp)
	movq	$0, -40(%rbp)
	movq	$0, -48(%rbp)
.LBB3_3:                                # =>This Inner Loop Header: Depth=1
	movq	-32(%rbp), %rax
	cmpq	-24(%rbp), %rax
	jae	.LBB3_9
# %bb.4:                                #   in Loop: Header=BB3_3 Depth=1
	movq	-24(%rbp), %rax
	subq	-32(%rbp), %rax
	movq	%rax, -56(%rbp)
	cmpq	$4096, -56(%rbp)                # imm = 0x1000
	jbe	.LBB3_6
# %bb.5:                                #   in Loop: Header=BB3_3 Depth=1
	movq	$4096, -56(%rbp)                # imm = 0x1000
.LBB3_6:                                #   in Loop: Header=BB3_3 Depth=1
	movq	-8(%rbp), %rax
	movq	8(%rax), %rdi
	movq	-8(%rbp), %rax
	movq	16(%rax), %rsi
	movq	-16(%rbp), %rdx
	movq	-8(%rbp), %rax
	movq	56(%rax), %rcx
	movq	-32(%rbp), %r8
	movq	-56(%rbp), %r9
	leaq	-40(%rbp), %r10
	leaq	-48(%rbp), %rax
	movq	%r10, (%rsp)
	movq	%rax, 8(%rsp)
	callq	product_block
	movq	-56(%rbp), %rax
	addq	-32(%rbp), %rax
	movq	%rax, -32(%rbp)
	movq	-8(%rbp), %rax
	cmpq	$0, 40(%rax)
	je	.LBB3_8
# %bb.7:                                #   in Loop: Header=BB3_3 Depth=1
	movq	-8(%rbp), %rax
	movq	40(%rax), %rax
	movq	-32(%rbp), %rdi
	movq	-8(%rbp), %rcx
	movq	48(%rcx), %rsi
	callq	*%rax
.LBB3_8:                                #   in Loop: Header=BB3_3 Depth=1
	jmp	.LBB3_3
.LBB3_9:
	cmpq	$0, -24(%rbp)
	jne	.LBB3_12
# %bb.10:
	movq	-8(%rbp), %rax
	cmpq	$0, 40(%rax)
	je	.LBB3_12
# %bb.11:
	movq	-8(%rbp), %rax
	movq	40(%rax), %rax
	movq	-8(%rbp), %rcx
	movq	48(%rcx), %rsi
	xorl	%ecx, %ecx
	movl	%ecx, %edi
	callq	*%rax
.LBB3_12:
	movq	-88(%rbp), %rax                 # 8-byte Reload
	movq	-48(%rbp), %rdx
	movq	-40(%rbp), %rcx
	movq	%rdx, -72(%rbp)
	movq	%rcx, -80(%rbp)
	movq	-80(%rbp), %rcx
	movq	-72(%rbp), %rdx
	movq	%rdx, 24(%rax)
	movq	%rcx, 16(%rax)
.LBB3_13:
	movq	-96(%rbp), %rax                 # 8-byte Reload
	addq	$112, %rsp
	popq	%rbp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end3:
	.size	trace_product_inline, .Lfunc_end3-trace_product_inline
	.cfi_endproc
                                        # -- End function
	.p2align	4, 0x90                         # -- Begin function product_block
	.type	product_block,@function
product_block:                          # @product_block
	.cfi_startproc
# %bb.0:
	pushq	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset %rbp, -16
	movq	%rsp, %rbp
	.cfi_def_cfa_register %rbp
	pushq	%r15
	pushq	%r14
	pushq	%rbx
	.cfi_offset %rbx, -40
	.cfi_offset %r14, -32
	.cfi_offset %r15, -24
	movq	24(%rbp), %rax
	movq	16(%rbp), %rax
	movq	%rdi, -32(%rbp)
	movq	%rsi, -40(%rbp)
	movq	%rdx, -48(%rbp)
	movq	%rcx, -56(%rbp)
	movq	%r8, -64(%rbp)
	movq	%r9, -72(%rbp)
	movq	16(%rbp), %rax
	movq	(%rax), %rax
	movq	%rax, -80(%rbp)
	movq	24(%rbp), %rax
	movq	(%rax), %rax
	movq	%rax, -88(%rbp)
	movq	-64(%rbp), %rax
	xorl	%ecx, %ecx
	movl	%ecx, %edx
	divq	-48(%rbp)
	movq	%rax, -96(%rbp)
	movq	-64(%rbp), %rax
	xorl	%ecx, %ecx
	movl	%ecx, %edx
	divq	-48(%rbp)
	movq	%rdx, -104(%rbp)
	movq	-80(%rbp), %rdi
	movq	-88(%rbp), %rsi
	movq	-96(%rbp), %r9
	movq	-104(%rbp), %rcx
	movq	-72(%rbp), %r10
	movq	-32(%rbp), %r11
	movq	-40(%rbp), %rbx
	movq	-48(%rbp), %r14
	movq	-56(%rbp), %r15
	#APP
	testq	%r10, %r10
	je	.Ltmp3
.Ltmp4:
	movq	%r9, %rax
	imulq	%r15, %rax
	addq	%rcx, %rax
	movslq	(%r11,%rax,4), %r8
	movq	%rcx, %rax
	imulq	%r15, %rax
	addq	%r9, %rax
	movslq	(%rbx,%rax,4), %rax
	imulq	%r8, %rax
	cqto
	addq	%rax, %rdi
	adcq	%rdx, %rsi
	incq	%rcx
	cmpq	%r14, %rcx
	jb	.Ltmp5
	xorq	%rcx, %rcx
	incq	%r9
.Ltmp5:
	decq	%r10
	jne	.Ltmp4
.Ltmp3:

	#NO_APP
	movq	%r10, -112(%rbp)                # 8-byte Spill
	movq	%r9, -120(%rbp)                 # 8-byte Spill
	movq	-120(%rbp), %rdx                # 8-byte Reload
	movq	-112(%rbp), %rax                # 8-byte Reload
	movq	%rdi, -80(%rbp)
	movq	%rsi, -88(%rbp)
	movq	%rdx, -96(%rbp)
	movq	%rcx, -104(%rbp)
	movq	%rax, -72(%rbp)
	movq	-80(%rbp), %rcx
	movq	16(%rbp), %rax
	movq	%rcx, (%rax)
	movq	-88(%rbp), %rcx
	movq	24(%rbp), %rax
	movq	%rcx, (%rax)
	popq	%rbx
	popq	%r14
	popq	%r15
	popq	%rbp
	.cfi_def_cfa %rsp, 8
	retq
.Lfunc_end4:
	.size	product_block, .Lfunc_end4-product_block
	.cfi_endproc
                                        # -- End function
	.ident	"Ubuntu clang version 18.1.3 (1ubuntu1)"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym validate
	.addrsig_sym trace_block
	.addrsig_sym product_block
