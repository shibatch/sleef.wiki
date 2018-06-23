	.text
	.file	"sleefsimddp.c"
	.globl	xldexp                  // -- Begin function xldexp
	.p2align	2
	.type	xldexp,@function
xldexp:                                 // @xldexp
	.cfi_startproc
// BB#0:
.Lcfi0:
	.cfi_def_cfa_offset 0
	ptrue	p0.b
	mov	z2.d, z1.d
	asr	z2.s, p0/m, z2.s, #31
	mov	z4.d, z2.d
	add	z4.s, p0/m, z4.s, z1.s
	orr	w8, wzr, #0x3ff
	asr	z4.s, p0/m, z4.s, #9
	mov	z3.s, w8
	sub	z4.s, p0/m, z4.s, z2.s
	mov	z2.d, z3.d
	lsl	z4.s, p0/m, z4.s, #7
	add	z2.s, p0/m, z2.s, z4.s
	lsl	z4.s, p0/m, z4.s, #2
	sub	z1.s, p0/m, z1.s, z4.s
	mov	z4.s, #0                // =0x0
	orr	w8, wzr, #0x7ff
	cmplt	p1.s, p0/z, z2.s, #0
	mov	z2.s, p1/m, z4.s
	mov	z4.s, w8
	cmpgt	p1.s, p0/z, z2.s, z4.s
	add	z3.s, p0/m, z3.s, z1.s
	sel	z1.s, p1, z4.s, z2.s
	lsl	z1.d, p0/m, z1.d, #32
	lsl	z1.s, p0/m, z1.s, #20
	fmul	z0.d, p0/m, z0.d, z1.d
	fmul	z0.d, p0/m, z0.d, z1.d
	lsl	z3.d, p0/m, z3.d, #32
	fmul	z0.d, p0/m, z0.d, z1.d
	fmul	z0.d, p0/m, z0.d, z1.d
	lsl	z3.s, p0/m, z3.s, #20
	fmul	z0.d, p0/m, z0.d, z3.d
	ret
.Lfunc_end0:
	.size	xldexp, .Lfunc_end0-xldexp
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3               // -- Begin function xilogb
.LCPI1_0:
	.xword	3256102530588868608     // double 4.9090934652977266E-91
.LCPI1_1:
	.xword	5958262307011166208     // double 2.0370359763344861E+90
.LCPI1_2:
	.xword	-4476578029606273024    // double -2147483648
.LCPI1_3:
	.xword	9218868437227405312     // double +Inf
.LCPI1_4:
	.xword	4746794007244308480     // double 2147483647
	.text
	.globl	xilogb
	.p2align	2
	.type	xilogb,@function
xilogb:                                 // @xilogb
	.cfi_startproc
// BB#0:
.Lcfi1:
	.cfi_def_cfa_offset 0
	adrp	x8, .LCPI1_0
	ldr	d1, [x8, :lo12:.LCPI1_0]
	adrp	x8, .LCPI1_3
	ldr	d2, [x8, :lo12:.LCPI1_3]
	adrp	x8, .LCPI1_1
	ldr	d3, [x8, :lo12:.LCPI1_1]
	ptrue	p0.b
	mov	z1.d, d1
	mov	z2.d, d2
	orr	w8, wzr, #0xfff00000
	fabs	z4.d, p0/m, z0.d
	fcmeq	p1.d, p0/z, z4.d, z2.d
	mov	z2.s, w8
	orr	w8, wzr, #0x3ff
	ptrue	p2.d
	fcmne	p3.d, p0/z, z0.d, z0.d
	mov	z3.d, d3
	orr	p1.b, p2/z, p1.b, p3.b
	fcmeq	p2.d, p0/z, z0.d, #0.0
	mov	z0.s, w8
	adrp	x8, .LCPI1_2
	fcmgt	p3.d, p0/z, z1.d, z4.d
	fmul	z3.d, p0/m, z3.d, z4.d
	ldr	d1, [x8, :lo12:.LCPI1_2]
	mov	w8, #1323
	sel	z3.d, p3, z3.d, z4.d
	mov	z4.s, w8
	adrp	x8, .LCPI1_4
	lsr	z3.d, p0/m, z3.d, #32
	mov	z0.s, p3/m, z4.s
	ldr	d4, [x8, :lo12:.LCPI1_4]
	and	z3.s, p0/m, z3.s, z2.s
	lsr	z3.s, p0/m, z3.s, #20
	sub	z3.s, p0/m, z3.s, z0.s
	mov	z1.d, d1
	scvtf	z0.d, p0/m, z3.s
	mov	z0.d, p2/m, z1.d
	mov	z1.d, d4
	mov	z0.d, p1/m, z1.d
	frinta	z0.d, p0/m, z0.d
	fcvtzs	z0.s, p0/m, z0.d
	ret
.Lfunc_end1:
	.size	xilogb, .Lfunc_end1-xilogb
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3               // -- Begin function xsin
.LCPI2_0:
	.xword	4816244402031689728     // double 1.0E+14
.LCPI2_1:
	.xword	4618760256179416344     // double 6.2831853071795862
.LCPI2_2:
	.xword	4373459396149402631     // double 2.4492935982947064E-16
.LCPI2_3:
	.xword	4604480259023595110     // double 0.69999999999999996
.LCPI2_4:
	.xword	-9223372036854775808    // double -0
.LCPI2_5:
	.xword	-4613618979930100456    // double -1.5707963267948966
.LCPI2_6:
	.xword	-4858919839960114169    // double -6.123233995736766E-17
.LCPI2_7:
	.xword	9218868437227405312     // double +Inf
.LCPI2_8:
	.xword	9080133147627747248     // double 1.0000000000000001E+299
.LCPI2_9:
	.xword	4491319390000236675     // double 1.8972747694479864E-8
.LCPI2_10:
	.xword	4715268809856909312     // double 16777216
.LCPI2_11:
	.xword	4599405781057128579     // double 0.31830988618379069
.LCPI2_12:
	.xword	-4609115380374306816    // double -3.1415926218032837
.LCPI2_13:
	.xword	-4728479766871539712    // double -3.1786509424591713E-8
.LCPI2_14:
	.xword	-4854416240384409600    // double -1.2246467864107189E-16
.LCPI2_15:
	.xword	-4974046704551119798    // double -1.27366343270219E-24
.LCPI2_16:
	.xword	-4609115380302729960    // double -3.1415926535897931
.LCPI2_17:
	.xword	-4854416240332743673    // double -1.2246467991473532E-16
.LCPI2_18:
	.xword	4389126886643033490     // double 2.810099727108632E-15
.LCPI2_19:
	.xword	-4872223909453945154    // double -7.9725595500903787E-18
.LCPI2_20:
	.xword	-4797767459407702081    // double -7.6471221911815883E-13
.LCPI2_21:
	.xword	4460272572843571558     // double 1.605904306056645E-10
.LCPI2_22:
	.xword	-4730215272830773370    // double -2.5052108376350205E-8
.LCPI2_23:
	.xword	4523617214285646416     // double 2.7557319223919875E-6
.LCPI2_24:
	.xword	-4671919876300759097    // double -1.9841269841269616E-4
.LCPI2_25:
	.xword	4575957461383581967     // double 0.0083333333333333297
.LCPI2_26:
	.xword	-4628199217061079723    // double -0.16666666666666666
	.text
	.globl	xsin
	.p2align	2
	.type	xsin,@function
xsin:                                   // @xsin
	.cfi_startproc
// BB#0:
	addvl	sp, sp, #-8
	str	z8, [sp, #7, mul vl]
	str	z9, [sp, #6, mul vl]
	str	z10, [sp, #5, mul vl]
	str	z11, [sp, #4, mul vl]
	str	z12, [sp, #3, mul vl]
	str	z13, [sp, #2, mul vl]
	str	z14, [sp, #1, mul vl]
	str	z15, [sp]
.Lcfi2:                                 // cfa = SP + 0 + VG * 64
	.cfi_escape 0x0f, 0x0e, 0x11, 0xc0, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi3:                                 // cfi(Z8) = SP + 0 + VG * 56
	.cfi_escape 0x10, 0x68, 0x0d, 0x11, 0x38, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi4:                                 // cfi(Z9) = SP + 0 + VG * 48
	.cfi_escape 0x10, 0x69, 0x0d, 0x11, 0x30, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi5:                                 // cfi(Z10) = SP + 0 + VG * 40
	.cfi_escape 0x10, 0x6a, 0x0d, 0x11, 0x28, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi6:                                 // cfi(Z11) = SP + 0 + VG * 32
	.cfi_escape 0x10, 0x6b, 0x0d, 0x11, 0x20, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi7:                                 // cfi(Z12) = SP + 0 + VG * 24
	.cfi_escape 0x10, 0x6c, 0x0d, 0x11, 0x18, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi8:                                 // cfi(Z13) = SP + 0 + VG * 16
	.cfi_escape 0x10, 0x6d, 0x0d, 0x11, 0x10, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi9:                                 // cfi(Z14) = SP + 0 + VG * 8
	.cfi_escape 0x10, 0x6e, 0x0d, 0x11, 0x08, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi10:                                // cfi(Z15) = SP + 0 + VG * 0
	.cfi_escape 0x10, 0x6f, 0x06, 0x11, 0x00, 0x92, 0x1f, 0x00, 0x22
	ptrue	p0.b
	fmov	z2.d, #15.00000000
	fabs	z1.d, p0/m, z0.d
	ptrue	p1.d
	fcmgt	p2.d, p0/z, z2.d, z1.d
	cntp	x9, p1, p2.d
	cntd	x8
	cmp	x9, x8
	b.ne	.LBB2_3
// BB#1:
	adrp	x8, .LCPI2_11
	ldr	d1, [x8, :lo12:.LCPI2_11]
	adrp	x8, .LCPI2_16
	mov	z3.d, z0.d
	ldr	d2, [x8, :lo12:.LCPI2_16]
	mov	z1.d, d1
	adrp	x8, .LCPI2_17
	fmul	z3.d, p0/m, z3.d, z1.d
	frinta	z1.d, p0/m, z3.d
	ldr	d3, [x8, :lo12:.LCPI2_17]
	mov	z2.d, d2
	mov	z4.d, z1.d
	fmad	z4.d, p0/m, z2.d, z0.d
	frinta	z2.d, p0/m, z1.d
	mov	z3.d, d3
	fcvtzs	z2.s, p0/m, z2.d
	fmad	z1.d, p0/m, z3.d, z4.d
.LBB2_2:
	adrp	x8, .LCPI2_4
	ldr	d3, [x8, :lo12:.LCPI2_4]
	adrp	x8, .LCPI2_18
	ldr	d4, [x8, :lo12:.LCPI2_18]
	adrp	x8, .LCPI2_19
	ldr	d5, [x8, :lo12:.LCPI2_19]
	adrp	x8, .LCPI2_20
	ldr	d6, [x8, :lo12:.LCPI2_20]
	adrp	x8, .LCPI2_21
	ldr	d7, [x8, :lo12:.LCPI2_21]
	adrp	x8, .LCPI2_22
	ldr	d8, [x8, :lo12:.LCPI2_22]
	adrp	x8, .LCPI2_23
	ldr	d9, [x8, :lo12:.LCPI2_23]
	ptrue	p1.b
	mov	z10.s, #1               // =0x1
	and	z2.s, p1/m, z2.s, z10.s
	mov	z3.d, d3
	cmpeq	p2.s, p1/z, z2.s, #1
	mov	z4.d, d4
	mov	z5.d, d5
	mov	z6.d, d6
	mov	z7.d, d7
	mov	z8.d, d8
	mov	z9.d, d9
	movprfx	z2.d, p2/z, z3.d
	and	z2.d, p2/m, z2.d, z3.d
	adrp	x8, .LCPI2_24
	eor	z2.s, p1/m, z2.s, z1.s
	fmul	z1.d, p0/m, z1.d, z1.d
	ldr	d10, [x8, :lo12:.LCPI2_24]
	fmad	z5.d, p0/m, z1.d, z4.d
	adrp	x8, .LCPI2_25
	fmad	z5.d, p0/m, z1.d, z6.d
	ldr	d6, [x8, :lo12:.LCPI2_25]
	adrp	x8, .LCPI2_26
	fmad	z5.d, p0/m, z1.d, z7.d
	ldr	d7, [x8, :lo12:.LCPI2_26]
	fmad	z5.d, p0/m, z1.d, z8.d
	mov	z4.d, d10
	fmad	z5.d, p0/m, z1.d, z9.d
	mov	z6.d, d6
	fmad	z5.d, p0/m, z1.d, z4.d
	fmad	z5.d, p0/m, z1.d, z6.d
	mov	z4.d, d7
	fmad	z5.d, p0/m, z1.d, z4.d
	fmul	z5.d, p0/m, z5.d, z2.d
	ldr	z8, [sp, #7, mul vl]
	ldr	z9, [sp, #6, mul vl]
	ldr	z10, [sp, #5, mul vl]
	ldr	z11, [sp, #4, mul vl]
	ldr	z12, [sp, #3, mul vl]
	ldr	z13, [sp, #2, mul vl]
	ldr	z14, [sp, #1, mul vl]
	ldr	z15, [sp]
	fmul	z1.d, p0/m, z1.d, z5.d
	fadd	z1.d, p0/m, z1.d, z2.d
	cmpeq	p0.d, p0/z, z0.d, z3.d
	sel	z0.d, p0, z0.d, z1.d
	addvl	sp, sp, #8
	ret
.LBB2_3:
	adrp	x9, .LCPI2_0
	ldr	d2, [x9, :lo12:.LCPI2_0]
	mov	z2.d, d2
	fcmgt	p2.d, p0/z, z2.d, z1.d
	cntp	x9, p1, p2.d
	cmp	x9, x8
	b.ne	.LBB2_5
// BB#4:
	adrp	x8, .LCPI2_9
	ldr	d1, [x8, :lo12:.LCPI2_9]
	adrp	x8, .LCPI2_10
	ldr	d2, [x8, :lo12:.LCPI2_10]
	adrp	x8, .LCPI2_11
	ldr	d3, [x8, :lo12:.LCPI2_11]
	mov	z1.d, d1
	adrp	x8, .LCPI2_12
	mov	z6.d, z0.d
	ldr	d4, [x8, :lo12:.LCPI2_12]
	fmul	z6.d, p0/m, z6.d, z1.d
	mov	z2.d, d2
	adrp	x8, .LCPI2_13
	frintz	z1.d, p0/m, z6.d
	mov	z3.d, d3
	ldr	d5, [x8, :lo12:.LCPI2_13]
	mov	z7.d, z0.d
	fmul	z1.d, p0/m, z1.d, z2.d
	fnmsb	z7.d, p0/m, z3.d, z1.d
	mov	z4.d, d4
	mov	z2.d, z1.d
	frinta	z3.d, p0/m, z7.d
	adrp	x8, .LCPI2_14
	fmad	z2.d, p0/m, z4.d, z0.d
	mov	z6.d, z3.d
	mov	z5.d, d5
	ldr	d8, [x8, :lo12:.LCPI2_14]
	fmad	z6.d, p0/m, z4.d, z2.d
	mov	z2.d, z1.d
	adrp	x8, .LCPI2_15
	fmad	z2.d, p0/m, z5.d, z6.d
	mov	z6.d, z3.d
	fmad	z6.d, p0/m, z5.d, z2.d
	ldr	d5, [x8, :lo12:.LCPI2_15]
	mov	z4.d, d8
	mov	z7.d, z1.d
	fmad	z7.d, p0/m, z4.d, z6.d
	frinta	z2.d, p0/m, z3.d
	fadd	z1.d, p0/m, z1.d, z3.d
	fmad	z3.d, p0/m, z4.d, z7.d
	mov	z4.d, d5
	fcvtzs	z2.s, p0/m, z2.d
	fmad	z1.d, p0/m, z4.d, z3.d
	b	.LBB2_2
.LBB2_5:
	mov	z2.d, z0.d
	orr	w9, wzr, #0x7ff
	lsr	z2.d, p0/m, z2.d, #32
	orr	w8, wzr, #0x3ff
	mov	z4.s, w9
	lsr	z2.s, p0/m, z2.s, #20
	mov	z12.s, w8
	and	z2.s, p0/m, z2.s, z4.s
	mov	z3.s, #55               // =0x37
	sub	z2.s, p0/m, z2.s, z12.s
	sub	z2.s, p0/m, z2.s, z3.s
	adrp	x9, .LCPI2_1
	mov	z3.d, z2.d
	ldr	d6, [x9, :lo12:.LCPI2_1]
	asr	z3.s, p0/m, z3.s, #31
	bic	z2.s, p0/m, z2.s, z3.s
	adrp	x9, rempitabdp
	add	z2.s, p0/m, z2.s, z2.s
	add	x9, x9, :lo12:rempitabdp
	add	z2.s, p0/m, z2.s, z2.s
	mov	z6.d, d6
	ld1d	{z3.d}, p0/z, [x9, z2.d, lsl #3]
	adrp	x8, .LCPI2_2
	ldr	d13, [x8, :lo12:.LCPI2_2]
	add	x8, x9, #8              // =8
	mov	z7.d, z0.d
	ld1d	{z4.d}, p0/z, [x8, z2.d, lsl #3]
	mov	z8.d, z0.d
	add	x8, x9, #16             // =16
	fmul	z7.d, p0/m, z7.d, z3.d
	fmov	z5.d, #4.00000000
	ld1d	{z12.d}, p0/z, [x8, z2.d, lsl #3]
	fnmsb	z8.d, p0/m, z3.d, z7.d
	mov	z3.d, z7.d
	mov	z10.d, z0.d
	fmul	z3.d, p0/m, z3.d, z5.d
	fmov	z9.d, #0.25000000
	mov	z11.d, z0.d
	add	x9, x9, #24             // =24
	fmul	z10.d, p0/m, z10.d, z4.d
	frinta	z3.d, p0/m, z3.d
	ld1d	{z2.d}, p0/z, [x9, z2.d, lsl #3]
	fnmsb	z11.d, p0/m, z4.d, z10.d
	mov	z4.d, z3.d
	fmul	z3.d, p0/m, z3.d, z9.d
	mov	z14.d, z12.d
	frinta	z15.d, p0/m, z7.d
	fsub	z7.d, p0/m, z7.d, z3.d
	fmul	z14.d, p0/m, z14.d, z0.d
	mov	z3.d, z7.d
	fnmsb	z12.d, p0/m, z0.d, z14.d
	fadd	z3.d, p0/m, z3.d, z8.d
	fmad	z2.d, p0/m, z0.d, z12.d
	mov	z12.d, z3.d
	fsub	z7.d, p0/m, z7.d, z3.d
	fadd	z12.d, p0/m, z12.d, z10.d
	fadd	z7.d, p0/m, z7.d, z8.d
	mov	z8.d, z12.d
	fadd	z7.d, p0/m, z7.d, z11.d
	mov	z11.d, z12.d
	fsub	z8.d, p0/m, z8.d, z3.d
	fsub	z11.d, p0/m, z11.d, z8.d
	fsub	z10.d, p0/m, z10.d, z8.d
	mov	z8.d, z12.d
	fmul	z8.d, p0/m, z8.d, z5.d
	frinta	z8.d, p0/m, z8.d
	fsub	z3.d, p0/m, z3.d, z11.d
	mov	z11.d, z8.d
	fmul	z8.d, p0/m, z8.d, z9.d
	fadd	z3.d, p0/m, z3.d, z10.d
	frinta	z10.d, p0/m, z12.d
	fsub	z12.d, p0/m, z12.d, z8.d
	fadd	z3.d, p0/m, z3.d, z7.d
	mov	z7.d, z12.d
	fadd	z7.d, p0/m, z7.d, z3.d
	mov	z8.d, z7.d
	fsub	z12.d, p0/m, z12.d, z7.d
	fadd	z8.d, p0/m, z8.d, z14.d
	adrp	x8, .LCPI2_3
	fadd	z12.d, p0/m, z12.d, z3.d
	mov	z3.d, z8.d
	mov	z9.d, d13
	ldr	d13, [x8, :lo12:.LCPI2_3]
	fadd	z12.d, p0/m, z12.d, z2.d
	mov	z2.d, z8.d
	fsub	z3.d, p0/m, z3.d, z7.d
	fsub	z2.d, p0/m, z2.d, z3.d
	fsub	z14.d, p0/m, z14.d, z3.d
	fsub	z7.d, p0/m, z7.d, z2.d
	fadd	z7.d, p0/m, z7.d, z14.d
	mov	z2.d, d13
	mov	z13.d, z8.d
	fadd	z7.d, p0/m, z7.d, z12.d
	fadd	z13.d, p0/m, z13.d, z7.d
	fsub	z8.d, p0/m, z8.d, z13.d
	mov	z12.d, z13.d
	adrp	x8, .LCPI2_4
	fadd	z8.d, p0/m, z8.d, z7.d
	mov	z7.d, z13.d
	fmul	z12.d, p0/m, z12.d, z6.d
	ldr	d3, [x8, :lo12:.LCPI2_4]
	fnmsb	z7.d, p0/m, z6.d, z12.d
	adrp	x8, .LCPI2_5
	fmad	z8.d, p0/m, z6.d, z7.d
	ldr	d6, [x8, :lo12:.LCPI2_5]
	adrp	x8, .LCPI2_6
	fcmgt	p1.d, p0/z, z2.d, z1.d
	ldr	d2, [x8, :lo12:.LCPI2_6]
	adrp	x8, .LCPI2_7
	mov	z3.d, d3
	fmad	z13.d, p0/m, z9.d, z8.d
	mov	z6.d, d6
	mov	z9.d, d2
	ldr	d2, [x8, :lo12:.LCPI2_7]
	fmul	z15.d, p0/m, z15.d, z5.d
	fmul	z10.d, p0/m, z10.d, z5.d
	fsub	z4.d, p0/m, z4.d, z15.d
	fsub	z11.d, p0/m, z11.d, z10.d
	fcvtzs	z4.s, p0/m, z4.d
	fcvtzs	z10.s, p0/m, z11.d
	sel	z11.d, p1, z0.d, z12.d
	mov	z8.s, #1                // =0x1
	mov	z5.s, #2                // =0x2
	mov	z2.d, d2
	add	z4.s, p0/m, z4.s, z10.s
	fcmgt	p2.d, p0/z, z11.d, #0.0
	mov	z7.d, #0                // =0x0
	sel	z5.s, p2, z5.s, z8.s
	fcmeq	p2.d, p0/z, z1.d, z2.d
	mov	z2.d, z4.d
	and	z4.s, p0/m, z4.s, z8.s
	sel	z8.d, p1, z7.d, z13.d
	cmpeq	p1.s, p0/z, z4.s, #1
	mov	z4.d, z11.d
	and	z4.s, p0/m, z4.s, z3.s
	mov	z12.d, z11.d
	eor	z6.s, p0/m, z6.s, z4.s
	adrp	x8, .LCPI2_8
	fadd	z12.d, p0/m, z12.d, z6.d
	eor	z9.s, p0/m, z9.s, z4.s
	mov	z3.d, z8.d
	ldr	d10, [x8, :lo12:.LCPI2_8]
	mov	z4.d, z12.d
	fadd	z3.d, p0/m, z3.d, z9.d
	sel	z9.d, p1, z12.d, z11.d
	fsub	z12.d, p0/m, z12.d, z11.d
	fsub	z4.d, p0/m, z4.d, z12.d
	fsub	z6.d, p0/m, z6.d, z12.d
	fsub	z11.d, p0/m, z11.d, z4.d
	mov	z12.s, #3               // =0x3
	fadd	z11.d, p0/m, z11.d, z6.d
	mov	z10.d, d10
	fadd	z11.d, p0/m, z11.d, z3.d
	and	z2.s, p0/m, z2.s, z12.s
	sel	z3.d, p1, z11.d, z8.d
	fcmgt	p1.d, p0/z, z1.d, z10.d
	add	z2.s, p0/m, z2.s, z2.s
	add	z2.s, p0/m, z2.s, z5.s
	fadd	z9.d, p0/m, z9.d, z3.d
	bic	p1.b, p0/z, p1.b, p2.b
	asr	z2.s, p0/m, z2.s, #2
	sel	z1.d, p1, z7.d, z9.d
	b	.LBB2_2
.Lfunc_end2:
	.size	xsin, .Lfunc_end2-xsin
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3               // -- Begin function xsin_u1
.LCPI3_0:
	.xword	4816244402031689728     // double 1.0E+14
.LCPI3_1:
	.xword	4618760256179416344     // double 6.2831853071795862
.LCPI3_2:
	.xword	4373459396149402631     // double 2.4492935982947064E-16
.LCPI3_3:
	.xword	4604480259023595110     // double 0.69999999999999996
.LCPI3_4:
	.xword	-9223372036854775808    // double -0
.LCPI3_5:
	.xword	-4613618979930100456    // double -1.5707963267948966
.LCPI3_6:
	.xword	-4858919839960114169    // double -6.123233995736766E-17
.LCPI3_7:
	.xword	9218868437227405312     // double +Inf
.LCPI3_8:
	.xword	9080133147627747248     // double 1.0000000000000001E+299
.LCPI3_9:
	.xword	4491319390000236675     // double 1.8972747694479864E-8
.LCPI3_10:
	.xword	4715268809856909312     // double 16777216
.LCPI3_11:
	.xword	4599405781057128579     // double 0.31830988618379069
.LCPI3_12:
	.xword	-4609115380374306816    // double -3.1415926218032837
.LCPI3_13:
	.xword	-4728479766871539712    // double -3.1786509424591713E-8
.LCPI3_14:
	.xword	-4854416240384409600    // double -1.2246467864107189E-16
.LCPI3_15:
	.xword	-4974046704551119798    // double -1.27366343270219E-24
.LCPI3_16:
	.xword	-4609115380302729960    // double -3.1415926535897931
.LCPI3_17:
	.xword	-4854416240332743673    // double -1.2246467991473532E-16
.LCPI3_18:
	.xword	-4797771615172455600    // double -7.6429259411395447E-13
.LCPI3_19:
	.xword	4388899785603723549     // double 2.7205241613852957E-15
.LCPI3_20:
	.xword	4460272531817914215     // double 1.605893701172779E-10
.LCPI3_21:
	.xword	-4730215273302709927    // double -2.5052106814843123E-8
.LCPI3_22:
	.xword	4523617214282464237     // double 2.7557319210442822E-6
.LCPI3_23:
	.xword	-4671919876300783067    // double -1.9841269841204645E-4
.LCPI3_24:
	.xword	4575957461383581881     // double 0.0083333333333331805
.LCPI3_25:
	.xword	-4628199217061079723    // double -0.16666666666666666
	.text
	.globl	xsin_u1
	.p2align	2
	.type	xsin_u1,@function
xsin_u1:                                // @xsin_u1
	.cfi_startproc
// BB#0:
	addvl	sp, sp, #-7
	str	z8, [sp, #6, mul vl]
	str	z9, [sp, #5, mul vl]
	str	z10, [sp, #4, mul vl]
	str	z11, [sp, #3, mul vl]
	str	z12, [sp, #2, mul vl]
	str	z13, [sp, #1, mul vl]
	str	z14, [sp]
.Lcfi11:                                // cfa = SP + 0 + VG * 56
	.cfi_escape 0x0f, 0x0d, 0x11, 0x38, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi12:                                // cfi(Z8) = SP + 0 + VG * 48
	.cfi_escape 0x10, 0x68, 0x0d, 0x11, 0x30, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi13:                                // cfi(Z9) = SP + 0 + VG * 40
	.cfi_escape 0x10, 0x69, 0x0d, 0x11, 0x28, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi14:                                // cfi(Z10) = SP + 0 + VG * 32
	.cfi_escape 0x10, 0x6a, 0x0d, 0x11, 0x20, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi15:                                // cfi(Z11) = SP + 0 + VG * 24
	.cfi_escape 0x10, 0x6b, 0x0d, 0x11, 0x18, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi16:                                // cfi(Z12) = SP + 0 + VG * 16
	.cfi_escape 0x10, 0x6c, 0x0d, 0x11, 0x10, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi17:                                // cfi(Z13) = SP + 0 + VG * 8
	.cfi_escape 0x10, 0x6d, 0x0d, 0x11, 0x08, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi18:                                // cfi(Z14) = SP + 0 + VG * 0
	.cfi_escape 0x10, 0x6e, 0x06, 0x11, 0x00, 0x92, 0x1f, 0x00, 0x22
	ptrue	p0.b
	fmov	z2.d, #15.00000000
	fabs	z1.d, p0/m, z0.d
	ptrue	p1.d
	fcmgt	p2.d, p0/z, z2.d, z1.d
	cntp	x9, p1, p2.d
	cntd	x8
	cmp	x9, x8
	b.ne	.LBB3_3
// BB#1:
	adrp	x8, .LCPI3_11
	ldr	d1, [x8, :lo12:.LCPI3_11]
	adrp	x8, .LCPI3_16
	mov	z3.d, z0.d
	ldr	d2, [x8, :lo12:.LCPI3_16]
	mov	z1.d, d1
	adrp	x8, .LCPI3_17
	fmul	z3.d, p0/m, z3.d, z1.d
	frinta	z5.d, p0/m, z3.d
	ldr	d3, [x8, :lo12:.LCPI3_17]
	mov	z4.d, d2
	mov	z2.d, z5.d
	fmad	z2.d, p0/m, z4.d, z0.d
	mov	z3.d, d3
	frinta	z1.d, p0/m, z5.d
	fmul	z5.d, p0/m, z5.d, z3.d
	mov	z3.d, z2.d
	fadd	z3.d, p0/m, z3.d, z5.d
	fsub	z2.d, p0/m, z2.d, z3.d
	fcvtzs	z1.s, p0/m, z1.d
	fadd	z2.d, p0/m, z2.d, z5.d
.LBB3_2:
	adrp	x8, .LCPI3_18
	ldr	d4, [x8, :lo12:.LCPI3_18]
	adrp	x8, .LCPI3_19
	ldr	d5, [x8, :lo12:.LCPI3_19]
	adrp	x8, .LCPI3_20
	ldr	d6, [x8, :lo12:.LCPI3_20]
	adrp	x8, .LCPI3_21
	ldr	d7, [x8, :lo12:.LCPI3_21]
	adrp	x8, .LCPI3_22
	ldr	d8, [x8, :lo12:.LCPI3_22]
	adrp	x8, .LCPI3_23
	ldr	d9, [x8, :lo12:.LCPI3_23]
	adrp	x8, .LCPI3_24
	ldr	d11, [x8, :lo12:.LCPI3_24]
	mov	z10.d, z3.d
	mov	z4.d, d4
	mov	z5.d, d5
	fmul	z10.d, p0/m, z10.d, z10.d
	mov	z6.d, d6
	adrp	x8, .LCPI3_25
	fmad	z5.d, p0/m, z10.d, z4.d
	mov	z7.d, d7
	mov	z8.d, d8
	mov	z9.d, d9
	mov	z4.d, d11
	ldr	d11, [x8, :lo12:.LCPI3_25]
	fmad	z5.d, p0/m, z10.d, z6.d
	fmad	z5.d, p0/m, z10.d, z7.d
	fmad	z5.d, p0/m, z10.d, z8.d
	fmad	z5.d, p0/m, z10.d, z9.d
	mov	z7.d, d11
	fmad	z5.d, p0/m, z10.d, z4.d
	mov	z8.d, z7.d
	fmul	z5.d, p0/m, z5.d, z10.d
	fadd	z8.d, p0/m, z8.d, z5.d
	fsub	z7.d, p0/m, z7.d, z8.d
	mov	z4.d, z8.d
	fadd	z7.d, p0/m, z7.d, z5.d
	mov	z5.d, z8.d
	fmul	z4.d, p0/m, z4.d, z10.d
	fnmsb	z5.d, p0/m, z10.d, z4.d
	mov	z6.d, z3.d
	fmad	z7.d, p0/m, z10.d, z5.d
	mov	z5.d, z3.d
	fnmsb	z5.d, p0/m, z5.d, z10.d
	fadd	z6.d, p0/m, z6.d, z6.d
	fmad	z6.d, p0/m, z2.d, z5.d
	fmov	z9.d, #1.00000000
	ptrue	p1.b
	fmad	z8.d, p0/m, z6.d, z7.d
	mov	z7.s, #1                // =0x1
	adrp	x8, .LCPI3_4
	and	z1.s, p1/m, z1.s, z7.s
	mov	z7.d, z9.d
	ldr	d6, [x8, :lo12:.LCPI3_4]
	fadd	z7.d, p0/m, z7.d, z4.d
	fsub	z9.d, p0/m, z9.d, z7.d
	fadd	z9.d, p0/m, z9.d, z4.d
	mov	z5.d, z3.d
	fadd	z9.d, p0/m, z9.d, z8.d
	cmpeq	p2.s, p1/z, z1.s, #1
	mov	z1.d, d6
	fmul	z5.d, p0/m, z5.d, z9.d
	movprfx	z6.d, p2/z, z1.d
	and	z6.d, p2/m, z6.d, z1.d
	fmad	z2.d, p0/m, z7.d, z5.d
	ldr	z8, [sp, #6, mul vl]
	ldr	z9, [sp, #5, mul vl]
	ldr	z10, [sp, #4, mul vl]
	ldr	z11, [sp, #3, mul vl]
	ldr	z12, [sp, #2, mul vl]
	ldr	z13, [sp, #1, mul vl]
	ldr	z14, [sp]
	fmad	z3.d, p0/m, z7.d, z2.d
	eor	z6.s, p1/m, z6.s, z3.s
	cmpeq	p0.d, p0/z, z0.d, z1.d
	sel	z0.d, p0, z0.d, z6.d
	addvl	sp, sp, #7
	ret
.LBB3_3:
	adrp	x9, .LCPI3_0
	ldr	d2, [x9, :lo12:.LCPI3_0]
	mov	z2.d, d2
	fcmgt	p2.d, p0/z, z2.d, z1.d
	cntp	x9, p1, p2.d
	cmp	x9, x8
	b.ne	.LBB3_5
// BB#4:
	adrp	x8, .LCPI3_9
	ldr	d1, [x8, :lo12:.LCPI3_9]
	adrp	x8, .LCPI3_10
	ldr	d2, [x8, :lo12:.LCPI3_10]
	adrp	x8, .LCPI3_11
	ldr	d3, [x8, :lo12:.LCPI3_11]
	adrp	x8, .LCPI3_12
	mov	z1.d, d1
	mov	z7.d, z0.d
	ldr	d4, [x8, :lo12:.LCPI3_12]
	fmul	z7.d, p0/m, z7.d, z1.d
	mov	z2.d, d2
	frintz	z7.d, p0/m, z7.d
	adrp	x8, .LCPI3_13
	mov	z3.d, d3
	mov	z8.d, z0.d
	fmul	z7.d, p0/m, z7.d, z2.d
	ldr	d5, [x8, :lo12:.LCPI3_13]
	adrp	x8, .LCPI3_14
	fnmsb	z8.d, p0/m, z3.d, z7.d
	ldr	d6, [x8, :lo12:.LCPI3_14]
	mov	z4.d, d4
	adrp	x8, .LCPI3_15
	mov	z2.d, z7.d
	frinta	z8.d, p0/m, z8.d
	ldr	d9, [x8, :lo12:.LCPI3_15]
	mov	z11.d, z8.d
	fmad	z2.d, p0/m, z4.d, z0.d
	fmul	z11.d, p0/m, z11.d, z4.d
	mov	z4.d, z2.d
	mov	z5.d, d5
	mov	z1.d, z7.d
	mov	z12.d, z8.d
	fadd	z4.d, p0/m, z4.d, z11.d
	mov	z6.d, d6
	mov	z3.d, z7.d
	fmul	z1.d, p0/m, z1.d, z5.d
	fmul	z12.d, p0/m, z12.d, z5.d
	mov	z5.d, z4.d
	fmul	z3.d, p0/m, z3.d, z6.d
	frinta	z10.d, p0/m, z8.d
	fadd	z7.d, p0/m, z7.d, z8.d
	fmul	z8.d, p0/m, z8.d, z6.d
	mov	z6.d, d9
	fadd	z5.d, p0/m, z5.d, z1.d
	fmul	z7.d, p0/m, z7.d, z6.d
	mov	z6.d, z5.d
	mov	z9.d, z5.d
	fsub	z6.d, p0/m, z6.d, z4.d
	fsub	z9.d, p0/m, z9.d, z6.d
	fsub	z1.d, p0/m, z1.d, z6.d
	mov	z6.d, z5.d
	fadd	z6.d, p0/m, z6.d, z12.d
	fsub	z2.d, p0/m, z2.d, z4.d
	fsub	z4.d, p0/m, z4.d, z9.d
	mov	z9.d, z6.d
	fadd	z2.d, p0/m, z2.d, z11.d
	mov	z11.d, z6.d
	fsub	z9.d, p0/m, z9.d, z5.d
	fsub	z11.d, p0/m, z11.d, z9.d
	fsub	z12.d, p0/m, z12.d, z9.d
	mov	z9.d, z6.d
	fadd	z4.d, p0/m, z4.d, z1.d
	fadd	z9.d, p0/m, z9.d, z3.d
	fadd	z4.d, p0/m, z4.d, z2.d
	mov	z2.d, z9.d
	fcvtzs	z1.s, p0/m, z10.d
	mov	z10.d, z9.d
	fsub	z2.d, p0/m, z2.d, z6.d
	fsub	z5.d, p0/m, z5.d, z11.d
	fsub	z10.d, p0/m, z10.d, z2.d
	fsub	z3.d, p0/m, z3.d, z2.d
	mov	z2.d, z9.d
	fadd	z5.d, p0/m, z5.d, z12.d
	fadd	z2.d, p0/m, z2.d, z8.d
	fadd	z5.d, p0/m, z5.d, z4.d
	mov	z4.d, z2.d
	fsub	z6.d, p0/m, z6.d, z10.d
	mov	z10.d, z2.d
	fsub	z4.d, p0/m, z4.d, z9.d
	fadd	z6.d, p0/m, z6.d, z3.d
	mov	z3.d, z2.d
	fsub	z10.d, p0/m, z10.d, z4.d
	fadd	z3.d, p0/m, z3.d, z7.d
	fsub	z8.d, p0/m, z8.d, z4.d
	fsub	z9.d, p0/m, z9.d, z10.d
	fsub	z2.d, p0/m, z2.d, z3.d
	fadd	z6.d, p0/m, z6.d, z5.d
	fadd	z9.d, p0/m, z9.d, z8.d
	fadd	z9.d, p0/m, z9.d, z6.d
	fadd	z2.d, p0/m, z2.d, z7.d
	fadd	z2.d, p0/m, z2.d, z9.d
	b	.LBB3_2
.LBB3_5:
	mov	z2.d, z0.d
	orr	w8, wzr, #0x7ff
	adrp	x9, .LCPI3_3
	lsr	z2.d, p0/m, z2.d, #32
	ldr	d5, [x9, :lo12:.LCPI3_3]
	orr	w9, wzr, #0x3ff
	mov	z4.s, w8
	lsr	z2.s, p0/m, z2.s, #20
	mov	z13.s, w9
	and	z2.s, p0/m, z2.s, z4.s
	mov	z3.s, #55               // =0x37
	sub	z2.s, p0/m, z2.s, z13.s
	sub	z2.s, p0/m, z2.s, z3.s
	adrp	x8, .LCPI3_7
	mov	z3.d, z2.d
	ldr	d6, [x8, :lo12:.LCPI3_7]
	asr	z3.s, p0/m, z3.s, #31
	bic	z2.s, p0/m, z2.s, z3.s
	adrp	x8, rempitabdp
	add	z2.s, p0/m, z2.s, z2.s
	add	x8, x8, :lo12:rempitabdp
	add	z2.s, p0/m, z2.s, z2.s
	mov	z5.d, d5
	mov	z6.d, d6
	ld1d	{z3.d}, p0/z, [x8, z2.d, lsl #3]
	adrp	x9, .LCPI3_8
	ldr	d14, [x9, :lo12:.LCPI3_8]
	add	x9, x8, #8              // =8
	mov	z7.d, z0.d
	ld1d	{z4.d}, p0/z, [x9, z2.d, lsl #3]
	mov	z8.d, z0.d
	add	x9, x8, #16             // =16
	fmul	z7.d, p0/m, z7.d, z3.d
	fmov	z9.d, #4.00000000
	ld1d	{z13.d}, p0/z, [x9, z2.d, lsl #3]
	fnmsb	z8.d, p0/m, z3.d, z7.d
	mov	z3.d, z7.d
	mov	z11.d, z0.d
	fmul	z3.d, p0/m, z3.d, z9.d
	fmov	z10.d, #0.25000000
	mov	z12.d, z0.d
	add	x8, x8, #24             // =24
	fcmeq	p2.d, p0/z, z1.d, z6.d
	mov	z6.d, d14
	fmul	z11.d, p0/m, z11.d, z4.d
	frinta	z3.d, p0/m, z3.d
	fcmgt	p1.d, p0/z, z5.d, z1.d
	fcmgt	p3.d, p0/z, z1.d, z6.d
	ld1d	{z1.d}, p0/z, [x8, z2.d, lsl #3]
	fnmsb	z12.d, p0/m, z4.d, z11.d
	mov	z4.d, z3.d
	fmul	z3.d, p0/m, z3.d, z10.d
	mov	z2.d, z13.d
	frinta	z6.d, p0/m, z7.d
	fsub	z7.d, p0/m, z7.d, z3.d
	fmul	z2.d, p0/m, z2.d, z0.d
	mov	z3.d, z7.d
	fnmsb	z13.d, p0/m, z0.d, z2.d
	fadd	z3.d, p0/m, z3.d, z8.d
	fmad	z1.d, p0/m, z0.d, z13.d
	mov	z13.d, z3.d
	fsub	z7.d, p0/m, z7.d, z3.d
	fadd	z13.d, p0/m, z13.d, z11.d
	fadd	z7.d, p0/m, z7.d, z8.d
	mov	z8.d, z13.d
	fadd	z7.d, p0/m, z7.d, z12.d
	mov	z12.d, z13.d
	fsub	z8.d, p0/m, z8.d, z3.d
	fsub	z12.d, p0/m, z12.d, z8.d
	fsub	z11.d, p0/m, z11.d, z8.d
	mov	z8.d, z13.d
	fmul	z8.d, p0/m, z8.d, z9.d
	frinta	z8.d, p0/m, z8.d
	fsub	z3.d, p0/m, z3.d, z12.d
	mov	z12.d, z8.d
	fmul	z8.d, p0/m, z8.d, z10.d
	fadd	z3.d, p0/m, z3.d, z11.d
	frinta	z11.d, p0/m, z13.d
	fsub	z13.d, p0/m, z13.d, z8.d
	fadd	z3.d, p0/m, z3.d, z7.d
	mov	z7.d, z13.d
	fadd	z7.d, p0/m, z7.d, z3.d
	mov	z8.d, z7.d
	fsub	z13.d, p0/m, z13.d, z7.d
	fadd	z8.d, p0/m, z8.d, z2.d
	fadd	z13.d, p0/m, z13.d, z3.d
	mov	z3.d, z8.d
	adrp	x9, .LCPI3_1
	fadd	z13.d, p0/m, z13.d, z1.d
	mov	z1.d, z8.d
	fsub	z3.d, p0/m, z3.d, z7.d
	ldr	d14, [x9, :lo12:.LCPI3_1]
	fsub	z1.d, p0/m, z1.d, z3.d
	fsub	z2.d, p0/m, z2.d, z3.d
	fsub	z7.d, p0/m, z7.d, z1.d
	fadd	z7.d, p0/m, z7.d, z2.d
	adrp	x8, .LCPI3_2
	fadd	z7.d, p0/m, z7.d, z13.d
	ldr	d13, [x8, :lo12:.LCPI3_2]
	mov	z3.d, d14
	mov	z14.d, z8.d
	fadd	z14.d, p0/m, z14.d, z7.d
	mov	z1.d, z14.d
	adrp	x8, .LCPI3_4
	fmul	z6.d, p0/m, z6.d, z9.d
	fmul	z11.d, p0/m, z11.d, z9.d
	fsub	z8.d, p0/m, z8.d, z14.d
	fmul	z1.d, p0/m, z1.d, z3.d
	fsub	z4.d, p0/m, z4.d, z6.d
	mov	z6.d, d13
	ldr	d13, [x8, :lo12:.LCPI3_4]
	adrp	x8, .LCPI3_5
	fsub	z12.d, p0/m, z12.d, z11.d
	fadd	z8.d, p0/m, z8.d, z7.d
	mov	z7.d, z14.d
	ldr	d11, [x8, :lo12:.LCPI3_5]
	fcvtzs	z4.s, p0/m, z4.d
	fcvtzs	z12.s, p0/m, z12.d
	fnmsb	z7.d, p0/m, z3.d, z1.d
	mov	z5.s, #1                // =0x1
	add	z4.s, p0/m, z4.s, z12.s
	fmad	z8.d, p0/m, z3.d, z7.d
	sel	z2.d, p1, z0.d, z1.d
	mov	z7.d, #0                // =0x0
	mov	z1.d, z4.d
	and	z4.s, p0/m, z4.s, z5.s
	mov	z3.s, #3                // =0x3
	fmad	z14.d, p0/m, z6.d, z8.d
	mov	z9.d, d13
	adrp	x8, .LCPI3_6
	and	z1.s, p0/m, z1.s, z3.s
	sel	z3.d, p1, z7.d, z14.d
	cmpeq	p1.s, p0/z, z4.s, #1
	mov	z4.d, z2.d
	mov	z11.d, d11
	ldr	d12, [x8, :lo12:.LCPI3_6]
	and	z4.s, p0/m, z4.s, z9.s
	mov	z6.d, z2.d
	eor	z11.s, p0/m, z11.s, z4.s
	fadd	z6.d, p0/m, z6.d, z11.d
	mov	z10.s, #2               // =0x2
	bic	p2.b, p0/z, p3.b, p2.b
	fcmgt	p3.d, p0/z, z2.d, #0.0
	mov	z8.d, z6.d
	sel	z9.d, p1, z6.d, z2.d
	fsub	z6.d, p0/m, z6.d, z2.d
	sel	z10.s, p3, z10.s, z5.s
	mov	z5.d, d12
	fsub	z8.d, p0/m, z8.d, z6.d
	eor	z5.s, p0/m, z5.s, z4.s
	mov	z4.d, z3.d
	fsub	z11.d, p0/m, z11.d, z6.d
	fsub	z2.d, p0/m, z2.d, z8.d
	fadd	z4.d, p0/m, z4.d, z5.d
	fadd	z2.d, p0/m, z2.d, z11.d
	fadd	z2.d, p0/m, z2.d, z4.d
	mov	z5.d, z9.d
	sel	z2.d, p1, z2.d, z3.d
	fadd	z5.d, p0/m, z5.d, z2.d
	add	z1.s, p0/m, z1.s, z1.s
	fsub	z9.d, p0/m, z9.d, z5.d
	add	z1.s, p0/m, z1.s, z10.s
	fadd	z9.d, p0/m, z9.d, z2.d
	asr	z1.s, p0/m, z1.s, #2
	sel	z3.d, p2, z7.d, z5.d
	sel	z2.d, p2, z7.d, z9.d
	b	.LBB3_2
.Lfunc_end3:
	.size	xsin_u1, .Lfunc_end3-xsin_u1
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3               // -- Begin function xcos
.LCPI4_0:
	.xword	4816244402031689728     // double 1.0E+14
.LCPI4_1:
	.xword	4618760256179416344     // double 6.2831853071795862
.LCPI4_2:
	.xword	4373459396149402631     // double 2.4492935982947064E-16
.LCPI4_3:
	.xword	4604480259023595110     // double 0.69999999999999996
.LCPI4_4:
	.xword	-9223372036854775808    // double -0
.LCPI4_5:
	.xword	-4613618979930100456    // double -1.5707963267948966
.LCPI4_6:
	.xword	-4858919839960114169    // double -6.123233995736766E-17
.LCPI4_7:
	.xword	9218868437227405312     // double +Inf
.LCPI4_8:
	.xword	9080133147627747248     // double 1.0000000000000001E+299
.LCPI4_9:
	.xword	-4732052646854539133    // double -1.8972747694479864E-8
.LCPI4_10:
	.xword	4495822989627607171     // double 3.7945495388959729E-8
.LCPI4_11:
	.xword	4599405781057128579     // double 0.31830988618379069
.LCPI4_12:
	.xword	-4512606826625236992    // double -8388608
.LCPI4_13:
	.xword	4715268809856909312     // double 16777216
.LCPI4_14:
	.xword	-4613618980001677312    // double -1.5707963109016418
.LCPI4_15:
	.xword	-4732983366498910208    // double -1.5893254712295857E-8
.LCPI4_16:
	.xword	-4858919840011780096    // double -6.1232339320535943E-17
.LCPI4_17:
	.xword	-4978550304178490294    // double -6.3683171635109499E-25
.LCPI4_18:
	.xword	4389126886643033490     // double 2.810099727108632E-15
.LCPI4_19:
	.xword	-4872223909453945154    // double -7.9725595500903787E-18
.LCPI4_20:
	.xword	-4797767459407702081    // double -7.6471221911815883E-13
.LCPI4_21:
	.xword	4460272572843571558     // double 1.605904306056645E-10
.LCPI4_22:
	.xword	-4730215272830773370    // double -2.5052108376350205E-8
.LCPI4_23:
	.xword	4523617214285646416     // double 2.7557319223919875E-6
.LCPI4_24:
	.xword	-4671919876300759097    // double -1.9841269841269616E-4
.LCPI4_25:
	.xword	4575957461383581967     // double 0.0083333333333333297
.LCPI4_26:
	.xword	-4628199217061079723    // double -0.16666666666666666
	.text
	.globl	xcos
	.p2align	2
	.type	xcos,@function
xcos:                                   // @xcos
	.cfi_startproc
// BB#0:
	addvl	sp, sp, #-7
	str	z8, [sp, #6, mul vl]
	str	z9, [sp, #5, mul vl]
	str	z10, [sp, #4, mul vl]
	str	z11, [sp, #3, mul vl]
	str	z12, [sp, #2, mul vl]
	str	z13, [sp, #1, mul vl]
	str	z14, [sp]
.Lcfi19:                                // cfa = SP + 0 + VG * 56
	.cfi_escape 0x0f, 0x0d, 0x11, 0x38, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi20:                                // cfi(Z8) = SP + 0 + VG * 48
	.cfi_escape 0x10, 0x68, 0x0d, 0x11, 0x30, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi21:                                // cfi(Z9) = SP + 0 + VG * 40
	.cfi_escape 0x10, 0x69, 0x0d, 0x11, 0x28, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi22:                                // cfi(Z10) = SP + 0 + VG * 32
	.cfi_escape 0x10, 0x6a, 0x0d, 0x11, 0x20, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi23:                                // cfi(Z11) = SP + 0 + VG * 24
	.cfi_escape 0x10, 0x6b, 0x0d, 0x11, 0x18, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi24:                                // cfi(Z12) = SP + 0 + VG * 16
	.cfi_escape 0x10, 0x6c, 0x0d, 0x11, 0x10, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi25:                                // cfi(Z13) = SP + 0 + VG * 8
	.cfi_escape 0x10, 0x6d, 0x0d, 0x11, 0x08, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi26:                                // cfi(Z14) = SP + 0 + VG * 0
	.cfi_escape 0x10, 0x6e, 0x06, 0x11, 0x00, 0x92, 0x1f, 0x00, 0x22
	ptrue	p0.b
	fmov	z2.d, #15.00000000
	fabs	z1.d, p0/m, z0.d
	ptrue	p1.d
	fcmgt	p2.d, p0/z, z2.d, z1.d
	cntp	x9, p1, p2.d
	cntd	x8
	cmp	x9, x8
	b.ne	.LBB4_3
// BB#1:
	adrp	x8, .LCPI4_11
	ldr	d1, [x8, :lo12:.LCPI4_11]
	fmov	z2.d, #-0.50000000
	mov	z3.d, z0.d
	adrp	x8, .LCPI4_5
	mov	z1.d, d1
	ldr	d4, [x8, :lo12:.LCPI4_5]
	fmad	z3.d, p0/m, z1.d, z2.d
	fmov	z2.d, #1.00000000
	fmov	z1.d, #2.00000000
	adrp	x8, .LCPI4_6
	frinta	z3.d, p0/m, z3.d
	fmad	z1.d, p0/m, z3.d, z2.d
	ldr	d3, [x8, :lo12:.LCPI4_6]
	mov	z4.d, d4
	mov	z5.d, z1.d
	fmad	z5.d, p0/m, z4.d, z0.d
	frinta	z0.d, p0/m, z1.d
	fcvtzs	z2.s, p0/m, z0.d
	mov	z0.d, d3
	fmad	z1.d, p0/m, z0.d, z5.d
.LBB4_2:
	adrp	x8, .LCPI4_4
	ldr	d0, [x8, :lo12:.LCPI4_4]
	adrp	x8, .LCPI4_18
	ldr	d3, [x8, :lo12:.LCPI4_18]
	adrp	x8, .LCPI4_19
	ldr	d4, [x8, :lo12:.LCPI4_19]
	adrp	x8, .LCPI4_20
	ldr	d5, [x8, :lo12:.LCPI4_20]
	adrp	x8, .LCPI4_21
	ldr	d6, [x8, :lo12:.LCPI4_21]
	adrp	x8, .LCPI4_22
	ldr	d7, [x8, :lo12:.LCPI4_22]
	adrp	x8, .LCPI4_23
	ldr	d9, [x8, :lo12:.LCPI4_23]
	mov	z8.s, #2                // =0x2
	and	z2.s, p0/m, z2.s, z8.s
	mov	z0.d, d0
	cmpeq	p1.s, p0/z, z2.s, #0
	mov	z3.d, d3
	mov	z4.d, d4
	mov	z5.d, d5
	mov	z6.d, d6
	mov	z7.d, d7
	mov	z2.d, d9
	movprfx	z9.d, p1/z, z0.d
	and	z9.d, p1/m, z9.d, z0.d
	adrp	x8, .LCPI4_24
	eor	z9.s, p0/m, z9.s, z1.s
	fmul	z1.d, p0/m, z1.d, z1.d
	ldr	d8, [x8, :lo12:.LCPI4_24]
	fmad	z4.d, p0/m, z1.d, z3.d
	adrp	x8, .LCPI4_25
	fmad	z4.d, p0/m, z1.d, z5.d
	ldr	d3, [x8, :lo12:.LCPI4_25]
	adrp	x8, .LCPI4_26
	fmad	z4.d, p0/m, z1.d, z6.d
	ldr	d5, [x8, :lo12:.LCPI4_26]
	fmad	z4.d, p0/m, z1.d, z7.d
	mov	z0.d, d8
	fmad	z4.d, p0/m, z1.d, z2.d
	mov	z3.d, d3
	fmad	z4.d, p0/m, z1.d, z0.d
	fmad	z4.d, p0/m, z1.d, z3.d
	mov	z0.d, d5
	fmad	z4.d, p0/m, z1.d, z0.d
	fmul	z4.d, p0/m, z4.d, z9.d
	fmul	z1.d, p0/m, z1.d, z4.d
	fadd	z1.d, p0/m, z1.d, z9.d
	ldr	z8, [sp, #6, mul vl]
	ldr	z9, [sp, #5, mul vl]
	ldr	z10, [sp, #4, mul vl]
	ldr	z11, [sp, #3, mul vl]
	ldr	z12, [sp, #2, mul vl]
	ldr	z13, [sp, #1, mul vl]
	ldr	z14, [sp]
	mov	z0.d, z1.d
	addvl	sp, sp, #7
	ret
.LBB4_3:
	adrp	x9, .LCPI4_0
	ldr	d2, [x9, :lo12:.LCPI4_0]
	mov	z2.d, d2
	fcmgt	p2.d, p0/z, z2.d, z1.d
	cntp	x9, p1, p2.d
	cmp	x9, x8
	b.ne	.LBB4_5
// BB#4:
	adrp	x8, .LCPI4_9
	ldr	d1, [x8, :lo12:.LCPI4_9]
	adrp	x8, .LCPI4_10
	ldr	d2, [x8, :lo12:.LCPI4_10]
	adrp	x8, .LCPI4_11
	ldr	d3, [x8, :lo12:.LCPI4_11]
	adrp	x8, .LCPI4_12
	ldr	d4, [x8, :lo12:.LCPI4_12]
	mov	z1.d, d1
	mov	z2.d, d2
	mov	z5.d, z0.d
	fmad	z5.d, p0/m, z2.d, z1.d
	adrp	x8, .LCPI4_13
	frintz	z1.d, p0/m, z5.d
	mov	z3.d, d3
	mov	z4.d, d4
	ldr	d6, [x8, :lo12:.LCPI4_13]
	fmov	z2.d, #-0.50000000
	mov	z5.d, z1.d
	fmad	z5.d, p0/m, z4.d, z2.d
	mov	z2.d, z0.d
	fmul	z2.d, p0/m, z2.d, z3.d
	adrp	x8, .LCPI4_14
	fadd	z2.d, p0/m, z2.d, z5.d
	mov	z4.d, d6
	ldr	d6, [x8, :lo12:.LCPI4_14]
	frinta	z2.d, p0/m, z2.d
	fcvtzs	z2.s, p0/m, z2.d
	mov	z3.s, #1                // =0x1
	add	z2.s, p0/m, z2.s, z2.s
	adrp	x8, .LCPI4_15
	fmul	z1.d, p0/m, z1.d, z4.d
	add	z2.s, p0/m, z2.s, z3.s
	mov	z4.d, d6
	ldr	d6, [x8, :lo12:.LCPI4_15]
	mov	z5.d, z1.d
	scvtf	z3.d, p0/m, z2.s
	adrp	x8, .LCPI4_16
	fmad	z5.d, p0/m, z4.d, z0.d
	mov	z0.d, z3.d
	fmad	z0.d, p0/m, z4.d, z5.d
	ldr	d5, [x8, :lo12:.LCPI4_16]
	mov	z4.d, d6
	mov	z6.d, z1.d
	adrp	x8, .LCPI4_17
	fmad	z6.d, p0/m, z4.d, z0.d
	mov	z0.d, z3.d
	fmad	z0.d, p0/m, z4.d, z6.d
	mov	z4.d, d5
	ldr	d5, [x8, :lo12:.LCPI4_17]
	mov	z6.d, z1.d
	fmad	z6.d, p0/m, z4.d, z0.d
	fadd	z1.d, p0/m, z1.d, z3.d
	fmad	z3.d, p0/m, z4.d, z6.d
	mov	z0.d, d5
	fmad	z1.d, p0/m, z0.d, z3.d
	b	.LBB4_2
.LBB4_5:
	mov	z3.d, z0.d
	orr	w8, wzr, #0x7ff
	lsr	z3.d, p0/m, z3.d, #32
	orr	w9, wzr, #0x3ff
	mov	z8.s, w8
	lsr	z3.s, p0/m, z3.s, #20
	mov	z11.s, w9
	and	z3.s, p0/m, z3.s, z8.s
	mov	z6.s, #55               // =0x37
	sub	z3.s, p0/m, z3.s, z11.s
	sub	z3.s, p0/m, z3.s, z6.s
	mov	z6.d, z3.d
	asr	z6.s, p0/m, z6.s, #31
	bic	z3.s, p0/m, z3.s, z6.s
	adrp	x8, rempitabdp
	add	z3.s, p0/m, z3.s, z3.s
	add	x8, x8, :lo12:rempitabdp
	add	z3.s, p0/m, z3.s, z3.s
	adrp	x9, .LCPI4_1
	ld1d	{z6.d}, p0/z, [x8, z3.d, lsl #3]
	ldr	d12, [x9, :lo12:.LCPI4_1]
	add	x9, x8, #8              // =8
	ld1d	{z8.d}, p0/z, [x9, z3.d, lsl #3]
	mov	z4.d, z0.d
	add	x9, x8, #16             // =16
	add	x8, x8, #24             // =24
	fmul	z4.d, p0/m, z4.d, z6.d
	fmov	z2.d, #4.00000000
	mov	z9.d, z0.d
	ld1d	{z11.d}, p0/z, [x9, z3.d, lsl #3]
	ld1d	{z13.d}, p0/z, [x8, z3.d, lsl #3]
	mov	z3.d, z4.d
	mov	z10.d, z0.d
	fmul	z9.d, p0/m, z9.d, z8.d
	fmul	z3.d, p0/m, z3.d, z2.d
	fmov	z7.d, #0.25000000
	fnmsb	z10.d, p0/m, z8.d, z9.d
	frinta	z8.d, p0/m, z3.d
	mov	z5.d, z0.d
	mov	z3.d, z8.d
	fmul	z8.d, p0/m, z8.d, z7.d
	mov	z14.d, z11.d
	fnmsb	z5.d, p0/m, z6.d, z4.d
	frinta	z6.d, p0/m, z4.d
	fsub	z4.d, p0/m, z4.d, z8.d
	fmul	z14.d, p0/m, z14.d, z0.d
	mov	z8.d, z4.d
	fnmsb	z11.d, p0/m, z0.d, z14.d
	fadd	z8.d, p0/m, z8.d, z5.d
	fmad	z13.d, p0/m, z0.d, z11.d
	mov	z11.d, z8.d
	fsub	z4.d, p0/m, z4.d, z8.d
	fadd	z11.d, p0/m, z11.d, z9.d
	fadd	z4.d, p0/m, z4.d, z5.d
	mov	z5.d, z11.d
	fadd	z4.d, p0/m, z4.d, z10.d
	mov	z10.d, z11.d
	fsub	z5.d, p0/m, z5.d, z8.d
	fsub	z10.d, p0/m, z10.d, z5.d
	fsub	z9.d, p0/m, z9.d, z5.d
	mov	z5.d, z11.d
	fmul	z5.d, p0/m, z5.d, z2.d
	frinta	z5.d, p0/m, z5.d
	fsub	z8.d, p0/m, z8.d, z10.d
	mov	z10.d, z5.d
	fmul	z5.d, p0/m, z5.d, z7.d
	fadd	z8.d, p0/m, z8.d, z9.d
	frinta	z9.d, p0/m, z11.d
	fsub	z11.d, p0/m, z11.d, z5.d
	fadd	z8.d, p0/m, z8.d, z4.d
	mov	z4.d, z11.d
	fadd	z4.d, p0/m, z4.d, z8.d
	mov	z5.d, z4.d
	fsub	z11.d, p0/m, z11.d, z4.d
	fadd	z5.d, p0/m, z5.d, z14.d
	fadd	z11.d, p0/m, z11.d, z8.d
	mov	z8.d, z5.d
	adrp	x9, .LCPI4_2
	fadd	z11.d, p0/m, z11.d, z13.d
	mov	z13.d, z5.d
	fsub	z8.d, p0/m, z8.d, z4.d
	mov	z7.d, d12
	ldr	d12, [x9, :lo12:.LCPI4_2]
	fsub	z13.d, p0/m, z13.d, z8.d
	fsub	z14.d, p0/m, z14.d, z8.d
	fsub	z4.d, p0/m, z4.d, z13.d
	fadd	z4.d, p0/m, z4.d, z14.d
	adrp	x8, .LCPI4_3
	mov	z13.d, z5.d
	fadd	z4.d, p0/m, z4.d, z11.d
	mov	z8.d, d12
	ldr	d12, [x8, :lo12:.LCPI4_3]
	fadd	z13.d, p0/m, z13.d, z4.d
	fsub	z5.d, p0/m, z5.d, z13.d
	mov	z11.d, z13.d
	fadd	z5.d, p0/m, z5.d, z4.d
	mov	z4.d, z13.d
	fmul	z11.d, p0/m, z11.d, z7.d
	fnmsb	z4.d, p0/m, z7.d, z11.d
	adrp	x8, .LCPI4_4
	fmad	z5.d, p0/m, z7.d, z4.d
	mov	z4.d, d12
	ldr	d7, [x8, :lo12:.LCPI4_4]
	adrp	x8, .LCPI4_5
	fcmgt	p1.d, p0/z, z4.d, z1.d
	ldr	d4, [x8, :lo12:.LCPI4_5]
	adrp	x8, .LCPI4_6
	fmul	z6.d, p0/m, z6.d, z2.d
	fmul	z9.d, p0/m, z9.d, z2.d
	ldr	d2, [x8, :lo12:.LCPI4_6]
	fsub	z3.d, p0/m, z3.d, z6.d
	fsub	z10.d, p0/m, z10.d, z9.d
	mov	z7.d, d7
	mov	z4.d, d4
	adrp	x8, .LCPI4_7
	mov	z12.d, d2
	fcvtzs	z3.s, p0/m, z3.d
	fcvtzs	z2.s, p0/m, z10.d
	add	z3.s, p0/m, z3.s, z2.s
	ldr	d2, [x8, :lo12:.LCPI4_7]
	sel	z0.d, p1, z0.d, z11.d
	fmad	z13.d, p0/m, z8.d, z5.d
	mov	z5.d, #0                // =0x0
	fmov	z10.d, #-1.00000000
	fcmgt	p2.d, p0/z, z0.d, #0.0
	mov	z8.s, #7                // =0x7
	mov	z6.s, #8                // =0x8
	mov	z9.s, #1                // =0x1
	mov	z2.d, d2
	mov	z10.d, p2/m, z5.d
	sel	z6.s, p2, z6.s, z8.s
	fcmeq	p2.d, p0/z, z1.d, z2.d
	mov	z2.d, z3.d
	and	z3.s, p0/m, z3.s, z9.s
	and	z10.s, p0/m, z10.s, z7.s
	sel	z11.d, p1, z5.d, z13.d
	cmpeq	p1.s, p0/z, z3.s, #0
	mov	z3.d, z0.d
	eor	z4.s, p0/m, z4.s, z10.s
	adrp	x8, .LCPI4_8
	eor	z12.s, p0/m, z12.s, z10.s
	mov	z7.d, z11.d
	fadd	z3.d, p0/m, z3.d, z4.d
	ldr	d8, [x8, :lo12:.LCPI4_8]
	fadd	z7.d, p0/m, z7.d, z12.d
	mov	z10.d, z3.d
	sel	z12.d, p1, z3.d, z0.d
	fsub	z3.d, p0/m, z3.d, z0.d
	fsub	z10.d, p0/m, z10.d, z3.d
	fsub	z4.d, p0/m, z4.d, z3.d
	fsub	z0.d, p0/m, z0.d, z10.d
	mov	z9.s, #3                // =0x3
	fadd	z0.d, p0/m, z0.d, z4.d
	mov	z8.d, d8
	fadd	z0.d, p0/m, z0.d, z7.d
	and	z2.s, p0/m, z2.s, z9.s
	sel	z0.d, p1, z0.d, z11.d
	fcmgt	p1.d, p0/z, z1.d, z8.d
	add	z2.s, p0/m, z2.s, z2.s
	add	z2.s, p0/m, z2.s, z6.s
	fadd	z12.d, p0/m, z12.d, z0.d
	bic	p1.b, p0/z, p1.b, p2.b
	asr	z2.s, p0/m, z2.s, #1
	sel	z1.d, p1, z5.d, z12.d
	b	.LBB4_2
.Lfunc_end4:
	.size	xcos, .Lfunc_end4-xcos
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3               // -- Begin function xcos_u1
.LCPI5_0:
	.xword	4816244402031689728     // double 1.0E+14
.LCPI5_1:
	.xword	4618760256179416344     // double 6.2831853071795862
.LCPI5_2:
	.xword	4373459396149402631     // double 2.4492935982947064E-16
.LCPI5_3:
	.xword	4604480259023595110     // double 0.69999999999999996
.LCPI5_4:
	.xword	-9223372036854775808    // double -0
.LCPI5_5:
	.xword	-4613618979930100456    // double -1.5707963267948966
.LCPI5_6:
	.xword	-4858919839960114169    // double -6.123233995736766E-17
.LCPI5_7:
	.xword	9218868437227405312     // double +Inf
.LCPI5_8:
	.xword	9080133147627747248     // double 1.0000000000000001E+299
.LCPI5_9:
	.xword	-4732052646854539133    // double -1.8972747694479864E-8
.LCPI5_10:
	.xword	4495822989627607171     // double 3.7945495388959729E-8
.LCPI5_11:
	.xword	4599405781057128579     // double 0.31830988618379069
.LCPI5_12:
	.xword	-4512606826625236992    // double -8388608
.LCPI5_13:
	.xword	4715268809856909312     // double 16777216
.LCPI5_14:
	.xword	-4613618980001677312    // double -1.5707963109016418
.LCPI5_15:
	.xword	-4732983366498910208    // double -1.5893254712295857E-8
.LCPI5_16:
	.xword	-4858919840011780096    // double -6.1232339320535943E-17
.LCPI5_17:
	.xword	-4978550304178490294    // double -6.3683171635109499E-25
.LCPI5_18:
	.xword	-4797771615172455600    // double -7.6429259411395447E-13
.LCPI5_19:
	.xword	4388899785603723549     // double 2.7205241613852957E-15
.LCPI5_20:
	.xword	4460272531817914215     // double 1.605893701172779E-10
.LCPI5_21:
	.xword	-4730215273302709927    // double -2.5052106814843123E-8
.LCPI5_22:
	.xword	4523617214282464237     // double 2.7557319210442822E-6
.LCPI5_23:
	.xword	-4671919876300783067    // double -1.9841269841204645E-4
.LCPI5_24:
	.xword	4575957461383581881     // double 0.0083333333333331805
.LCPI5_25:
	.xword	-4628199217061079723    // double -0.16666666666666666
	.text
	.globl	xcos_u1
	.p2align	2
	.type	xcos_u1,@function
xcos_u1:                                // @xcos_u1
	.cfi_startproc
// BB#0:
	addvl	sp, sp, #-7
	str	z8, [sp, #6, mul vl]
	str	z9, [sp, #5, mul vl]
	str	z10, [sp, #4, mul vl]
	str	z11, [sp, #3, mul vl]
	str	z12, [sp, #2, mul vl]
	str	z13, [sp, #1, mul vl]
	str	z14, [sp]
.Lcfi27:                                // cfa = SP + 0 + VG * 56
	.cfi_escape 0x0f, 0x0d, 0x11, 0x38, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi28:                                // cfi(Z8) = SP + 0 + VG * 48
	.cfi_escape 0x10, 0x68, 0x0d, 0x11, 0x30, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi29:                                // cfi(Z9) = SP + 0 + VG * 40
	.cfi_escape 0x10, 0x69, 0x0d, 0x11, 0x28, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi30:                                // cfi(Z10) = SP + 0 + VG * 32
	.cfi_escape 0x10, 0x6a, 0x0d, 0x11, 0x20, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi31:                                // cfi(Z11) = SP + 0 + VG * 24
	.cfi_escape 0x10, 0x6b, 0x0d, 0x11, 0x18, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi32:                                // cfi(Z12) = SP + 0 + VG * 16
	.cfi_escape 0x10, 0x6c, 0x0d, 0x11, 0x10, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi33:                                // cfi(Z13) = SP + 0 + VG * 8
	.cfi_escape 0x10, 0x6d, 0x0d, 0x11, 0x08, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi34:                                // cfi(Z14) = SP + 0 + VG * 0
	.cfi_escape 0x10, 0x6e, 0x06, 0x11, 0x00, 0x92, 0x1f, 0x00, 0x22
	ptrue	p0.b
	fmov	z2.d, #15.00000000
	fabs	z1.d, p0/m, z0.d
	ptrue	p1.d
	fcmgt	p2.d, p0/z, z2.d, z1.d
	cntp	x9, p1, p2.d
	cntd	x8
	cmp	x9, x8
	b.ne	.LBB5_3
// BB#1:
	adrp	x8, .LCPI5_11
	ldr	d1, [x8, :lo12:.LCPI5_11]
	adrp	x8, .LCPI5_5
	ldr	d2, [x8, :lo12:.LCPI5_5]
	fmov	z3.d, #-0.50000000
	mov	z1.d, d1
	mov	z4.d, z0.d
	adrp	x8, .LCPI5_6
	fmad	z4.d, p0/m, z1.d, z3.d
	ldr	d6, [x8, :lo12:.LCPI5_6]
	fmov	z7.d, #1.00000000
	fmov	z8.d, #2.00000000
	frinta	z3.d, p0/m, z4.d
	fmad	z8.d, p0/m, z3.d, z7.d
	mov	z5.d, d2
	mov	z4.d, z8.d
	mov	z2.d, z0.d
	fmul	z4.d, p0/m, z4.d, z5.d
	mov	z1.d, d6
	frinta	z3.d, p0/m, z8.d
	fadd	z2.d, p0/m, z2.d, z4.d
	fmul	z8.d, p0/m, z8.d, z1.d
	fcvtzs	z1.s, p0/m, z3.d
	mov	z3.d, z2.d
	mov	z5.d, z2.d
	fsub	z3.d, p0/m, z3.d, z0.d
	fsub	z5.d, p0/m, z5.d, z3.d
	fsub	z4.d, p0/m, z4.d, z3.d
	mov	z3.d, z2.d
	fadd	z3.d, p0/m, z3.d, z8.d
	fsub	z2.d, p0/m, z2.d, z3.d
	fsub	z0.d, p0/m, z0.d, z5.d
	fadd	z0.d, p0/m, z0.d, z4.d
	fadd	z2.d, p0/m, z2.d, z8.d
	fadd	z2.d, p0/m, z2.d, z0.d
.LBB5_2:
	adrp	x8, .LCPI5_18
	ldr	d0, [x8, :lo12:.LCPI5_18]
	adrp	x8, .LCPI5_19
	ldr	d4, [x8, :lo12:.LCPI5_19]
	adrp	x8, .LCPI5_20
	ldr	d5, [x8, :lo12:.LCPI5_20]
	adrp	x8, .LCPI5_21
	ldr	d6, [x8, :lo12:.LCPI5_21]
	adrp	x8, .LCPI5_22
	ldr	d7, [x8, :lo12:.LCPI5_22]
	adrp	x8, .LCPI5_23
	ldr	d8, [x8, :lo12:.LCPI5_23]
	adrp	x8, .LCPI5_24
	ldr	d10, [x8, :lo12:.LCPI5_24]
	mov	z9.d, z3.d
	mov	z0.d, d0
	mov	z4.d, d4
	fmul	z9.d, p0/m, z9.d, z9.d
	mov	z5.d, d5
	adrp	x8, .LCPI5_25
	fmad	z4.d, p0/m, z9.d, z0.d
	mov	z6.d, d6
	mov	z7.d, d7
	mov	z8.d, d8
	mov	z0.d, d10
	ldr	d10, [x8, :lo12:.LCPI5_25]
	fmad	z4.d, p0/m, z9.d, z5.d
	fmad	z4.d, p0/m, z9.d, z6.d
	fmad	z4.d, p0/m, z9.d, z7.d
	fmad	z4.d, p0/m, z9.d, z8.d
	mov	z6.d, d10
	fmad	z4.d, p0/m, z9.d, z0.d
	mov	z7.d, z6.d
	fmul	z4.d, p0/m, z4.d, z9.d
	fadd	z7.d, p0/m, z7.d, z4.d
	fsub	z6.d, p0/m, z6.d, z7.d
	mov	z0.d, z7.d
	fadd	z6.d, p0/m, z6.d, z4.d
	mov	z4.d, z7.d
	fmul	z0.d, p0/m, z0.d, z9.d
	fnmsb	z4.d, p0/m, z9.d, z0.d
	mov	z5.d, z3.d
	fmad	z6.d, p0/m, z9.d, z4.d
	mov	z4.d, z3.d
	fnmsb	z4.d, p0/m, z4.d, z9.d
	fadd	z5.d, p0/m, z5.d, z5.d
	fmad	z5.d, p0/m, z2.d, z4.d
	fmov	z8.d, #1.00000000
	adrp	x8, .LCPI5_4
	fmad	z7.d, p0/m, z5.d, z6.d
	mov	z6.s, #2                // =0x2
	ldr	d5, [x8, :lo12:.LCPI5_4]
	and	z1.s, p0/m, z1.s, z6.s
	mov	z6.d, z8.d
	fadd	z6.d, p0/m, z6.d, z0.d
	fsub	z8.d, p0/m, z8.d, z6.d
	fadd	z8.d, p0/m, z8.d, z0.d
	mov	z4.d, z3.d
	cmpeq	p1.s, p0/z, z1.s, #0
	mov	z1.d, d5
	fadd	z8.d, p0/m, z8.d, z7.d
	fmul	z4.d, p0/m, z4.d, z8.d
	movprfx	z0.d, p1/z, z1.d
	and	z0.d, p1/m, z0.d, z1.d
	ldr	z8, [sp, #6, mul vl]
	ldr	z9, [sp, #5, mul vl]
	ldr	z10, [sp, #4, mul vl]
	ldr	z11, [sp, #3, mul vl]
	ldr	z12, [sp, #2, mul vl]
	ldr	z13, [sp, #1, mul vl]
	ldr	z14, [sp]
	fmad	z2.d, p0/m, z6.d, z4.d
	fmad	z3.d, p0/m, z6.d, z2.d
	eor	z0.s, p0/m, z0.s, z3.s
	addvl	sp, sp, #7
	ret
.LBB5_3:
	adrp	x9, .LCPI5_0
	ldr	d2, [x9, :lo12:.LCPI5_0]
	mov	z2.d, d2
	fcmgt	p2.d, p0/z, z2.d, z1.d
	cntp	x9, p1, p2.d
	cmp	x9, x8
	b.ne	.LBB5_5
// BB#4:
	adrp	x8, .LCPI5_9
	ldr	d1, [x8, :lo12:.LCPI5_9]
	adrp	x8, .LCPI5_10
	ldr	d2, [x8, :lo12:.LCPI5_10]
	adrp	x8, .LCPI5_11
	mov	z3.d, d1
	ldr	d1, [x8, :lo12:.LCPI5_11]
	adrp	x8, .LCPI5_12
	mov	z5.d, d2
	ldr	d2, [x8, :lo12:.LCPI5_12]
	adrp	x8, .LCPI5_13
	ldr	d4, [x8, :lo12:.LCPI5_13]
	adrp	x8, .LCPI5_14
	ldr	d6, [x8, :lo12:.LCPI5_14]
	mov	z9.d, z0.d
	fmad	z9.d, p0/m, z5.d, z3.d
	mov	z1.d, d1
	mov	z2.d, d2
	mov	z7.d, d4
	mov	z4.d, d6
	mov	z6.d, z0.d
	frintz	z9.d, p0/m, z9.d
	adrp	x8, .LCPI5_15
	fmov	z8.d, #-0.50000000
	fmul	z6.d, p0/m, z6.d, z1.d
	mov	z1.d, z9.d
	ldr	d10, [x8, :lo12:.LCPI5_15]
	adrp	x8, .LCPI5_16
	fmul	z9.d, p0/m, z9.d, z7.d
	fmad	z1.d, p0/m, z2.d, z8.d
	ldr	d11, [x8, :lo12:.LCPI5_16]
	mov	z2.d, z9.d
	fadd	z6.d, p0/m, z6.d, z1.d
	fmad	z2.d, p0/m, z4.d, z0.d
	frinta	z0.d, p0/m, z6.d
	fcvtzs	z1.s, p0/m, z0.d
	mov	z3.s, #1                // =0x1
	adrp	x8, .LCPI5_17
	add	z1.s, p0/m, z1.s, z1.s
	mov	z10.d, d10
	mov	z5.d, d11
	ldr	d11, [x8, :lo12:.LCPI5_17]
	add	z1.s, p0/m, z1.s, z3.s
	scvtf	z0.d, p0/m, z1.s
	mov	z3.d, z0.d
	mov	z8.d, z9.d
	fmul	z3.d, p0/m, z3.d, z4.d
	mov	z4.d, z2.d
	mov	z7.d, z9.d
	fmul	z8.d, p0/m, z8.d, z5.d
	mov	z6.d, z0.d
	fadd	z9.d, p0/m, z9.d, z0.d
	fmul	z0.d, p0/m, z0.d, z5.d
	mov	z5.d, d11
	fadd	z4.d, p0/m, z4.d, z3.d
	fmul	z9.d, p0/m, z9.d, z5.d
	mov	z5.d, z4.d
	fmul	z7.d, p0/m, z7.d, z10.d
	fmul	z6.d, p0/m, z6.d, z10.d
	mov	z10.d, z4.d
	fsub	z5.d, p0/m, z5.d, z2.d
	fsub	z10.d, p0/m, z10.d, z5.d
	fsub	z3.d, p0/m, z3.d, z5.d
	mov	z5.d, z4.d
	fadd	z5.d, p0/m, z5.d, z7.d
	fsub	z2.d, p0/m, z2.d, z10.d
	mov	z10.d, z5.d
	fadd	z2.d, p0/m, z2.d, z3.d
	mov	z3.d, z5.d
	fsub	z10.d, p0/m, z10.d, z4.d
	fsub	z3.d, p0/m, z3.d, z10.d
	fsub	z7.d, p0/m, z7.d, z10.d
	mov	z10.d, z5.d
	fadd	z10.d, p0/m, z10.d, z6.d
	fsub	z4.d, p0/m, z4.d, z3.d
	mov	z11.d, z10.d
	mov	z3.d, z10.d
	fadd	z4.d, p0/m, z4.d, z7.d
	fadd	z11.d, p0/m, z11.d, z8.d
	mov	z7.d, z10.d
	fsub	z3.d, p0/m, z3.d, z5.d
	fadd	z4.d, p0/m, z4.d, z2.d
	mov	z2.d, z11.d
	fsub	z7.d, p0/m, z7.d, z3.d
	fsub	z6.d, p0/m, z6.d, z3.d
	mov	z3.d, z11.d
	fsub	z2.d, p0/m, z2.d, z10.d
	fsub	z5.d, p0/m, z5.d, z7.d
	fsub	z3.d, p0/m, z3.d, z2.d
	fsub	z8.d, p0/m, z8.d, z2.d
	mov	z2.d, z11.d
	fadd	z5.d, p0/m, z5.d, z6.d
	fadd	z2.d, p0/m, z2.d, z0.d
	fadd	z5.d, p0/m, z5.d, z4.d
	mov	z4.d, z2.d
	mov	z6.d, z2.d
	fsub	z4.d, p0/m, z4.d, z11.d
	fsub	z10.d, p0/m, z10.d, z3.d
	mov	z3.d, z2.d
	fsub	z6.d, p0/m, z6.d, z4.d
	fadd	z10.d, p0/m, z10.d, z8.d
	fadd	z3.d, p0/m, z3.d, z9.d
	fsub	z0.d, p0/m, z0.d, z4.d
	fsub	z11.d, p0/m, z11.d, z6.d
	fsub	z2.d, p0/m, z2.d, z3.d
	fadd	z10.d, p0/m, z10.d, z5.d
	fadd	z11.d, p0/m, z11.d, z0.d
	fadd	z11.d, p0/m, z11.d, z10.d
	fadd	z2.d, p0/m, z2.d, z9.d
	fadd	z2.d, p0/m, z2.d, z11.d
	b	.LBB5_2
.LBB5_5:
	mov	z2.d, z0.d
	orr	w8, wzr, #0x7ff
	adrp	x9, .LCPI5_3
	lsr	z2.d, p0/m, z2.d, #32
	ldr	d5, [x9, :lo12:.LCPI5_3]
	orr	w9, wzr, #0x3ff
	mov	z4.s, w8
	lsr	z2.s, p0/m, z2.s, #20
	mov	z13.s, w9
	and	z2.s, p0/m, z2.s, z4.s
	mov	z3.s, #55               // =0x37
	sub	z2.s, p0/m, z2.s, z13.s
	sub	z2.s, p0/m, z2.s, z3.s
	adrp	x8, .LCPI5_7
	mov	z3.d, z2.d
	ldr	d6, [x8, :lo12:.LCPI5_7]
	asr	z3.s, p0/m, z3.s, #31
	bic	z2.s, p0/m, z2.s, z3.s
	adrp	x8, rempitabdp
	add	z2.s, p0/m, z2.s, z2.s
	add	x8, x8, :lo12:rempitabdp
	add	z2.s, p0/m, z2.s, z2.s
	mov	z5.d, d5
	mov	z6.d, d6
	ld1d	{z3.d}, p0/z, [x8, z2.d, lsl #3]
	adrp	x9, .LCPI5_8
	ldr	d14, [x9, :lo12:.LCPI5_8]
	add	x9, x8, #8              // =8
	mov	z7.d, z0.d
	ld1d	{z4.d}, p0/z, [x9, z2.d, lsl #3]
	mov	z8.d, z0.d
	add	x9, x8, #16             // =16
	fmul	z7.d, p0/m, z7.d, z3.d
	fmov	z9.d, #4.00000000
	ld1d	{z13.d}, p0/z, [x9, z2.d, lsl #3]
	fnmsb	z8.d, p0/m, z3.d, z7.d
	mov	z3.d, z7.d
	mov	z11.d, z0.d
	fmul	z3.d, p0/m, z3.d, z9.d
	fmov	z10.d, #0.25000000
	mov	z12.d, z0.d
	add	x8, x8, #24             // =24
	fcmeq	p2.d, p0/z, z1.d, z6.d
	mov	z6.d, d14
	fmul	z11.d, p0/m, z11.d, z4.d
	frinta	z3.d, p0/m, z3.d
	fcmgt	p1.d, p0/z, z5.d, z1.d
	fcmgt	p3.d, p0/z, z1.d, z6.d
	ld1d	{z1.d}, p0/z, [x8, z2.d, lsl #3]
	fnmsb	z12.d, p0/m, z4.d, z11.d
	mov	z4.d, z3.d
	fmul	z3.d, p0/m, z3.d, z10.d
	mov	z2.d, z13.d
	frinta	z6.d, p0/m, z7.d
	fsub	z7.d, p0/m, z7.d, z3.d
	fmul	z2.d, p0/m, z2.d, z0.d
	mov	z3.d, z7.d
	fnmsb	z13.d, p0/m, z0.d, z2.d
	fadd	z3.d, p0/m, z3.d, z8.d
	fmad	z1.d, p0/m, z0.d, z13.d
	mov	z13.d, z3.d
	fsub	z7.d, p0/m, z7.d, z3.d
	fadd	z13.d, p0/m, z13.d, z11.d
	fadd	z7.d, p0/m, z7.d, z8.d
	mov	z8.d, z13.d
	fadd	z7.d, p0/m, z7.d, z12.d
	mov	z12.d, z13.d
	fsub	z8.d, p0/m, z8.d, z3.d
	fsub	z12.d, p0/m, z12.d, z8.d
	fsub	z11.d, p0/m, z11.d, z8.d
	mov	z8.d, z13.d
	fmul	z8.d, p0/m, z8.d, z9.d
	frinta	z8.d, p0/m, z8.d
	fsub	z3.d, p0/m, z3.d, z12.d
	mov	z12.d, z8.d
	fmul	z8.d, p0/m, z8.d, z10.d
	fadd	z3.d, p0/m, z3.d, z11.d
	frinta	z11.d, p0/m, z13.d
	fsub	z13.d, p0/m, z13.d, z8.d
	fadd	z3.d, p0/m, z3.d, z7.d
	mov	z7.d, z13.d
	fadd	z7.d, p0/m, z7.d, z3.d
	mov	z8.d, z7.d
	adrp	x9, .LCPI5_1
	fsub	z13.d, p0/m, z13.d, z7.d
	fadd	z8.d, p0/m, z8.d, z2.d
	ldr	d14, [x9, :lo12:.LCPI5_1]
	fadd	z13.d, p0/m, z13.d, z3.d
	mov	z3.d, z8.d
	fadd	z13.d, p0/m, z13.d, z1.d
	mov	z1.d, z8.d
	fsub	z3.d, p0/m, z3.d, z7.d
	fsub	z1.d, p0/m, z1.d, z3.d
	fsub	z2.d, p0/m, z2.d, z3.d
	fsub	z7.d, p0/m, z7.d, z1.d
	adrp	x8, .LCPI5_2
	mov	z1.d, d14
	fadd	z7.d, p0/m, z7.d, z2.d
	ldr	d14, [x8, :lo12:.LCPI5_2]
	mov	z2.d, z8.d
	fadd	z7.d, p0/m, z7.d, z13.d
	fadd	z2.d, p0/m, z2.d, z7.d
	mov	z13.d, z2.d
	adrp	x8, .LCPI5_4
	fmul	z6.d, p0/m, z6.d, z9.d
	fmul	z13.d, p0/m, z13.d, z1.d
	fsub	z4.d, p0/m, z4.d, z6.d
	mov	z6.d, d14
	ldr	d14, [x8, :lo12:.LCPI5_4]
	fmul	z11.d, p0/m, z11.d, z9.d
	adrp	x8, .LCPI5_5
	sel	z0.d, p1, z0.d, z13.d
	fsub	z12.d, p0/m, z12.d, z11.d
	ldr	d11, [x8, :lo12:.LCPI5_5]
	fsub	z8.d, p0/m, z8.d, z2.d
	mov	z10.s, #7               // =0x7
	mov	z3.s, #8                // =0x8
	bic	p2.b, p0/z, p3.b, p2.b
	fcmgt	p3.d, p0/z, z0.d, #0.0
	fadd	z8.d, p0/m, z8.d, z7.d
	mov	z7.d, z2.d
	mov	z5.d, #0                // =0x0
	sel	z3.s, p3, z3.s, z10.s
	fmov	z10.d, #-1.00000000
	fcvtzs	z4.s, p0/m, z4.d
	fcvtzs	z12.s, p0/m, z12.d
	fnmsb	z7.d, p0/m, z1.d, z13.d
	mov	z10.d, p3/m, z5.d
	mov	z9.d, d14
	add	z4.s, p0/m, z4.s, z12.s
	adrp	x8, .LCPI5_6
	fmad	z8.d, p0/m, z1.d, z7.d
	mov	z7.s, #1                // =0x1
	mov	z11.d, d11
	ldr	d12, [x8, :lo12:.LCPI5_6]
	mov	z1.d, z4.d
	and	z4.s, p0/m, z4.s, z7.s
	fmad	z2.d, p0/m, z6.d, z8.d
	and	z10.s, p0/m, z10.s, z9.s
	mov	z2.d, p1/m, z5.d
	cmpeq	p1.s, p0/z, z4.s, #0
	mov	z4.d, z0.d
	eor	z11.s, p0/m, z11.s, z10.s
	mov	z7.s, #3                // =0x3
	fadd	z4.d, p0/m, z4.d, z11.d
	and	z1.s, p0/m, z1.s, z7.s
	mov	z6.d, z4.d
	sel	z7.d, p1, z4.d, z0.d
	fsub	z4.d, p0/m, z4.d, z0.d
	mov	z12.d, d12
	add	z1.s, p0/m, z1.s, z1.s
	fsub	z6.d, p0/m, z6.d, z4.d
	add	z1.s, p0/m, z1.s, z3.s
	eor	z12.s, p0/m, z12.s, z10.s
	mov	z3.d, z2.d
	fsub	z11.d, p0/m, z11.d, z4.d
	fsub	z0.d, p0/m, z0.d, z6.d
	fadd	z3.d, p0/m, z3.d, z12.d
	fadd	z0.d, p0/m, z0.d, z11.d
	fadd	z0.d, p0/m, z0.d, z3.d
	mov	z8.d, z7.d
	sel	z0.d, p1, z0.d, z2.d
	fadd	z8.d, p0/m, z8.d, z0.d
	fsub	z7.d, p0/m, z7.d, z8.d
	fadd	z7.d, p0/m, z7.d, z0.d
	asr	z1.s, p0/m, z1.s, #1
	sel	z3.d, p2, z5.d, z8.d
	sel	z2.d, p2, z5.d, z7.d
	b	.LBB5_2
.Lfunc_end5:
	.size	xcos_u1, .Lfunc_end5-xcos_u1
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3               // -- Begin function xsincos
.LCPI6_0:
	.xword	4816244402031689728     // double 1.0E+14
.LCPI6_1:
	.xword	4618760256179416344     // double 6.2831853071795862
.LCPI6_2:
	.xword	4373459396149402631     // double 2.4492935982947064E-16
.LCPI6_3:
	.xword	4604480259023595110     // double 0.69999999999999996
.LCPI6_4:
	.xword	9080133147627747248     // double 1.0000000000000001E+299
.LCPI6_5:
	.xword	9218868437227405312     // double +Inf
.LCPI6_6:
	.xword	-1                      // double NaN
.LCPI6_7:
	.xword	4495822989627607171     // double 3.7945495388959729E-8
.LCPI6_8:
	.xword	4715268809856909312     // double 16777216
.LCPI6_9:
	.xword	4603909380684499075     // double 0.63661977236758138
.LCPI6_10:
	.xword	-4613618980001677312    // double -1.5707963109016418
.LCPI6_11:
	.xword	-4732983366498910208    // double -1.5893254712295857E-8
.LCPI6_12:
	.xword	-4858919840011780096    // double -6.1232339320535943E-17
.LCPI6_13:
	.xword	-4978550304178490294    // double -6.3683171635109499E-25
.LCPI6_14:
	.xword	-4613618979930100456    // double -1.5707963267948966
.LCPI6_15:
	.xword	-4858919839960114169    // double -6.123233995736766E-17
.LCPI6_16:
	.xword	-4730215700193937704    // double -2.5050694350253979E-8
.LCPI6_17:
	.xword	4460208659418237803     // double 1.5893830728322895E-10
.LCPI6_18:
	.xword	4523617212858019484     // double 2.7557313177684636E-6
.LCPI6_19:
	.xword	-4671919876305694870    // double -1.9841269827891177E-4
.LCPI6_20:
	.xword	4575957461383573813     // double 0.0083333333333191848
.LCPI6_21:
	.xword	-4628199217061079742    // double -0.16666666666666613
.LCPI6_22:
	.xword	-9223372036854775808    // double -0
.LCPI6_23:
	.xword	4477121875918495493     // double 2.0875747120704006E-9
.LCPI6_24:
	.xword	-4780293954337916722    // double -1.1361535023909744E-11
.LCPI6_25:
	.xword	-4714566979968516452    // double -2.7557314402884755E-7
.LCPI6_26:
	.xword	4537941361668190245     // double 2.4801587289000185E-5
.LCPI6_27:
	.xword	-4659324094485803882    // double -0.0013888888888871401
.LCPI6_28:
	.xword	4586165620538955077     // double 0.041666666666666553
	.text
	.globl	xsincos
	.p2align	2
	.type	xsincos,@function
xsincos:                                // @xsincos
	.cfi_startproc
// BB#0:
	addvl	sp, sp, #-8
	str	z8, [sp, #7, mul vl]
	str	z9, [sp, #6, mul vl]
	str	z10, [sp, #5, mul vl]
	str	z11, [sp, #4, mul vl]
	str	z12, [sp, #3, mul vl]
	str	z13, [sp, #2, mul vl]
	str	z14, [sp, #1, mul vl]
	str	z15, [sp]
.Lcfi35:                                // cfa = SP + 0 + VG * 64
	.cfi_escape 0x0f, 0x0e, 0x11, 0xc0, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi36:                                // cfi(Z8) = SP + 0 + VG * 56
	.cfi_escape 0x10, 0x68, 0x0d, 0x11, 0x38, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi37:                                // cfi(Z9) = SP + 0 + VG * 48
	.cfi_escape 0x10, 0x69, 0x0d, 0x11, 0x30, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi38:                                // cfi(Z10) = SP + 0 + VG * 40
	.cfi_escape 0x10, 0x6a, 0x0d, 0x11, 0x28, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi39:                                // cfi(Z11) = SP + 0 + VG * 32
	.cfi_escape 0x10, 0x6b, 0x0d, 0x11, 0x20, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi40:                                // cfi(Z12) = SP + 0 + VG * 24
	.cfi_escape 0x10, 0x6c, 0x0d, 0x11, 0x18, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi41:                                // cfi(Z13) = SP + 0 + VG * 16
	.cfi_escape 0x10, 0x6d, 0x0d, 0x11, 0x10, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi42:                                // cfi(Z14) = SP + 0 + VG * 8
	.cfi_escape 0x10, 0x6e, 0x0d, 0x11, 0x08, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi43:                                // cfi(Z15) = SP + 0 + VG * 0
	.cfi_escape 0x10, 0x6f, 0x06, 0x11, 0x00, 0x92, 0x1f, 0x00, 0x22
	ptrue	p0.b
	fmov	z2.d, #15.00000000
	fabs	z1.d, p0/m, z0.d
	ptrue	p1.d
	fcmgt	p2.d, p0/z, z2.d, z1.d
	cntp	x9, p1, p2.d
	cntd	x8
	cmp	x9, x8
	b.ne	.LBB6_3
// BB#1:
	adrp	x8, .LCPI6_9
	ldr	d1, [x8, :lo12:.LCPI6_9]
	adrp	x8, .LCPI6_14
	ldr	d2, [x8, :lo12:.LCPI6_14]
	adrp	x8, .LCPI6_15
	mov	z1.d, d1
	mov	z3.d, z0.d
	ldr	d4, [x8, :lo12:.LCPI6_15]
	fmul	z3.d, p0/m, z3.d, z1.d
	frinta	z3.d, p0/m, z3.d
	mov	z2.d, d2
	mov	z5.d, z3.d
	fmad	z5.d, p0/m, z2.d, z0.d
	frinta	z1.d, p0/m, z3.d
	mov	z2.d, d4
	fcvtzs	z1.s, p0/m, z1.d
	fmad	z3.d, p0/m, z2.d, z5.d
.LBB6_2:
	adrp	x8, .LCPI6_22
	ldr	d7, [x8, :lo12:.LCPI6_22]
	adrp	x8, .LCPI6_16
	ldr	d8, [x8, :lo12:.LCPI6_16]
	adrp	x8, .LCPI6_17
	ldr	d9, [x8, :lo12:.LCPI6_17]
	adrp	x8, .LCPI6_23
	ldr	d10, [x8, :lo12:.LCPI6_23]
	adrp	x8, .LCPI6_18
	ptrue	p1.b
	mov	z4.s, #1                // =0x1
	mov	z2.s, #2                // =0x2
	mov	z6.d, z1.d
	ldr	d11, [x8, :lo12:.LCPI6_18]
	adrp	x8, .LCPI6_24
	mov	z5.d, z1.d
	and	z6.s, p1/m, z6.s, z2.s
	add	z1.s, p1/m, z1.s, z4.s
	ldr	d12, [x8, :lo12:.LCPI6_24]
	cmpeq	p2.s, p1/z, z6.s, #2
	and	z1.s, p1/m, z1.s, z2.s
	mov	z6.d, d7
	movprfx	z2.d, p2/z, z6.d
	and	z2.d, p2/m, z2.d, z6.d
	cmpeq	p2.s, p1/z, z1.s, #2
	mov	z7.d, z3.d
	movprfx	z1.d, p2/z, z6.d
	and	z1.d, p2/m, z1.d, z6.d
	mov	z8.d, d8
	mov	z9.d, d9
	adrp	x8, .LCPI6_25
	fmul	z7.d, p0/m, z7.d, z7.d
	mov	z10.d, d10
	fmad	z9.d, p0/m, z7.d, z8.d
	mov	z8.d, d12
	ldr	d12, [x8, :lo12:.LCPI6_25]
	adrp	x8, .LCPI6_19
	fmad	z8.d, p0/m, z7.d, z10.d
	mov	z10.d, d11
	ldr	d11, [x8, :lo12:.LCPI6_19]
	adrp	x8, .LCPI6_26
	fmad	z9.d, p0/m, z7.d, z10.d
	mov	z10.d, d12
	ldr	d12, [x8, :lo12:.LCPI6_26]
	adrp	x8, .LCPI6_20
	fmad	z8.d, p0/m, z7.d, z10.d
	mov	z10.d, d11
	ldr	d11, [x8, :lo12:.LCPI6_20]
	adrp	x8, .LCPI6_27
	fmad	z9.d, p0/m, z7.d, z10.d
	mov	z10.d, d12
	ldr	d12, [x8, :lo12:.LCPI6_27]
	adrp	x8, .LCPI6_21
	fmad	z8.d, p0/m, z7.d, z10.d
	mov	z10.d, d11
	ldr	d11, [x8, :lo12:.LCPI6_21]
	adrp	x8, .LCPI6_28
	fmad	z9.d, p0/m, z7.d, z10.d
	mov	z10.d, d12
	ldr	d12, [x8, :lo12:.LCPI6_28]
	fmad	z8.d, p0/m, z7.d, z10.d
	mov	z10.d, d11
	fmad	z9.d, p0/m, z7.d, z10.d
	mov	z10.d, d12
	fmad	z8.d, p0/m, z7.d, z10.d
	fmov	z10.d, #-0.50000000
	fmad	z8.d, p0/m, z7.d, z10.d
	fmov	z10.d, #1.00000000
	fmul	z9.d, p0/m, z9.d, z7.d
	fmad	z7.d, p0/m, z8.d, z10.d
	and	z5.s, p1/m, z5.s, z4.s
	fmad	z9.d, p0/m, z3.d, z3.d
	cmpeq	p0.d, p0/z, z0.d, z6.d
	sel	z0.d, p0, z6.d, z9.d
	cmpeq	p0.s, p1/z, z5.s, #0
	ldr	z8, [sp, #7, mul vl]
	ldr	z9, [sp, #6, mul vl]
	ldr	z10, [sp, #5, mul vl]
	ldr	z11, [sp, #4, mul vl]
	ldr	z12, [sp, #3, mul vl]
	ldr	z13, [sp, #2, mul vl]
	ldr	z14, [sp, #1, mul vl]
	ldr	z15, [sp]
	sel	z3.d, p0, z0.d, z7.d
	mov	z0.d, p0/m, z7.d
	eor	z2.s, p1/m, z2.s, z3.s
	eor	z1.s, p1/m, z1.s, z0.s
	mov	z0.d, z2.d
	addvl	sp, sp, #8
	ret
.LBB6_3:
	adrp	x9, .LCPI6_0
	ldr	d2, [x9, :lo12:.LCPI6_0]
	mov	z2.d, d2
	fcmgt	p2.d, p0/z, z2.d, z1.d
	cntp	x9, p1, p2.d
	cmp	x9, x8
	b.ne	.LBB6_5
// BB#4:
	adrp	x8, .LCPI6_7
	ldr	d1, [x8, :lo12:.LCPI6_7]
	adrp	x8, .LCPI6_8
	ldr	d2, [x8, :lo12:.LCPI6_8]
	adrp	x8, .LCPI6_9
	ldr	d3, [x8, :lo12:.LCPI6_9]
	adrp	x8, .LCPI6_10
	ldr	d4, [x8, :lo12:.LCPI6_10]
	adrp	x8, .LCPI6_11
	mov	z1.d, d1
	ldr	d5, [x8, :lo12:.LCPI6_11]
	mov	z6.d, z0.d
	mov	z2.d, d2
	mov	z3.d, d3
	mov	z7.d, z0.d
	fmul	z6.d, p0/m, z6.d, z1.d
	fmul	z7.d, p0/m, z7.d, z3.d
	frintz	z3.d, p0/m, z6.d
	adrp	x8, .LCPI6_12
	fmul	z3.d, p0/m, z3.d, z2.d
	mov	z4.d, d4
	mov	z1.d, d5
	ldr	d5, [x8, :lo12:.LCPI6_12]
	fsub	z7.d, p0/m, z7.d, z3.d
	mov	z2.d, z3.d
	frinta	z6.d, p0/m, z7.d
	fmad	z2.d, p0/m, z4.d, z0.d
	mov	z7.d, z6.d
	fmad	z7.d, p0/m, z4.d, z2.d
	mov	z4.d, z3.d
	adrp	x8, .LCPI6_13
	mov	z2.d, d5
	fmad	z4.d, p0/m, z1.d, z7.d
	mov	z5.d, z6.d
	fmad	z5.d, p0/m, z1.d, z4.d
	ldr	d4, [x8, :lo12:.LCPI6_13]
	mov	z7.d, z3.d
	fmad	z7.d, p0/m, z2.d, z5.d
	frinta	z1.d, p0/m, z6.d
	fadd	z3.d, p0/m, z3.d, z6.d
	fmad	z6.d, p0/m, z2.d, z7.d
	mov	z2.d, d4
	fcvtzs	z1.s, p0/m, z1.d
	fmad	z3.d, p0/m, z2.d, z6.d
	b	.LBB6_2
.LBB6_5:
	mov	z2.d, z0.d
	orr	w9, wzr, #0x7ff
	lsr	z2.d, p0/m, z2.d, #32
	orr	w8, wzr, #0x3ff
	mov	z4.s, w9
	lsr	z2.s, p0/m, z2.s, #20
	mov	z12.s, w8
	and	z2.s, p0/m, z2.s, z4.s
	mov	z3.s, #55               // =0x37
	sub	z2.s, p0/m, z2.s, z12.s
	sub	z2.s, p0/m, z2.s, z3.s
	adrp	x9, .LCPI6_1
	mov	z3.d, z2.d
	ldr	d5, [x9, :lo12:.LCPI6_1]
	asr	z3.s, p0/m, z3.s, #31
	bic	z2.s, p0/m, z2.s, z3.s
	adrp	x9, rempitabdp
	add	z2.s, p0/m, z2.s, z2.s
	add	x9, x9, :lo12:rempitabdp
	add	z2.s, p0/m, z2.s, z2.s
	mov	z5.d, d5
	ld1d	{z3.d}, p0/z, [x9, z2.d, lsl #3]
	adrp	x8, .LCPI6_2
	ldr	d13, [x8, :lo12:.LCPI6_2]
	add	x8, x9, #8              // =8
	mov	z6.d, z0.d
	ld1d	{z4.d}, p0/z, [x8, z2.d, lsl #3]
	mov	z7.d, z0.d
	add	x8, x9, #16             // =16
	fmul	z6.d, p0/m, z6.d, z3.d
	fmov	z8.d, #4.00000000
	ld1d	{z12.d}, p0/z, [x8, z2.d, lsl #3]
	fnmsb	z7.d, p0/m, z3.d, z6.d
	mov	z3.d, z6.d
	mov	z10.d, z0.d
	fmul	z3.d, p0/m, z3.d, z8.d
	fmov	z9.d, #0.25000000
	mov	z11.d, z0.d
	add	x9, x9, #24             // =24
	fmul	z10.d, p0/m, z10.d, z4.d
	frinta	z3.d, p0/m, z3.d
	ld1d	{z2.d}, p0/z, [x9, z2.d, lsl #3]
	fnmsb	z11.d, p0/m, z4.d, z10.d
	mov	z4.d, z3.d
	fmul	z3.d, p0/m, z3.d, z9.d
	mov	z14.d, z12.d
	frinta	z15.d, p0/m, z6.d
	fsub	z6.d, p0/m, z6.d, z3.d
	fmul	z14.d, p0/m, z14.d, z0.d
	mov	z3.d, z6.d
	fnmsb	z12.d, p0/m, z0.d, z14.d
	fadd	z3.d, p0/m, z3.d, z7.d
	fmad	z2.d, p0/m, z0.d, z12.d
	mov	z12.d, z3.d
	fsub	z6.d, p0/m, z6.d, z3.d
	fadd	z12.d, p0/m, z12.d, z10.d
	fadd	z6.d, p0/m, z6.d, z7.d
	mov	z7.d, z12.d
	fadd	z6.d, p0/m, z6.d, z11.d
	mov	z11.d, z12.d
	fsub	z7.d, p0/m, z7.d, z3.d
	fsub	z11.d, p0/m, z11.d, z7.d
	fsub	z10.d, p0/m, z10.d, z7.d
	mov	z7.d, z12.d
	fmul	z7.d, p0/m, z7.d, z8.d
	frinta	z7.d, p0/m, z7.d
	fsub	z3.d, p0/m, z3.d, z11.d
	mov	z11.d, z7.d
	fmul	z7.d, p0/m, z7.d, z9.d
	fadd	z3.d, p0/m, z3.d, z10.d
	frinta	z10.d, p0/m, z12.d
	fsub	z12.d, p0/m, z12.d, z7.d
	fadd	z3.d, p0/m, z3.d, z6.d
	mov	z6.d, z12.d
	fadd	z6.d, p0/m, z6.d, z3.d
	mov	z7.d, z6.d
	fsub	z12.d, p0/m, z12.d, z6.d
	fadd	z7.d, p0/m, z7.d, z14.d
	adrp	x8, .LCPI6_3
	fadd	z12.d, p0/m, z12.d, z3.d
	mov	z3.d, z7.d
	mov	z9.d, d13
	ldr	d13, [x8, :lo12:.LCPI6_3]
	fadd	z12.d, p0/m, z12.d, z2.d
	mov	z2.d, z7.d
	fsub	z3.d, p0/m, z3.d, z6.d
	fsub	z2.d, p0/m, z2.d, z3.d
	fsub	z14.d, p0/m, z14.d, z3.d
	fsub	z6.d, p0/m, z6.d, z2.d
	fadd	z6.d, p0/m, z6.d, z14.d
	mov	z2.d, d13
	mov	z13.d, z7.d
	fadd	z6.d, p0/m, z6.d, z12.d
	fadd	z13.d, p0/m, z13.d, z6.d
	adrp	x8, .LCPI6_4
	fsub	z7.d, p0/m, z7.d, z13.d
	mov	z12.d, z13.d
	ldr	d3, [x8, :lo12:.LCPI6_4]
	fadd	z7.d, p0/m, z7.d, z6.d
	mov	z6.d, z13.d
	fmul	z12.d, p0/m, z12.d, z5.d
	fnmsb	z6.d, p0/m, z5.d, z12.d
	adrp	x8, .LCPI6_5
	fmad	z7.d, p0/m, z5.d, z6.d
	ldr	d5, [x8, :lo12:.LCPI6_5]
	adrp	x8, .LCPI6_6
	fcmgt	p1.d, p0/z, z2.d, z1.d
	ldr	d2, [x8, :lo12:.LCPI6_6]
	mov	z3.d, d3
	fmad	z13.d, p0/m, z9.d, z7.d
	mov	z6.d, #0                // =0x0
	fcmgt	p2.d, p0/z, z1.d, z3.d
	sel	z3.d, p1, z0.d, z12.d
	sel	z7.d, p1, z6.d, z13.d
	fmul	z15.d, p0/m, z15.d, z8.d
	fmul	z10.d, p0/m, z10.d, z8.d
	mov	z5.d, d5
	fsub	z4.d, p0/m, z4.d, z15.d
	fsub	z11.d, p0/m, z11.d, z10.d
	fadd	z3.d, p0/m, z3.d, z7.d
	fcmeq	p1.d, p0/z, z1.d, z5.d
	fcvtzs	z1.s, p0/m, z4.d
	fcvtzs	z4.s, p0/m, z11.d
	mov	z3.d, p2/m, z6.d
	mov	z2.d, d2
	add	z1.s, p0/m, z1.s, z4.s
	mov	z3.d, p1/m, z2.d
	b	.LBB6_2
.Lfunc_end6:
	.size	xsincos, .Lfunc_end6-xsincos
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3               // -- Begin function xsincos_u1
.LCPI7_0:
	.xword	4816244402031689728     // double 1.0E+14
.LCPI7_1:
	.xword	4618760256179416344     // double 6.2831853071795862
.LCPI7_2:
	.xword	4373459396149402631     // double 2.4492935982947064E-16
.LCPI7_3:
	.xword	4604480259023595110     // double 0.69999999999999996
.LCPI7_4:
	.xword	9080133147627747248     // double 1.0000000000000001E+299
.LCPI7_5:
	.xword	9218868437227405312     // double +Inf
.LCPI7_6:
	.xword	-1                      // double NaN
.LCPI7_7:
	.xword	4495822989627607171     // double 3.7945495388959729E-8
.LCPI7_8:
	.xword	4715268809856909312     // double 16777216
.LCPI7_9:
	.xword	4603909380684499075     // double 0.63661977236758138
.LCPI7_10:
	.xword	-4613618980001677312    // double -1.5707963109016418
.LCPI7_11:
	.xword	-4732983366498910208    // double -1.5893254712295857E-8
.LCPI7_12:
	.xword	-4858919840011780096    // double -6.1232339320535943E-17
.LCPI7_13:
	.xword	-4978550304178490294    // double -6.3683171635109499E-25
.LCPI7_14:
	.xword	-4613618979930100456    // double -1.5707963267948966
.LCPI7_15:
	.xword	-4858919839960114169    // double -6.123233995736766E-17
.LCPI7_16:
	.xword	-4730215700193937704    // double -2.5050694350253979E-8
.LCPI7_17:
	.xword	4460208659418237803     // double 1.5893830728322895E-10
.LCPI7_18:
	.xword	4523617212858019484     // double 2.7557313177684636E-6
.LCPI7_19:
	.xword	-4671919876305694870    // double -1.9841269827891177E-4
.LCPI7_20:
	.xword	4575957461383573813     // double 0.0083333333333191848
.LCPI7_21:
	.xword	-4628199217061079742    // double -0.16666666666666613
.LCPI7_22:
	.xword	-9223372036854775808    // double -0
.LCPI7_23:
	.xword	4477121875918495493     // double 2.0875747120704006E-9
.LCPI7_24:
	.xword	-4780293954337916722    // double -1.1361535023909744E-11
.LCPI7_25:
	.xword	-4714566979968516452    // double -2.7557314402884755E-7
.LCPI7_26:
	.xword	4537941361668190245     // double 2.4801587289000185E-5
.LCPI7_27:
	.xword	-4659324094485803882    // double -0.0013888888888871401
.LCPI7_28:
	.xword	4586165620538955077     // double 0.041666666666666553
	.text
	.globl	xsincos_u1
	.p2align	2
	.type	xsincos_u1,@function
xsincos_u1:                             // @xsincos_u1
	.cfi_startproc
// BB#0:
	addvl	sp, sp, #-7
	str	z8, [sp, #6, mul vl]
	str	z9, [sp, #5, mul vl]
	str	z10, [sp, #4, mul vl]
	str	z11, [sp, #3, mul vl]
	str	z12, [sp, #2, mul vl]
	str	z13, [sp, #1, mul vl]
	str	z14, [sp]
.Lcfi44:                                // cfa = SP + 0 + VG * 56
	.cfi_escape 0x0f, 0x0d, 0x11, 0x38, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi45:                                // cfi(Z8) = SP + 0 + VG * 48
	.cfi_escape 0x10, 0x68, 0x0d, 0x11, 0x30, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi46:                                // cfi(Z9) = SP + 0 + VG * 40
	.cfi_escape 0x10, 0x69, 0x0d, 0x11, 0x28, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi47:                                // cfi(Z10) = SP + 0 + VG * 32
	.cfi_escape 0x10, 0x6a, 0x0d, 0x11, 0x20, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi48:                                // cfi(Z11) = SP + 0 + VG * 24
	.cfi_escape 0x10, 0x6b, 0x0d, 0x11, 0x18, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi49:                                // cfi(Z12) = SP + 0 + VG * 16
	.cfi_escape 0x10, 0x6c, 0x0d, 0x11, 0x10, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi50:                                // cfi(Z13) = SP + 0 + VG * 8
	.cfi_escape 0x10, 0x6d, 0x0d, 0x11, 0x08, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi51:                                // cfi(Z14) = SP + 0 + VG * 0
	.cfi_escape 0x10, 0x6e, 0x06, 0x11, 0x00, 0x92, 0x1f, 0x00, 0x22
	ptrue	p0.b
	fmov	z2.d, #15.00000000
	fabs	z1.d, p0/m, z0.d
	ptrue	p1.d
	fcmgt	p2.d, p0/z, z2.d, z1.d
	cntp	x9, p1, p2.d
	cntd	x8
	cmp	x9, x8
	b.ne	.LBB7_3
// BB#1:
	adrp	x8, .LCPI7_9
	ldr	d1, [x8, :lo12:.LCPI7_9]
	adrp	x8, .LCPI7_14
	ldr	d2, [x8, :lo12:.LCPI7_14]
	adrp	x8, .LCPI7_15
	mov	z1.d, d1
	mov	z3.d, z0.d
	ldr	d4, [x8, :lo12:.LCPI7_15]
	fmul	z3.d, p0/m, z3.d, z1.d
	frinta	z5.d, p0/m, z3.d
	mov	z2.d, d2
	mov	z3.d, z5.d
	fmad	z3.d, p0/m, z2.d, z0.d
	mov	z2.d, d4
	frinta	z1.d, p0/m, z5.d
	fmul	z5.d, p0/m, z5.d, z2.d
	mov	z4.d, z3.d
	fadd	z4.d, p0/m, z4.d, z5.d
	fsub	z3.d, p0/m, z3.d, z4.d
	fcvtzs	z1.s, p0/m, z1.d
	fadd	z3.d, p0/m, z3.d, z5.d
.LBB7_2:
	adrp	x8, .LCPI7_22
	ldr	d8, [x8, :lo12:.LCPI7_22]
	adrp	x8, .LCPI7_16
	ptrue	p1.b
	mov	z2.s, #2                // =0x2
	mov	z7.d, z1.d
	ldr	d10, [x8, :lo12:.LCPI7_16]
	adrp	x8, .LCPI7_17
	mov	z5.s, #1                // =0x1
	and	z7.s, p1/m, z7.s, z2.s
	ldr	d11, [x8, :lo12:.LCPI7_17]
	mov	z6.d, z1.d
	add	z1.s, p1/m, z1.s, z5.s
	cmpeq	p2.s, p1/z, z7.s, #2
	mov	z7.d, d8
	mov	z8.d, z4.d
	and	z1.s, p1/m, z1.s, z2.s
	fmul	z8.d, p0/m, z8.d, z3.d
	movprfx	z2.d, p2/z, z7.d
	and	z2.d, p2/m, z2.d, z7.d
	cmpeq	p2.s, p1/z, z1.s, #2
	mov	z9.d, z4.d
	fadd	z8.d, p0/m, z8.d, z8.d
	movprfx	z1.d, p2/z, z7.d
	and	z1.d, p2/m, z1.d, z7.d
	adrp	x8, .LCPI7_18
	fmad	z9.d, p0/m, z9.d, z8.d
	mov	z8.d, d10
	mov	z10.d, d11
	fmad	z10.d, p0/m, z9.d, z8.d
	ldr	d8, [x8, :lo12:.LCPI7_18]
	adrp	x8, .LCPI7_19
	ldr	d11, [x8, :lo12:.LCPI7_19]
	adrp	x8, .LCPI7_20
	cmpeq	p2.d, p0/z, z0.d, z7.d
	mov	z0.d, d8
	ldr	d8, [x8, :lo12:.LCPI7_20]
	adrp	x8, .LCPI7_21
	fmad	z10.d, p0/m, z9.d, z0.d
	mov	z0.d, d11
	ldr	d11, [x8, :lo12:.LCPI7_21]
	fmad	z10.d, p0/m, z9.d, z0.d
	mov	z0.d, d8
	fmad	z10.d, p0/m, z9.d, z0.d
	mov	z0.d, d11
	fmad	z10.d, p0/m, z9.d, z0.d
	mov	z0.d, z9.d
	fmul	z0.d, p0/m, z0.d, z4.d
	fmul	z10.d, p0/m, z10.d, z0.d
	mov	z0.d, z4.d
	fadd	z0.d, p0/m, z0.d, z10.d
	fsub	z4.d, p0/m, z4.d, z0.d
	fadd	z4.d, p0/m, z4.d, z10.d
	adrp	x8, .LCPI7_23
	fadd	z4.d, p0/m, z4.d, z3.d
	ldr	d3, [x8, :lo12:.LCPI7_23]
	adrp	x8, .LCPI7_24
	fadd	z0.d, p0/m, z0.d, z4.d
	ldr	d4, [x8, :lo12:.LCPI7_24]
	adrp	x8, .LCPI7_25
	mov	z0.d, p2/m, z7.d
	ldr	d7, [x8, :lo12:.LCPI7_25]
	adrp	x8, .LCPI7_26
	and	z6.s, p1/m, z6.s, z5.s
	ldr	d5, [x8, :lo12:.LCPI7_26]
	mov	z3.d, d3
	mov	z4.d, d4
	adrp	x8, .LCPI7_27
	fmad	z4.d, p0/m, z9.d, z3.d
	mov	z3.d, d7
	ldr	d7, [x8, :lo12:.LCPI7_27]
	adrp	x8, .LCPI7_28
	fmad	z4.d, p0/m, z9.d, z3.d
	mov	z3.d, d5
	ldr	d5, [x8, :lo12:.LCPI7_28]
	fmad	z4.d, p0/m, z9.d, z3.d
	mov	z3.d, d7
	fmad	z4.d, p0/m, z9.d, z3.d
	mov	z5.d, d5
	fmov	z3.d, #-0.50000000
	fmad	z4.d, p0/m, z9.d, z5.d
	fmad	z4.d, p0/m, z9.d, z3.d
	mov	z3.d, z9.d
	fmov	z5.d, #1.00000000
	fmul	z3.d, p0/m, z3.d, z4.d
	fnmsb	z9.d, p0/m, z4.d, z3.d
	mov	z4.d, z5.d
	fadd	z4.d, p0/m, z4.d, z3.d
	fsub	z5.d, p0/m, z5.d, z4.d
	fadd	z5.d, p0/m, z5.d, z3.d
	fadd	z5.d, p0/m, z5.d, z9.d
	fadd	z4.d, p0/m, z4.d, z5.d
	cmpeq	p0.s, p1/z, z6.s, #0
	ldr	z8, [sp, #6, mul vl]
	ldr	z9, [sp, #5, mul vl]
	ldr	z10, [sp, #4, mul vl]
	ldr	z11, [sp, #3, mul vl]
	ldr	z12, [sp, #2, mul vl]
	ldr	z13, [sp, #1, mul vl]
	ldr	z14, [sp]
	sel	z3.d, p0, z0.d, z4.d
	mov	z0.d, p0/m, z4.d
	eor	z2.s, p1/m, z2.s, z3.s
	eor	z1.s, p1/m, z1.s, z0.s
	mov	z0.d, z2.d
	addvl	sp, sp, #7
	ret
.LBB7_3:
	adrp	x9, .LCPI7_0
	ldr	d2, [x9, :lo12:.LCPI7_0]
	mov	z2.d, d2
	fcmgt	p2.d, p0/z, z2.d, z1.d
	cntp	x9, p1, p2.d
	cmp	x9, x8
	b.ne	.LBB7_5
// BB#4:
	adrp	x8, .LCPI7_7
	ldr	d1, [x8, :lo12:.LCPI7_7]
	adrp	x8, .LCPI7_8
	ldr	d2, [x8, :lo12:.LCPI7_8]
	adrp	x8, .LCPI7_9
	ldr	d3, [x8, :lo12:.LCPI7_9]
	adrp	x8, .LCPI7_10
	mov	z1.d, d1
	mov	z7.d, z0.d
	ldr	d4, [x8, :lo12:.LCPI7_10]
	fmul	z7.d, p0/m, z7.d, z1.d
	mov	z2.d, d2
	mov	z3.d, d3
	mov	z8.d, z0.d
	frintz	z7.d, p0/m, z7.d
	adrp	x8, .LCPI7_11
	fmul	z8.d, p0/m, z8.d, z3.d
	fmul	z7.d, p0/m, z7.d, z2.d
	ldr	d5, [x8, :lo12:.LCPI7_11]
	adrp	x8, .LCPI7_12
	fsub	z8.d, p0/m, z8.d, z7.d
	ldr	d6, [x8, :lo12:.LCPI7_12]
	mov	z4.d, d4
	adrp	x8, .LCPI7_13
	mov	z2.d, z7.d
	frinta	z8.d, p0/m, z8.d
	ldr	d9, [x8, :lo12:.LCPI7_13]
	mov	z11.d, z8.d
	fmad	z2.d, p0/m, z4.d, z0.d
	fmul	z11.d, p0/m, z11.d, z4.d
	mov	z4.d, z2.d
	mov	z5.d, d5
	mov	z1.d, z7.d
	mov	z12.d, z8.d
	fadd	z4.d, p0/m, z4.d, z11.d
	mov	z6.d, d6
	mov	z10.d, z7.d
	fmul	z1.d, p0/m, z1.d, z5.d
	fmul	z12.d, p0/m, z12.d, z5.d
	mov	z5.d, z4.d
	fmul	z10.d, p0/m, z10.d, z6.d
	frinta	z3.d, p0/m, z8.d
	fadd	z7.d, p0/m, z7.d, z8.d
	fmul	z8.d, p0/m, z8.d, z6.d
	mov	z6.d, d9
	fadd	z5.d, p0/m, z5.d, z1.d
	fmul	z7.d, p0/m, z7.d, z6.d
	mov	z6.d, z5.d
	mov	z9.d, z5.d
	fsub	z6.d, p0/m, z6.d, z4.d
	fsub	z9.d, p0/m, z9.d, z6.d
	fsub	z2.d, p0/m, z2.d, z4.d
	fsub	z1.d, p0/m, z1.d, z6.d
	mov	z6.d, z5.d
	fsub	z4.d, p0/m, z4.d, z9.d
	fadd	z2.d, p0/m, z2.d, z11.d
	fadd	z6.d, p0/m, z6.d, z12.d
	fadd	z4.d, p0/m, z4.d, z1.d
	fadd	z4.d, p0/m, z4.d, z2.d
	mov	z2.d, z6.d
	mov	z9.d, z6.d
	fadd	z2.d, p0/m, z2.d, z10.d
	mov	z11.d, z6.d
	fsub	z9.d, p0/m, z9.d, z5.d
	fcvtzs	z1.s, p0/m, z3.d
	mov	z3.d, z2.d
	fsub	z11.d, p0/m, z11.d, z9.d
	fsub	z12.d, p0/m, z12.d, z9.d
	mov	z9.d, z2.d
	fsub	z3.d, p0/m, z3.d, z6.d
	fsub	z9.d, p0/m, z9.d, z3.d
	fsub	z10.d, p0/m, z10.d, z3.d
	mov	z3.d, z2.d
	fadd	z3.d, p0/m, z3.d, z8.d
	fsub	z5.d, p0/m, z5.d, z11.d
	mov	z11.d, z3.d
	fadd	z5.d, p0/m, z5.d, z12.d
	fsub	z6.d, p0/m, z6.d, z9.d
	mov	z9.d, z3.d
	fsub	z11.d, p0/m, z11.d, z2.d
	fadd	z5.d, p0/m, z5.d, z4.d
	mov	z4.d, z3.d
	fsub	z9.d, p0/m, z9.d, z11.d
	fadd	z6.d, p0/m, z6.d, z10.d
	fadd	z4.d, p0/m, z4.d, z7.d
	fsub	z8.d, p0/m, z8.d, z11.d
	fsub	z2.d, p0/m, z2.d, z9.d
	fsub	z3.d, p0/m, z3.d, z4.d
	fadd	z6.d, p0/m, z6.d, z5.d
	fadd	z2.d, p0/m, z2.d, z8.d
	fadd	z2.d, p0/m, z2.d, z6.d
	fadd	z3.d, p0/m, z3.d, z7.d
	fadd	z3.d, p0/m, z3.d, z2.d
	b	.LBB7_2
.LBB7_5:
	mov	z2.d, z0.d
	orr	w8, wzr, #0x7ff
	adrp	x9, .LCPI7_3
	lsr	z2.d, p0/m, z2.d, #32
	ldr	d3, [x9, :lo12:.LCPI7_3]
	orr	w9, wzr, #0x3ff
	mov	z5.s, w8
	lsr	z2.s, p0/m, z2.s, #20
	mov	z13.s, w9
	and	z2.s, p0/m, z2.s, z5.s
	mov	z4.s, #55               // =0x37
	sub	z2.s, p0/m, z2.s, z13.s
	sub	z2.s, p0/m, z2.s, z4.s
	adrp	x8, .LCPI7_4
	mov	z4.d, z2.d
	ldr	d6, [x8, :lo12:.LCPI7_4]
	asr	z4.s, p0/m, z4.s, #31
	bic	z2.s, p0/m, z2.s, z4.s
	adrp	x8, rempitabdp
	add	z2.s, p0/m, z2.s, z2.s
	add	x8, x8, :lo12:rempitabdp
	add	z2.s, p0/m, z2.s, z2.s
	mov	z3.d, d3
	mov	z6.d, d6
	ld1d	{z4.d}, p0/z, [x8, z2.d, lsl #3]
	adrp	x9, .LCPI7_1
	ldr	d14, [x9, :lo12:.LCPI7_1]
	add	x9, x8, #8              // =8
	mov	z7.d, z0.d
	ld1d	{z5.d}, p0/z, [x9, z2.d, lsl #3]
	mov	z8.d, z0.d
	add	x9, x8, #16             // =16
	fmul	z7.d, p0/m, z7.d, z4.d
	fmov	z9.d, #4.00000000
	ld1d	{z13.d}, p0/z, [x9, z2.d, lsl #3]
	fnmsb	z8.d, p0/m, z4.d, z7.d
	mov	z4.d, z7.d
	mov	z11.d, z0.d
	fmul	z4.d, p0/m, z4.d, z9.d
	fmov	z10.d, #0.25000000
	mov	z12.d, z0.d
	add	x8, x8, #24             // =24
	fmul	z11.d, p0/m, z11.d, z5.d
	frinta	z4.d, p0/m, z4.d
	ld1d	{z2.d}, p0/z, [x8, z2.d, lsl #3]
	fnmsb	z12.d, p0/m, z5.d, z11.d
	mov	z5.d, z4.d
	fmul	z4.d, p0/m, z4.d, z10.d
	fcmgt	p3.d, p0/z, z3.d, z1.d
	fcmgt	p2.d, p0/z, z1.d, z6.d
	mov	z3.d, z13.d
	frinta	z6.d, p0/m, z7.d
	fsub	z7.d, p0/m, z7.d, z4.d
	fmul	z3.d, p0/m, z3.d, z0.d
	mov	z4.d, z7.d
	fnmsb	z13.d, p0/m, z0.d, z3.d
	fadd	z4.d, p0/m, z4.d, z8.d
	fmad	z2.d, p0/m, z0.d, z13.d
	mov	z13.d, z4.d
	fsub	z7.d, p0/m, z7.d, z4.d
	fadd	z13.d, p0/m, z13.d, z11.d
	fadd	z7.d, p0/m, z7.d, z8.d
	mov	z8.d, z13.d
	fadd	z7.d, p0/m, z7.d, z12.d
	mov	z12.d, z13.d
	fsub	z8.d, p0/m, z8.d, z4.d
	fsub	z12.d, p0/m, z12.d, z8.d
	fsub	z11.d, p0/m, z11.d, z8.d
	mov	z8.d, z13.d
	fmul	z8.d, p0/m, z8.d, z9.d
	frinta	z8.d, p0/m, z8.d
	fsub	z4.d, p0/m, z4.d, z12.d
	mov	z12.d, z8.d
	fmul	z8.d, p0/m, z8.d, z10.d
	fadd	z4.d, p0/m, z4.d, z11.d
	frinta	z11.d, p0/m, z13.d
	fsub	z13.d, p0/m, z13.d, z8.d
	fadd	z4.d, p0/m, z4.d, z7.d
	mov	z7.d, z13.d
	fadd	z7.d, p0/m, z7.d, z4.d
	mov	z8.d, z7.d
	fsub	z13.d, p0/m, z13.d, z7.d
	fadd	z8.d, p0/m, z8.d, z3.d
	fadd	z13.d, p0/m, z13.d, z4.d
	mov	z4.d, z8.d
	fadd	z13.d, p0/m, z13.d, z2.d
	mov	z2.d, z8.d
	fsub	z4.d, p0/m, z4.d, z7.d
	fsub	z2.d, p0/m, z2.d, z4.d
	adrp	x8, .LCPI7_5
	fsub	z3.d, p0/m, z3.d, z4.d
	fsub	z7.d, p0/m, z7.d, z2.d
	mov	z10.d, d14
	ldr	d14, [x8, :lo12:.LCPI7_5]
	fadd	z7.d, p0/m, z7.d, z3.d
	mov	z2.d, z8.d
	fadd	z7.d, p0/m, z7.d, z13.d
	fadd	z2.d, p0/m, z2.d, z7.d
	mov	z3.d, z2.d
	adrp	x9, .LCPI7_2
	mov	z4.d, d14
	fmul	z3.d, p0/m, z3.d, z10.d
	adrp	x8, .LCPI7_6
	ldr	d14, [x9, :lo12:.LCPI7_2]
	orr	p1.b, p1/z, p2.b, p3.b
	sel	z13.d, p3, z0.d, z3.d
	fcmeq	p3.d, p0/z, z1.d, z4.d
	ldr	d1, [x8, :lo12:.LCPI7_6]
	fmul	z6.d, p0/m, z6.d, z9.d
	fmul	z11.d, p0/m, z11.d, z9.d
	fsub	z5.d, p0/m, z5.d, z6.d
	fsub	z12.d, p0/m, z12.d, z11.d
	mov	z4.d, d14
	mov	z9.d, d1
	fcvtzs	z1.s, p0/m, z5.d
	fcvtzs	z5.s, p0/m, z12.d
	add	z1.s, p0/m, z1.s, z5.s
	fsub	z8.d, p0/m, z8.d, z2.d
	mov	z5.d, z2.d
	fadd	z8.d, p0/m, z8.d, z7.d
	fnmsb	z5.d, p0/m, z10.d, z3.d
	fmad	z8.d, p0/m, z10.d, z5.d
	mov	z6.d, #0                // =0x0
	fmad	z2.d, p0/m, z4.d, z8.d
	sel	z3.d, p2, z6.d, z13.d
	mov	z2.d, p1/m, z6.d
	sel	z4.d, p3, z9.d, z3.d
	sel	z3.d, p3, z9.d, z2.d
	b	.LBB7_2
.Lfunc_end7:
	.size	xsincos_u1, .Lfunc_end7-xsincos_u1
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3               // -- Begin function xsincospi_u05
.LCPI8_0:
	.xword	4440143510975015736     // double 6.9482183058017946E-12
.LCPI8_1:
	.xword	-4821442551509016299    // double -2.024611207851824E-14
.LCPI8_2:
	.xword	-4747303679008710624    // double -1.7572474995285318E-9
.LCPI8_3:
	.xword	4509518862318466248     // double 3.1336168896686839E-7
.LCPI8_4:
	.xword	-4682849517070797703    // double -3.6576204182161552E-5
.LCPI8_5:
	.xword	4567888881436175070     // double 0.0024903945701927185
.LCPI8_6:
	.xword	-4632889288853963181    // double -0.080745512188280785
.LCPI8_7:
	.xword	4346167154459017216     // double 3.618524750670371E-18
.LCPI8_8:
	.xword	4605249457297304856     // double 0.78539816339744828
.LCPI8_9:
	.xword	4359950632224817152     // double 3.06287113727155E-17
.LCPI8_10:
	.xword	-9223372036854775808    // double -0
.LCPI8_11:
	.xword	-4802123692345199488    // double -3.897962260629328E-13
.LCPI8_12:
	.xword	4382541452445283595     // double 9.9448038762684377E-16
.LCPI8_13:
	.xword	4458455022030039826     // double 1.1501158253999604E-10
.LCPI8_14:
	.xword	-4730348477982289555    // double -2.4611369501044697E-8
.LCPI8_15:
	.xword	4525589105766150571     // double 3.5908604485905275E-6
.LCPI8_16:
	.xword	-4668722924302319624    // double -3.2599188692738991E-4
.LCPI8_17:
	.xword	4580226925013457604     // double 0.015854344243815502
.LCPI8_18:
	.xword	-4885473209836634112    // double -1.0469327228063152E-18
.LCPI8_19:
	.xword	-4624144323598989858    // double -0.30842513753404244
.LCPI8_20:
	.xword	-4866544017652842496    // double -1.9569849213363355E-17
.LCPI8_21:
	.xword	4732664617111650304     // double 2.5E+8
.LCPI8_22:
	.xword	9218868437227405312     // double +Inf
.LCPI8_23:
	.xword	-1                      // double NaN
	.text
	.globl	xsincospi_u05
	.p2align	2
	.type	xsincospi_u05,@function
xsincospi_u05:                          // @xsincospi_u05
	.cfi_startproc
// BB#0:
	addvl	sp, sp, #-10
	str	z8, [sp, #9, mul vl]
	str	z9, [sp, #8, mul vl]
	str	z10, [sp, #7, mul vl]
	str	z11, [sp, #6, mul vl]
	str	z12, [sp, #5, mul vl]
	str	z13, [sp, #4, mul vl]
	str	z14, [sp, #3, mul vl]
	str	z15, [sp, #2, mul vl]
	str	z16, [sp, #1, mul vl]
	str	z17, [sp]
.Lcfi52:                                // cfa = SP + 0 + VG * 80
	.cfi_escape 0x0f, 0x0e, 0x11, 0xd0, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi53:                                // cfi(Z8) = SP + 0 + VG * 72
	.cfi_escape 0x10, 0x68, 0x0e, 0x11, 0xc8, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi54:                                // cfi(Z9) = SP + 0 + VG * 64
	.cfi_escape 0x10, 0x69, 0x0e, 0x11, 0xc0, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi55:                                // cfi(Z10) = SP + 0 + VG * 56
	.cfi_escape 0x10, 0x6a, 0x0d, 0x11, 0x38, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi56:                                // cfi(Z11) = SP + 0 + VG * 48
	.cfi_escape 0x10, 0x6b, 0x0d, 0x11, 0x30, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi57:                                // cfi(Z12) = SP + 0 + VG * 40
	.cfi_escape 0x10, 0x6c, 0x0d, 0x11, 0x28, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi58:                                // cfi(Z13) = SP + 0 + VG * 32
	.cfi_escape 0x10, 0x6d, 0x0d, 0x11, 0x20, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi59:                                // cfi(Z14) = SP + 0 + VG * 24
	.cfi_escape 0x10, 0x6e, 0x0d, 0x11, 0x18, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi60:                                // cfi(Z15) = SP + 0 + VG * 16
	.cfi_escape 0x10, 0x6f, 0x0d, 0x11, 0x10, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi61:                                // cfi(Z16) = SP + 0 + VG * 8
	.cfi_escape 0x10, 0x70, 0x0d, 0x11, 0x08, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi62:                                // cfi(Z17) = SP + 0 + VG * 0
	.cfi_escape 0x10, 0x71, 0x06, 0x11, 0x00, 0x92, 0x1f, 0x00, 0x22
	ptrue	p0.b
	fmov	z1.d, #4.00000000
	mov	z7.d, z0.d
	fmul	z7.d, p0/m, z7.d, z1.d
	adrp	x8, .LCPI8_10
	fcvtzs	z1.s, p0/m, z7.d
	ldr	d4, [x8, :lo12:.LCPI8_10]
	mov	z8.d, z1.d
	mov	z2.s, #1                // =0x1
	lsr	z8.s, p0/m, z8.s, #31
	eor	z8.s, p0/m, z8.s, z2.s
	mov	z3.s, #-2               // =0xfffffffffffffffe
	add	z1.s, p0/m, z1.s, z8.s
	mov	z4.d, d4
	and	z1.s, p0/m, z1.s, z3.s
	fabs	z6.d, p0/m, z0.d
	cmpeq	p1.d, p0/z, z0.d, z4.d
	mov	z0.s, #4                // =0x4
	mov	z8.d, z1.d
	and	z8.s, p0/m, z8.s, z0.s
	adrp	x8, .LCPI8_0
	cmpeq	p2.s, p0/z, z8.s, #4
	ldr	d8, [x8, :lo12:.LCPI8_0]
	adrp	x8, .LCPI8_1
	ldr	d9, [x8, :lo12:.LCPI8_1]
	adrp	x8, .LCPI8_2
	ldr	d10, [x8, :lo12:.LCPI8_2]
	adrp	x8, .LCPI8_3
	ldr	d11, [x8, :lo12:.LCPI8_3]
	adrp	x8, .LCPI8_4
	ldr	d12, [x8, :lo12:.LCPI8_4]
	adrp	x8, .LCPI8_5
	ldr	d13, [x8, :lo12:.LCPI8_5]
	adrp	x8, .LCPI8_11
	ldr	d14, [x8, :lo12:.LCPI8_11]
	adrp	x8, .LCPI8_12
	mov	z5.s, #2                // =0x2
	ldr	d15, [x8, :lo12:.LCPI8_12]
	adrp	x8, .LCPI8_13
	scvtf	z3.d, p0/m, z1.s
	mov	z2.d, z1.d
	add	z1.s, p0/m, z1.s, z5.s
	ldr	d16, [x8, :lo12:.LCPI8_13]
	adrp	x8, .LCPI8_14
	and	z1.s, p0/m, z1.s, z0.s
	ldr	d17, [x8, :lo12:.LCPI8_14]
	fsub	z7.d, p0/m, z7.d, z3.d
	movprfx	z0.d, p2/z, z4.d
	and	z0.d, p2/m, z0.d, z4.d
	cmpeq	p2.s, p0/z, z1.s, #4
	mov	z3.d, z7.d
	movprfx	z1.d, p2/z, z4.d
	and	z1.d, p2/m, z1.d, z4.d
	mov	z8.d, d8
	mov	z9.d, d9
	adrp	x8, .LCPI8_15
	fmul	z3.d, p0/m, z3.d, z3.d
	mov	z10.d, d10
	mov	z11.d, d11
	mov	z12.d, d12
	mov	z13.d, d13
	mov	z14.d, d14
	mov	z15.d, d15
	fmad	z9.d, p0/m, z3.d, z8.d
	mov	z8.d, d16
	ldr	d16, [x8, :lo12:.LCPI8_15]
	adrp	x8, .LCPI8_16
	fmad	z15.d, p0/m, z3.d, z14.d
	mov	z14.d, d17
	ldr	d17, [x8, :lo12:.LCPI8_16]
	adrp	x8, .LCPI8_17
	fmad	z15.d, p0/m, z3.d, z8.d
	fmad	z9.d, p0/m, z3.d, z10.d
	mov	z10.d, d16
	ldr	d16, [x8, :lo12:.LCPI8_17]
	fmad	z15.d, p0/m, z3.d, z14.d
	mov	z8.d, d17
	fmad	z15.d, p0/m, z3.d, z10.d
	fmad	z9.d, p0/m, z3.d, z11.d
	fmad	z15.d, p0/m, z3.d, z8.d
	fmad	z9.d, p0/m, z3.d, z12.d
	fmul	z15.d, p0/m, z15.d, z3.d
	mov	z11.d, d16
	fmad	z9.d, p0/m, z3.d, z13.d
	mov	z13.d, z15.d
	mov	z14.d, z7.d
	mov	z12.d, z3.d
	fadd	z13.d, p0/m, z13.d, z11.d
	adrp	x8, .LCPI8_18
	fnmsb	z14.d, p0/m, z14.d, z3.d
	mov	z10.d, z3.d
	fmul	z12.d, p0/m, z12.d, z13.d
	ldr	d17, [x8, :lo12:.LCPI8_18]
	adrp	x8, .LCPI8_19
	mov	z8.d, z14.d
	fnmsb	z10.d, p0/m, z13.d, z12.d
	ldr	d16, [x8, :lo12:.LCPI8_19]
	fmad	z8.d, p0/m, z13.d, z10.d
	mov	z10.d, z13.d
	fsub	z13.d, p0/m, z13.d, z15.d
	fsub	z10.d, p0/m, z10.d, z13.d
	fsub	z11.d, p0/m, z11.d, z13.d
	fsub	z15.d, p0/m, z15.d, z10.d
	adrp	x8, .LCPI8_6
	mov	z13.d, d17
	fadd	z15.d, p0/m, z15.d, z11.d
	ldr	d17, [x8, :lo12:.LCPI8_6]
	adrp	x8, .LCPI8_20
	mov	z10.d, d16
	fadd	z15.d, p0/m, z15.d, z13.d
	mov	z13.d, z12.d
	ldr	d16, [x8, :lo12:.LCPI8_20]
	mov	z11.d, z3.d
	fadd	z13.d, p0/m, z13.d, z10.d
	fmad	z11.d, p0/m, z15.d, z8.d
	mov	z8.d, z13.d
	mov	z15.d, z13.d
	fsub	z8.d, p0/m, z8.d, z12.d
	fsub	z15.d, p0/m, z15.d, z8.d
	fsub	z10.d, p0/m, z10.d, z8.d
	fsub	z12.d, p0/m, z12.d, z15.d
	mov	z8.d, d17
	mov	z15.d, d16
	fadd	z12.d, p0/m, z12.d, z10.d
	fadd	z11.d, p0/m, z11.d, z15.d
	mov	z15.d, z13.d
	fadd	z12.d, p0/m, z12.d, z11.d
	mov	z11.d, z13.d
	fmul	z15.d, p0/m, z15.d, z3.d
	fnmsb	z11.d, p0/m, z3.d, z15.d
	fmad	z12.d, p0/m, z3.d, z11.d
	fmul	z9.d, p0/m, z9.d, z3.d
	fmad	z13.d, p0/m, z14.d, z12.d
	mov	z12.d, z9.d
	fadd	z12.d, p0/m, z12.d, z8.d
	mov	z10.d, z3.d
	mov	z11.d, z3.d
	fmul	z3.d, p0/m, z3.d, z12.d
	fnmsb	z10.d, p0/m, z12.d, z3.d
	fmad	z14.d, p0/m, z12.d, z10.d
	mov	z10.d, z12.d
	fsub	z12.d, p0/m, z12.d, z9.d
	adrp	x8, .LCPI8_7
	fsub	z10.d, p0/m, z10.d, z12.d
	fsub	z8.d, p0/m, z8.d, z12.d
	ldr	d12, [x8, :lo12:.LCPI8_7]
	adrp	x8, .LCPI8_8
	fsub	z9.d, p0/m, z9.d, z10.d
	ldr	d10, [x8, :lo12:.LCPI8_8]
	adrp	x8, .LCPI8_9
	mov	z12.d, d12
	fadd	z9.d, p0/m, z9.d, z8.d
	ldr	d8, [x8, :lo12:.LCPI8_9]
	mov	z10.d, d10
	fadd	z9.d, p0/m, z9.d, z12.d
	mov	z12.d, z3.d
	fadd	z12.d, p0/m, z12.d, z10.d
	fmad	z11.d, p0/m, z9.d, z14.d
	mov	z9.d, z12.d
	mov	z14.d, z12.d
	fsub	z9.d, p0/m, z9.d, z3.d
	fsub	z14.d, p0/m, z14.d, z9.d
	mov	z8.d, d8
	fsub	z10.d, p0/m, z10.d, z9.d
	fsub	z3.d, p0/m, z3.d, z14.d
	fadd	z11.d, p0/m, z11.d, z8.d
	mov	z8.d, z12.d
	fadd	z3.d, p0/m, z3.d, z10.d
	fmul	z8.d, p0/m, z8.d, z7.d
	fadd	z3.d, p0/m, z3.d, z11.d
	fnmsb	z12.d, p0/m, z7.d, z8.d
	fmad	z3.d, p0/m, z7.d, z12.d
	fadd	z8.d, p0/m, z8.d, z3.d
	mov	z3.d, z15.d
	and	z2.s, p0/m, z2.s, z5.s
	fadd	z3.d, p0/m, z3.d, #1.0
	adrp	x8, .LCPI8_21
	sel	z4.d, p1, z4.d, z8.d
	cmpeq	p1.s, p0/z, z2.s, #0
	mov	z2.d, z3.d
	fmov	z7.d, #1.00000000
	ldr	d9, [x8, :lo12:.LCPI8_21]
	mov	z8.d, z3.d
	fsub	z2.d, p0/m, z2.d, z15.d
	adrp	x8, .LCPI8_22
	mov	z5.d, z7.d
	fsub	z8.d, p0/m, z8.d, z2.d
	ldr	d10, [x8, :lo12:.LCPI8_22]
	fsub	z5.d, p0/m, z5.d, z2.d
	fsub	z15.d, p0/m, z15.d, z8.d
	adrp	x8, .LCPI8_23
	fadd	z15.d, p0/m, z15.d, z5.d
	mov	z2.d, d9
	ldr	d9, [x8, :lo12:.LCPI8_23]
	fadd	z15.d, p0/m, z15.d, z13.d
	fadd	z3.d, p0/m, z3.d, z15.d
	mov	z5.d, d10
	sel	z10.d, p1, z4.d, z3.d
	sel	z3.d, p1, z3.d, z4.d
	mov	z8.d, #0                // =0x0
	fcmgt	p1.d, p0/z, z6.d, z2.d
	eor	z0.s, p0/m, z0.s, z10.s
	eor	z1.s, p0/m, z1.s, z3.s
	mov	z9.d, d9
	fcmeq	p0.d, p0/z, z6.d, z5.d
	mov	z0.d, p1/m, z8.d
	mov	z1.d, p1/m, z7.d
	mov	z0.d, p0/m, z9.d
	mov	z1.d, p0/m, z9.d
	ldr	z8, [sp, #9, mul vl]
	ldr	z9, [sp, #8, mul vl]
	ldr	z10, [sp, #7, mul vl]
	ldr	z11, [sp, #6, mul vl]
	ldr	z12, [sp, #5, mul vl]
	ldr	z13, [sp, #4, mul vl]
	ldr	z14, [sp, #3, mul vl]
	ldr	z15, [sp, #2, mul vl]
	ldr	z16, [sp, #1, mul vl]
	ldr	z17, [sp]
	addvl	sp, sp, #10
	ret
.Lfunc_end8:
	.size	xsincospi_u05, .Lfunc_end8-xsincospi_u05
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3               // -- Begin function xsincospi_u35
.LCPI9_0:
	.xword	-4747304104236211787    // double -1.7571595645423102E-9
.LCPI9_1:
	.xword	4440059851716263276     // double 6.8806388947660601E-12
.LCPI9_2:
	.xword	4509518861256102252     // double 3.1336163272578673E-7
.LCPI9_3:
	.xword	-4682849517073494866    // double -3.6576204163884865E-5
.LCPI9_4:
	.xword	4567888881436168645     // double 0.0024903945701899321
.LCPI9_5:
	.xword	-4632889288853963197    // double -0.080745512188280563
.LCPI9_6:
	.xword	4605249457297304856     // double 0.78539816339744828
.LCPI9_7:
	.xword	4458454573761349581     // double 1.1500578880296814E-10
.LCPI9_8:
	.xword	-4802198604646545997    // double -3.8601412136837944E-13
.LCPI9_9:
	.xword	-4730348479363782905    // double -2.4611364930066636E-8
.LCPI9_10:
	.xword	4525589105761506098     // double 3.5908604466235167E-6
.LCPI9_11:
	.xword	-4668722924302327857    // double -3.2599188692694359E-4
.LCPI9_12:
	.xword	4580226925013457578     // double 0.015854344243815412
.LCPI9_13:
	.xword	-4624144323598989858    // double -0.30842513753404244
.LCPI9_14:
	.xword	-9223372036854775808    // double -0
.LCPI9_15:
	.xword	4732664617111650304     // double 2.5E+8
.LCPI9_16:
	.xword	9218868437227405312     // double +Inf
.LCPI9_17:
	.xword	-1                      // double NaN
	.text
	.globl	xsincospi_u35
	.p2align	2
	.type	xsincospi_u35,@function
xsincospi_u35:                          // @xsincospi_u35
	.cfi_startproc
// BB#0:
	addvl	sp, sp, #-2
	str	z8, [sp, #1, mul vl]
	str	z9, [sp]
.Lcfi63:                                // cfa = SP + 0 + VG * 16
	.cfi_escape 0x0f, 0x0d, 0x11, 0x10, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi64:                                // cfi(Z8) = SP + 0 + VG * 8
	.cfi_escape 0x10, 0x68, 0x0d, 0x11, 0x08, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi65:                                // cfi(Z9) = SP + 0 + VG * 0
	.cfi_escape 0x10, 0x69, 0x06, 0x11, 0x00, 0x92, 0x1f, 0x00, 0x22
	ptrue	p0.b
	fmov	z1.d, #4.00000000
	adrp	x8, .LCPI9_0
	fabs	z6.d, p0/m, z0.d
	fmul	z0.d, p0/m, z0.d, z1.d
	ldr	d5, [x8, :lo12:.LCPI9_0]
	adrp	x8, .LCPI9_1
	fcvtzs	z1.s, p0/m, z0.d
	ldr	d4, [x8, :lo12:.LCPI9_1]
	mov	z8.d, z1.d
	mov	z2.s, #1                // =0x1
	lsr	z8.s, p0/m, z8.s, #31
	adrp	x8, .LCPI9_7
	eor	z8.s, p0/m, z8.s, z2.s
	mov	z3.s, #-2               // =0xfffffffffffffffe
	ldr	d7, [x8, :lo12:.LCPI9_7]
	adrp	x8, .LCPI9_2
	add	z1.s, p0/m, z1.s, z8.s
	mov	z5.d, d5
	mov	z2.d, d4
	ldr	d4, [x8, :lo12:.LCPI9_2]
	adrp	x8, .LCPI9_8
	and	z1.s, p0/m, z1.s, z3.s
	ldr	d8, [x8, :lo12:.LCPI9_8]
	scvtf	z3.d, p0/m, z1.s
	fsub	z0.d, p0/m, z0.d, z3.d
	mov	z3.d, z0.d
	adrp	x8, .LCPI9_9
	fmul	z3.d, p0/m, z3.d, z3.d
	mov	z7.d, d7
	fmad	z2.d, p0/m, z3.d, z5.d
	mov	z5.d, d8
	ldr	d8, [x8, :lo12:.LCPI9_9]
	adrp	x8, .LCPI9_3
	fmad	z5.d, p0/m, z3.d, z7.d
	mov	z4.d, d4
	ldr	d7, [x8, :lo12:.LCPI9_3]
	adrp	x8, .LCPI9_10
	fmad	z2.d, p0/m, z3.d, z4.d
	mov	z4.d, d8
	ldr	d8, [x8, :lo12:.LCPI9_10]
	adrp	x8, .LCPI9_4
	fmad	z5.d, p0/m, z3.d, z4.d
	mov	z4.d, d7
	ldr	d7, [x8, :lo12:.LCPI9_4]
	adrp	x8, .LCPI9_11
	fmad	z2.d, p0/m, z3.d, z4.d
	mov	z4.d, d8
	ldr	d8, [x8, :lo12:.LCPI9_11]
	adrp	x8, .LCPI9_5
	fmad	z5.d, p0/m, z3.d, z4.d
	mov	z4.d, d7
	ldr	d7, [x8, :lo12:.LCPI9_5]
	adrp	x8, .LCPI9_12
	fmad	z2.d, p0/m, z3.d, z4.d
	mov	z4.d, d8
	ldr	d8, [x8, :lo12:.LCPI9_12]
	adrp	x8, .LCPI9_6
	fmad	z5.d, p0/m, z3.d, z4.d
	mov	z4.d, d7
	ldr	d7, [x8, :lo12:.LCPI9_6]
	adrp	x8, .LCPI9_13
	fmad	z2.d, p0/m, z3.d, z4.d
	mov	z4.d, d8
	ldr	d8, [x8, :lo12:.LCPI9_13]
	fmad	z5.d, p0/m, z3.d, z4.d
	mov	z4.d, d7
	fmad	z2.d, p0/m, z3.d, z4.d
	mov	z7.d, d8
	fmov	z4.d, #1.00000000
	fmad	z5.d, p0/m, z3.d, z7.d
	mov	z7.s, #2                // =0x2
	fmad	z5.d, p0/m, z3.d, z4.d
	mov	z3.d, z1.d
	mov	z4.d, z1.d
	add	z1.s, p0/m, z1.s, z7.s
	and	z3.s, p0/m, z3.s, z7.s
	mov	z7.s, #4                // =0x4
	adrp	x8, .LCPI9_14
	and	z4.s, p0/m, z4.s, z7.s
	and	z1.s, p0/m, z1.s, z7.s
	ldr	d7, [x8, :lo12:.LCPI9_14]
	adrp	x8, .LCPI9_15
	ldr	d8, [x8, :lo12:.LCPI9_15]
	adrp	x8, .LCPI9_16
	cmpeq	p1.s, p0/z, z3.s, #0
	fmul	z2.d, p0/m, z2.d, z0.d
	sel	z0.d, p1, z2.d, z5.d
	mov	z2.d, p1/m, z5.d
	mov	z5.d, d7
	ldr	d7, [x8, :lo12:.LCPI9_16]
	adrp	x8, .LCPI9_17
	cmpeq	p1.s, p0/z, z4.s, #4
	movprfx	z4.d, p1/z, z5.d
	and	z4.d, p1/m, z4.d, z5.d
	cmpeq	p1.s, p0/z, z1.s, #4
	mov	z1.d, d8
	ldr	d8, [x8, :lo12:.LCPI9_17]
	movprfx	z9.d, p1/z, z5.d
	and	z9.d, p1/m, z9.d, z5.d
	mov	z3.d, #0                // =0x0
	fcmgt	p1.d, p0/z, z6.d, z1.d
	mov	z1.d, d7
	eor	z9.s, p0/m, z9.s, z2.s
	mov	z5.d, d8
	eor	z4.s, p0/m, z4.s, z0.s
	fcmeq	p0.d, p0/z, z6.d, z1.d
	sel	z1.d, p1, z3.d, z9.d
	ldr	z8, [sp, #1, mul vl]
	ldr	z9, [sp]
	sel	z0.d, p1, z3.d, z4.d
	mov	z0.d, p0/m, z5.d
	mov	z1.d, p0/m, z5.d
	addvl	sp, sp, #2
	ret
.Lfunc_end9:
	.size	xsincospi_u35, .Lfunc_end9-xsincospi_u35
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3               // -- Begin function xmodf
.LCPI10_0:
	.xword	4467570830351532032     // double 4.6566128730773926E-10
.LCPI10_1:
	.xword	4746794007248502784     // double 2147483648
.LCPI10_2:
	.xword	4841369599423283200     // double 4503599627370496
.LCPI10_3:
	.xword	-9223372036854775808    // double -0
	.text
	.globl	xmodf
	.p2align	2
	.type	xmodf,@function
xmodf:                                  // @xmodf
	.cfi_startproc
// BB#0:
.Lcfi66:
	.cfi_def_cfa_offset 0
	adrp	x8, .LCPI10_2
	mov	z1.d, z0.d
	ldr	d0, [x8, :lo12:.LCPI10_2]
	adrp	x8, .LCPI10_0
	ldr	d3, [x8, :lo12:.LCPI10_0]
	ptrue	p0.b
	adrp	x8, .LCPI10_1
	fabs	z4.d, p0/m, z1.d
	mov	z0.d, d0
	fcmgt	p1.d, p0/z, z4.d, z0.d
	ldr	d4, [x8, :lo12:.LCPI10_1]
	mov	z2.d, z1.d
	mov	z3.d, d3
	fmul	z2.d, p0/m, z2.d, z3.d
	fcvtzs	z2.s, p0/m, z2.d
	adrp	x8, .LCPI10_3
	mov	z3.d, d4
	scvtf	z2.d, p0/m, z2.s
	mov	z0.d, z1.d
	ldr	d5, [x8, :lo12:.LCPI10_3]
	fmul	z3.d, p0/m, z3.d, z2.d
	fsub	z0.d, p0/m, z0.d, z3.d
	fcvtzs	z3.s, p0/m, z0.d
	scvtf	z3.d, p0/m, z3.s
	mov	z2.d, #0                // =0x0
	mov	z4.d, d5
	fsub	z0.d, p0/m, z0.d, z3.d
	mov	z3.d, z4.d
	mov	z0.d, p1/m, z2.d
	and	z3.s, p0/m, z3.s, z1.s
	fsub	z1.d, p0/m, z1.d, z0.d
	bic	z0.s, p0/m, z0.s, z4.s
	bic	z1.s, p0/m, z1.s, z4.s
	eor	z0.s, p0/m, z0.s, z3.s
	eor	z1.s, p0/m, z1.s, z3.s
	ret
.Lfunc_end10:
	.size	xmodf, .Lfunc_end10-xmodf
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3               // -- Begin function xsinpi_u05
.LCPI11_0:
	.xword	-4821442551509016299    // double -2.024611207851824E-14
.LCPI11_1:
	.xword	4382541452445283595     // double 9.9448038762684377E-16
.LCPI11_2:
	.xword	4440143510975015736     // double 6.9482183058017946E-12
.LCPI11_3:
	.xword	-4802123692345199488    // double -3.897962260629328E-13
.LCPI11_4:
	.xword	-4747303679008710624    // double -1.7572474995285318E-9
.LCPI11_5:
	.xword	4458455022030039826     // double 1.1501158253999604E-10
.LCPI11_6:
	.xword	4509518862318466248     // double 3.1336168896686839E-7
.LCPI11_7:
	.xword	-4730348477982289555    // double -2.4611369501044697E-8
.LCPI11_8:
	.xword	-4682849517070797703    // double -3.6576204182161552E-5
.LCPI11_9:
	.xword	4525589105766150571     // double 3.5908604485905275E-6
.LCPI11_10:
	.xword	4567888881436175070     // double 0.0024903945701927185
.LCPI11_11:
	.xword	-4668722924302319624    // double -3.2599188692738991E-4
.LCPI11_12:
	.xword	-4632889288853963181    // double -0.080745512188280785
.LCPI11_13:
	.xword	4580226925013457604     // double 0.015854344243815502
.LCPI11_14:
	.xword	4346167154459017216     // double 3.618524750670371E-18
.LCPI11_15:
	.xword	-4885473209836634112    // double -1.0469327228063152E-18
.LCPI11_16:
	.xword	4605249457297304856     // double 0.78539816339744828
.LCPI11_17:
	.xword	-4624144323598989858    // double -0.30842513753404244
.LCPI11_18:
	.xword	4359950632224817152     // double 3.06287113727155E-17
.LCPI11_19:
	.xword	-4866544017652842496    // double -1.9569849213363355E-17
.LCPI11_20:
	.xword	-9223372036854775808    // double -0
.LCPI11_21:
	.xword	4732664617111650304     // double 2.5E+8
.LCPI11_22:
	.xword	9218868437227405312     // double +Inf
.LCPI11_23:
	.xword	-1                      // double NaN
	.text
	.globl	xsinpi_u05
	.p2align	2
	.type	xsinpi_u05,@function
xsinpi_u05:                             // @xsinpi_u05
	.cfi_startproc
// BB#0:
	addvl	sp, sp, #-14
	str	z8, [sp, #13, mul vl]
	str	z9, [sp, #12, mul vl]
	str	z10, [sp, #11, mul vl]
	str	z11, [sp, #10, mul vl]
	str	z12, [sp, #9, mul vl]
	str	z13, [sp, #8, mul vl]
	str	z14, [sp, #7, mul vl]
	str	z15, [sp, #6, mul vl]
	str	z16, [sp, #5, mul vl]
	str	z17, [sp, #4, mul vl]
	str	z18, [sp, #3, mul vl]
	str	z19, [sp, #2, mul vl]
	str	z20, [sp, #1, mul vl]
	str	z21, [sp]
.Lcfi67:                                // cfa = SP + 0 + VG * 112
	.cfi_escape 0x0f, 0x0e, 0x11, 0xf0, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi68:                                // cfi(Z8) = SP + 0 + VG * 104
	.cfi_escape 0x10, 0x68, 0x0e, 0x11, 0xe8, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi69:                                // cfi(Z9) = SP + 0 + VG * 96
	.cfi_escape 0x10, 0x69, 0x0e, 0x11, 0xe0, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi70:                                // cfi(Z10) = SP + 0 + VG * 88
	.cfi_escape 0x10, 0x6a, 0x0e, 0x11, 0xd8, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi71:                                // cfi(Z11) = SP + 0 + VG * 80
	.cfi_escape 0x10, 0x6b, 0x0e, 0x11, 0xd0, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi72:                                // cfi(Z12) = SP + 0 + VG * 72
	.cfi_escape 0x10, 0x6c, 0x0e, 0x11, 0xc8, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi73:                                // cfi(Z13) = SP + 0 + VG * 64
	.cfi_escape 0x10, 0x6d, 0x0e, 0x11, 0xc0, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi74:                                // cfi(Z14) = SP + 0 + VG * 56
	.cfi_escape 0x10, 0x6e, 0x0d, 0x11, 0x38, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi75:                                // cfi(Z15) = SP + 0 + VG * 48
	.cfi_escape 0x10, 0x6f, 0x0d, 0x11, 0x30, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi76:                                // cfi(Z16) = SP + 0 + VG * 40
	.cfi_escape 0x10, 0x70, 0x0d, 0x11, 0x28, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi77:                                // cfi(Z17) = SP + 0 + VG * 32
	.cfi_escape 0x10, 0x71, 0x0d, 0x11, 0x20, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi78:                                // cfi(Z18) = SP + 0 + VG * 24
	.cfi_escape 0x10, 0x72, 0x0d, 0x11, 0x18, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi79:                                // cfi(Z19) = SP + 0 + VG * 16
	.cfi_escape 0x10, 0x73, 0x0d, 0x11, 0x10, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi80:                                // cfi(Z20) = SP + 0 + VG * 8
	.cfi_escape 0x10, 0x74, 0x0d, 0x11, 0x08, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi81:                                // cfi(Z21) = SP + 0 + VG * 0
	.cfi_escape 0x10, 0x75, 0x06, 0x11, 0x00, 0x92, 0x1f, 0x00, 0x22
	adrp	x8, .LCPI11_0
	ldr	d1, [x8, :lo12:.LCPI11_0]
	adrp	x8, .LCPI11_1
	ldr	d2, [x8, :lo12:.LCPI11_1]
	adrp	x8, .LCPI11_2
	ldr	d3, [x8, :lo12:.LCPI11_2]
	adrp	x8, .LCPI11_3
	ldr	d4, [x8, :lo12:.LCPI11_3]
	adrp	x8, .LCPI11_4
	ldr	d5, [x8, :lo12:.LCPI11_4]
	adrp	x8, .LCPI11_5
	ldr	d6, [x8, :lo12:.LCPI11_5]
	adrp	x8, .LCPI11_6
	ldr	d7, [x8, :lo12:.LCPI11_6]
	adrp	x8, .LCPI11_7
	ldr	d8, [x8, :lo12:.LCPI11_7]
	adrp	x8, .LCPI11_8
	ldr	d9, [x8, :lo12:.LCPI11_8]
	adrp	x8, .LCPI11_9
	ldr	d10, [x8, :lo12:.LCPI11_9]
	adrp	x8, .LCPI11_10
	ldr	d12, [x8, :lo12:.LCPI11_10]
	adrp	x8, .LCPI11_11
	ldr	d13, [x8, :lo12:.LCPI11_11]
	adrp	x8, .LCPI11_12
	ldr	d15, [x8, :lo12:.LCPI11_12]
	adrp	x8, .LCPI11_20
	mov	z1.d, d1
	mov	z2.d, d2
	mov	z3.d, d3
	mov	z4.d, d4
	mov	z5.d, d5
	mov	z6.d, d6
	mov	z7.d, d7
	mov	z8.d, d8
	mov	z9.d, d9
	mov	z11.d, d10
	mov	z10.d, d12
	mov	z12.d, d13
	mov	z16.d, d15
	ldr	d15, [x8, :lo12:.LCPI11_20]
	ptrue	p0.b
	fmov	z14.d, #4.00000000
	fabs	z20.d, p0/m, z0.d
	mov	z15.d, d15
	cmpeq	p1.d, p0/z, z0.d, z15.d
	fmul	z0.d, p0/m, z0.d, z14.d
	fcvtzs	z14.s, p0/m, z0.d
	adrp	x8, .LCPI11_13
	mov	z21.d, z14.d
	mov	z13.s, #1               // =0x1
	ldr	d19, [x8, :lo12:.LCPI11_13]
	lsr	z21.s, p0/m, z21.s, #31
	eor	z21.s, p0/m, z21.s, z13.s
	mov	z17.s, #-2              // =0xfffffffffffffffe
	add	z14.s, p0/m, z14.s, z21.s
	adrp	x8, .LCPI11_14
	and	z14.s, p0/m, z14.s, z17.s
	mov	z13.s, #4               // =0x4
	mov	z17.d, z14.d
	scvtf	z21.d, p0/m, z14.s
	and	z14.s, p0/m, z14.s, z13.s
	mov	z13.d, d19
	ldr	d19, [x8, :lo12:.LCPI11_14]
	mov	z18.s, #2               // =0x2
	adrp	x8, .LCPI11_15
	and	z17.s, p0/m, z17.s, z18.s
	mov	z18.d, d19
	ldr	d19, [x8, :lo12:.LCPI11_15]
	cmpeq	p2.s, p0/z, z14.s, #4
	adrp	x8, .LCPI11_16
	movprfx	z14.d, p2/z, z15.d
	and	z14.d, p2/m, z14.d, z15.d
	cmpeq	p2.s, p0/z, z17.s, #2
	ldr	d17, [x8, :lo12:.LCPI11_16]
	adrp	x8, .LCPI11_17
	mov	z3.d, p2/m, z4.d
	sel	z4.d, p2, z6.d, z5.d
	ldr	d6, [x8, :lo12:.LCPI11_17]
	adrp	x8, .LCPI11_18
	mov	z7.d, p2/m, z8.d
	sel	z8.d, p2, z11.d, z9.d
	ldr	d9, [x8, :lo12:.LCPI11_18]
	adrp	x8, .LCPI11_19
	mov	z10.d, p2/m, z12.d
	ldr	d12, [x8, :lo12:.LCPI11_19]
	fsub	z0.d, p0/m, z0.d, z21.d
	mov	z1.d, p2/m, z2.d
	mov	z2.d, d19
	mov	z5.d, d17
	mov	z6.d, d6
	mov	z9.d, d9
	mov	z12.d, d12
	mov	z9.d, p2/m, z12.d
	mov	z12.d, z0.d
	fmul	z12.d, p0/m, z12.d, z12.d
	fmad	z1.d, p0/m, z12.d, z3.d
	fmad	z1.d, p0/m, z12.d, z4.d
	fmad	z1.d, p0/m, z12.d, z7.d
	fmad	z1.d, p0/m, z12.d, z8.d
	fmad	z1.d, p0/m, z12.d, z10.d
	fmul	z1.d, p0/m, z1.d, z12.d
	sel	z11.d, p2, z13.d, z16.d
	mov	z10.d, z1.d
	fadd	z10.d, p0/m, z10.d, z11.d
	sel	z3.d, p2, z12.d, z0.d
	mov	z4.d, z12.d
	mov	z7.d, z12.d
	fnmsb	z0.d, p0/m, z0.d, z12.d
	fmul	z12.d, p0/m, z12.d, z10.d
	mov	z5.d, p2/m, z6.d
	mov	z6.d, #0                // =0x0
	fnmsb	z4.d, p0/m, z10.d, z12.d
	sel	z8.d, p2, z0.d, z6.d
	fmad	z0.d, p0/m, z10.d, z4.d
	mov	z4.d, z10.d
	fsub	z10.d, p0/m, z10.d, z1.d
	fsub	z4.d, p0/m, z4.d, z10.d
	fsub	z11.d, p0/m, z11.d, z10.d
	fsub	z1.d, p0/m, z1.d, z4.d
	sel	z2.d, p2, z2.d, z18.d
	fadd	z1.d, p0/m, z1.d, z11.d
	fadd	z1.d, p0/m, z1.d, z2.d
	mov	z2.d, z12.d
	fadd	z2.d, p0/m, z2.d, z5.d
	fmad	z7.d, p0/m, z1.d, z0.d
	mov	z0.d, z2.d
	mov	z1.d, z2.d
	fsub	z0.d, p0/m, z0.d, z12.d
	fsub	z1.d, p0/m, z1.d, z0.d
	fsub	z5.d, p0/m, z5.d, z0.d
	fsub	z12.d, p0/m, z12.d, z1.d
	fadd	z12.d, p0/m, z12.d, z5.d
	mov	z5.d, z2.d
	fadd	z7.d, p0/m, z7.d, z9.d
	fmul	z5.d, p0/m, z5.d, z3.d
	adrp	x8, .LCPI11_21
	mov	z9.d, z2.d
	fadd	z12.d, p0/m, z12.d, z7.d
	mov	z7.d, z5.d
	ldr	d4, [x8, :lo12:.LCPI11_21]
	fnmsb	z9.d, p0/m, z3.d, z5.d
	fadd	z7.d, p0/m, z7.d, #1.0
	fmad	z12.d, p0/m, z3.d, z9.d
	mov	z3.d, z7.d
	sel	z9.d, p2, z7.d, z5.d
	fsub	z7.d, p0/m, z7.d, z5.d
	fmov	z0.d, #1.00000000
	fsub	z3.d, p0/m, z3.d, z7.d
	adrp	x8, .LCPI11_22
	fsub	z0.d, p0/m, z0.d, z7.d
	fsub	z5.d, p0/m, z5.d, z3.d
	mov	z1.d, d4
	ldr	d4, [x8, :lo12:.LCPI11_22]
	adrp	x8, .LCPI11_23
	fadd	z5.d, p0/m, z5.d, z0.d
	fmad	z2.d, p0/m, z8.d, z12.d
	ldr	d0, [x8, :lo12:.LCPI11_23]
	fadd	z5.d, p0/m, z5.d, z2.d
	mov	z2.d, p2/m, z5.d
	fcmgt	p2.d, p0/z, z20.d, z1.d
	mov	z1.d, z14.d
	eor	z1.s, p0/m, z1.s, z9.s
	eor	z14.s, p0/m, z14.s, z2.s
	mov	z3.d, d4
	fadd	z1.d, p0/m, z1.d, z14.d
	fcmeq	p0.d, p0/z, z20.d, z3.d
	mov	z1.d, p1/m, z15.d
	mov	z0.d, d0
	ldr	z8, [sp, #13, mul vl]
	ldr	z9, [sp, #12, mul vl]
	ldr	z10, [sp, #11, mul vl]
	ldr	z11, [sp, #10, mul vl]
	ldr	z12, [sp, #9, mul vl]
	ldr	z13, [sp, #8, mul vl]
	ldr	z14, [sp, #7, mul vl]
	ldr	z15, [sp, #6, mul vl]
	ldr	z16, [sp, #5, mul vl]
	ldr	z17, [sp, #4, mul vl]
	ldr	z18, [sp, #3, mul vl]
	ldr	z19, [sp, #2, mul vl]
	ldr	z20, [sp, #1, mul vl]
	ldr	z21, [sp]
	mov	z1.d, p2/m, z6.d
	sel	z0.d, p0, z0.d, z1.d
	addvl	sp, sp, #14
	ret
.Lfunc_end11:
	.size	xsinpi_u05, .Lfunc_end11-xsinpi_u05
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3               // -- Begin function xcospi_u05
.LCPI12_0:
	.xword	-4821442551509016299    // double -2.024611207851824E-14
.LCPI12_1:
	.xword	4382541452445283595     // double 9.9448038762684377E-16
.LCPI12_2:
	.xword	4440143510975015736     // double 6.9482183058017946E-12
.LCPI12_3:
	.xword	-4802123692345199488    // double -3.897962260629328E-13
.LCPI12_4:
	.xword	-4747303679008710624    // double -1.7572474995285318E-9
.LCPI12_5:
	.xword	4458455022030039826     // double 1.1501158253999604E-10
.LCPI12_6:
	.xword	4509518862318466248     // double 3.1336168896686839E-7
.LCPI12_7:
	.xword	-4730348477982289555    // double -2.4611369501044697E-8
.LCPI12_8:
	.xword	-4682849517070797703    // double -3.6576204182161552E-5
.LCPI12_9:
	.xword	4525589105766150571     // double 3.5908604485905275E-6
.LCPI12_10:
	.xword	4567888881436175070     // double 0.0024903945701927185
.LCPI12_11:
	.xword	-4668722924302319624    // double -3.2599188692738991E-4
.LCPI12_12:
	.xword	-4632889288853963181    // double -0.080745512188280785
.LCPI12_13:
	.xword	4580226925013457604     // double 0.015854344243815502
.LCPI12_14:
	.xword	4346167154459017216     // double 3.618524750670371E-18
.LCPI12_15:
	.xword	-4885473209836634112    // double -1.0469327228063152E-18
.LCPI12_16:
	.xword	4605249457297304856     // double 0.78539816339744828
.LCPI12_17:
	.xword	-4624144323598989858    // double -0.30842513753404244
.LCPI12_18:
	.xword	4359950632224817152     // double 3.06287113727155E-17
.LCPI12_19:
	.xword	-4866544017652842496    // double -1.9569849213363355E-17
.LCPI12_20:
	.xword	-9223372036854775808    // double -0
.LCPI12_21:
	.xword	4732664617111650304     // double 2.5E+8
.LCPI12_22:
	.xword	9218868437227405312     // double +Inf
.LCPI12_23:
	.xword	-1                      // double NaN
	.text
	.globl	xcospi_u05
	.p2align	2
	.type	xcospi_u05,@function
xcospi_u05:                             // @xcospi_u05
	.cfi_startproc
// BB#0:
	addvl	sp, sp, #-13
	str	z8, [sp, #12, mul vl]
	str	z9, [sp, #11, mul vl]
	str	z10, [sp, #10, mul vl]
	str	z11, [sp, #9, mul vl]
	str	z12, [sp, #8, mul vl]
	str	z13, [sp, #7, mul vl]
	str	z14, [sp, #6, mul vl]
	str	z15, [sp, #5, mul vl]
	str	z16, [sp, #4, mul vl]
	str	z17, [sp, #3, mul vl]
	str	z18, [sp, #2, mul vl]
	str	z19, [sp, #1, mul vl]
	str	z20, [sp]
.Lcfi82:                                // cfa = SP + 0 + VG * 104
	.cfi_escape 0x0f, 0x0e, 0x11, 0xe8, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi83:                                // cfi(Z8) = SP + 0 + VG * 96
	.cfi_escape 0x10, 0x68, 0x0e, 0x11, 0xe0, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi84:                                // cfi(Z9) = SP + 0 + VG * 88
	.cfi_escape 0x10, 0x69, 0x0e, 0x11, 0xd8, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi85:                                // cfi(Z10) = SP + 0 + VG * 80
	.cfi_escape 0x10, 0x6a, 0x0e, 0x11, 0xd0, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi86:                                // cfi(Z11) = SP + 0 + VG * 72
	.cfi_escape 0x10, 0x6b, 0x0e, 0x11, 0xc8, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi87:                                // cfi(Z12) = SP + 0 + VG * 64
	.cfi_escape 0x10, 0x6c, 0x0e, 0x11, 0xc0, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi88:                                // cfi(Z13) = SP + 0 + VG * 56
	.cfi_escape 0x10, 0x6d, 0x0d, 0x11, 0x38, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi89:                                // cfi(Z14) = SP + 0 + VG * 48
	.cfi_escape 0x10, 0x6e, 0x0d, 0x11, 0x30, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi90:                                // cfi(Z15) = SP + 0 + VG * 40
	.cfi_escape 0x10, 0x6f, 0x0d, 0x11, 0x28, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi91:                                // cfi(Z16) = SP + 0 + VG * 32
	.cfi_escape 0x10, 0x70, 0x0d, 0x11, 0x20, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi92:                                // cfi(Z17) = SP + 0 + VG * 24
	.cfi_escape 0x10, 0x71, 0x0d, 0x11, 0x18, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi93:                                // cfi(Z18) = SP + 0 + VG * 16
	.cfi_escape 0x10, 0x72, 0x0d, 0x11, 0x10, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi94:                                // cfi(Z19) = SP + 0 + VG * 8
	.cfi_escape 0x10, 0x73, 0x0d, 0x11, 0x08, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi95:                                // cfi(Z20) = SP + 0 + VG * 0
	.cfi_escape 0x10, 0x74, 0x06, 0x11, 0x00, 0x92, 0x1f, 0x00, 0x22
	adrp	x8, .LCPI12_0
	ldr	d1, [x8, :lo12:.LCPI12_0]
	adrp	x8, .LCPI12_1
	ldr	d2, [x8, :lo12:.LCPI12_1]
	adrp	x8, .LCPI12_2
	ldr	d3, [x8, :lo12:.LCPI12_2]
	adrp	x8, .LCPI12_3
	ldr	d4, [x8, :lo12:.LCPI12_3]
	adrp	x8, .LCPI12_4
	ldr	d5, [x8, :lo12:.LCPI12_4]
	adrp	x8, .LCPI12_5
	ldr	d6, [x8, :lo12:.LCPI12_5]
	adrp	x8, .LCPI12_6
	ldr	d7, [x8, :lo12:.LCPI12_6]
	adrp	x8, .LCPI12_7
	ldr	d9, [x8, :lo12:.LCPI12_7]
	adrp	x8, .LCPI12_8
	ldr	d10, [x8, :lo12:.LCPI12_8]
	adrp	x8, .LCPI12_9
	ldr	d11, [x8, :lo12:.LCPI12_9]
	adrp	x8, .LCPI12_10
	ptrue	p0.b
	fmov	z14.d, #4.00000000
	mov	z1.d, d1
	mov	z2.d, d2
	mov	z3.d, d3
	mov	z4.d, d4
	mov	z5.d, d5
	mov	z6.d, d6
	mov	z8.d, d7
	mov	z9.d, d9
	mov	z7.d, d10
	mov	z10.d, d11
	ldr	d11, [x8, :lo12:.LCPI12_10]
	adrp	x8, .LCPI12_11
	fabs	z18.d, p0/m, z0.d
	fmul	z0.d, p0/m, z0.d, z14.d
	ldr	d12, [x8, :lo12:.LCPI12_11]
	adrp	x8, .LCPI12_12
	fcvtzs	z14.s, p0/m, z0.d
	ldr	d17, [x8, :lo12:.LCPI12_12]
	adrp	x8, .LCPI12_13
	mov	z20.d, z14.d
	mov	z15.s, #1               // =0x1
	ldr	d19, [x8, :lo12:.LCPI12_13]
	lsr	z20.s, p0/m, z20.s, #31
	eor	z20.s, p0/m, z20.s, z15.s
	mov	z13.s, #-2              // =0xfffffffffffffffe
	add	z14.s, p0/m, z14.s, z20.s
	adrp	x8, .LCPI12_14
	and	z14.s, p0/m, z14.s, z13.s
	mov	z11.d, d11
	mov	z12.d, d12
	mov	z16.s, #2               // =0x2
	mov	z17.d, d17
	mov	z15.d, d19
	ldr	d13, [x8, :lo12:.LCPI12_14]
	mov	z19.d, z14.d
	scvtf	z20.d, p0/m, z14.s
	adrp	x8, .LCPI12_20
	add	z14.s, p0/m, z14.s, z16.s
	and	z19.s, p0/m, z19.s, z16.s
	mov	z16.s, #4               // =0x4
	fsub	z0.d, p0/m, z0.d, z20.d
	ldr	d20, [x8, :lo12:.LCPI12_20]
	adrp	x8, .LCPI12_15
	and	z14.s, p0/m, z14.s, z16.s
	ldr	d16, [x8, :lo12:.LCPI12_15]
	mov	z13.d, d13
	cmpeq	p1.s, p0/z, z14.s, #4
	mov	z14.d, d20
	adrp	x8, .LCPI12_16
	movprfx	z20.d, p1/z, z14.d
	and	z20.d, p1/m, z20.d, z14.d
	cmpeq	p1.s, p0/z, z19.s, #0
	mov	z14.d, d16
	ldr	d16, [x8, :lo12:.LCPI12_16]
	adrp	x8, .LCPI12_17
	mov	z1.d, p1/m, z2.d
	sel	z2.d, p1, z4.d, z3.d
	ldr	d4, [x8, :lo12:.LCPI12_17]
	adrp	x8, .LCPI12_18
	mov	z5.d, p1/m, z6.d
	sel	z6.d, p1, z9.d, z8.d
	ldr	d8, [x8, :lo12:.LCPI12_18]
	adrp	x8, .LCPI12_19
	mov	z7.d, p1/m, z10.d
	ldr	d10, [x8, :lo12:.LCPI12_19]
	mov	z3.d, d16
	mov	z4.d, d4
	mov	z8.d, d8
	mov	z3.d, p1/m, z4.d
	mov	z4.d, d10
	sel	z4.d, p1, z4.d, z8.d
	mov	z8.d, z0.d
	fmul	z8.d, p0/m, z8.d, z8.d
	fmad	z1.d, p0/m, z8.d, z2.d
	fmad	z1.d, p0/m, z8.d, z5.d
	fmad	z1.d, p0/m, z8.d, z6.d
	sel	z9.d, p1, z12.d, z11.d
	fmad	z1.d, p0/m, z8.d, z7.d
	fmad	z1.d, p0/m, z8.d, z9.d
	fmul	z1.d, p0/m, z1.d, z8.d
	sel	z11.d, p1, z15.d, z17.d
	mov	z9.d, z1.d
	fadd	z9.d, p0/m, z9.d, z11.d
	adrp	x8, .LCPI12_21
	sel	z5.d, p1, z8.d, z0.d
	mov	z6.d, z8.d
	mov	z7.d, z8.d
	fnmsb	z0.d, p0/m, z0.d, z8.d
	fmul	z8.d, p0/m, z8.d, z9.d
	mov	z2.d, #0                // =0x0
	ldr	d10, [x8, :lo12:.LCPI12_21]
	fnmsb	z6.d, p0/m, z9.d, z8.d
	mov	z2.d, p1/m, z0.d
	fmad	z0.d, p0/m, z9.d, z6.d
	mov	z6.d, z9.d
	fsub	z9.d, p0/m, z9.d, z1.d
	fsub	z6.d, p0/m, z6.d, z9.d
	fsub	z11.d, p0/m, z11.d, z9.d
	fsub	z1.d, p0/m, z1.d, z6.d
	sel	z12.d, p1, z14.d, z13.d
	mov	z6.d, d10
	fadd	z1.d, p0/m, z1.d, z11.d
	mov	z10.d, z8.d
	fadd	z1.d, p0/m, z1.d, z12.d
	fadd	z10.d, p0/m, z10.d, z3.d
	fmad	z7.d, p0/m, z1.d, z0.d
	mov	z0.d, z10.d
	mov	z1.d, z10.d
	fsub	z0.d, p0/m, z0.d, z8.d
	fsub	z1.d, p0/m, z1.d, z0.d
	fsub	z3.d, p0/m, z3.d, z0.d
	fsub	z8.d, p0/m, z8.d, z1.d
	fadd	z8.d, p0/m, z8.d, z3.d
	mov	z3.d, z10.d
	fadd	z7.d, p0/m, z7.d, z4.d
	fmul	z3.d, p0/m, z3.d, z5.d
	mov	z4.d, z10.d
	fadd	z8.d, p0/m, z8.d, z7.d
	mov	z7.d, z3.d
	fnmsb	z4.d, p0/m, z5.d, z3.d
	fadd	z7.d, p0/m, z7.d, #1.0
	fmov	z0.d, #1.00000000
	fmad	z8.d, p0/m, z5.d, z4.d
	mov	z4.d, z7.d
	sel	z5.d, p1, z7.d, z3.d
	fsub	z7.d, p0/m, z7.d, z3.d
	adrp	x8, .LCPI12_22
	mov	z1.d, z0.d
	fsub	z4.d, p0/m, z4.d, z7.d
	ldr	d9, [x8, :lo12:.LCPI12_22]
	adrp	x8, .LCPI12_23
	fsub	z1.d, p0/m, z1.d, z7.d
	fsub	z3.d, p0/m, z3.d, z4.d
	ldr	d7, [x8, :lo12:.LCPI12_23]
	fadd	z3.d, p0/m, z3.d, z1.d
	fmad	z10.d, p0/m, z2.d, z8.d
	fadd	z3.d, p0/m, z3.d, z10.d
	sel	z1.d, p1, z3.d, z10.d
	mov	z2.d, z20.d
	mov	z9.d, d9
	eor	z2.s, p0/m, z2.s, z5.s
	eor	z20.s, p0/m, z20.s, z1.s
	fcmgt	p1.d, p0/z, z18.d, z6.d
	fadd	z2.d, p0/m, z2.d, z20.d
	fcmeq	p0.d, p0/z, z18.d, z9.d
	mov	z1.d, d7
	ldr	z8, [sp, #12, mul vl]
	ldr	z9, [sp, #11, mul vl]
	ldr	z10, [sp, #10, mul vl]
	ldr	z11, [sp, #9, mul vl]
	ldr	z12, [sp, #8, mul vl]
	ldr	z13, [sp, #7, mul vl]
	ldr	z14, [sp, #6, mul vl]
	ldr	z15, [sp, #5, mul vl]
	ldr	z16, [sp, #4, mul vl]
	ldr	z17, [sp, #3, mul vl]
	ldr	z18, [sp, #2, mul vl]
	ldr	z19, [sp, #1, mul vl]
	ldr	z20, [sp]
	sel	z0.d, p1, z0.d, z2.d
	mov	z0.d, p0/m, z1.d
	addvl	sp, sp, #13
	ret
.Lfunc_end12:
	.size	xcospi_u05, .Lfunc_end12-xcospi_u05
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3               // -- Begin function xtan
.LCPI13_0:
	.xword	4711630319722168320     // double 1.0E+7
.LCPI13_1:
	.xword	4618760256179416344     // double 6.2831853071795862
.LCPI13_2:
	.xword	4373459396149402631     // double 2.4492935982947064E-16
.LCPI13_3:
	.xword	4604480259023595110     // double 0.69999999999999996
.LCPI13_4:
	.xword	9218868437227405312     // double +Inf
.LCPI13_5:
	.xword	-1                      // double NaN
.LCPI13_6:
	.xword	4495822989627607171     // double 3.7945495388959729E-8
.LCPI13_7:
	.xword	4715268809856909312     // double 16777216
.LCPI13_8:
	.xword	4603909380684499075     // double 0.63661977236758138
.LCPI13_9:
	.xword	-4613618980001677312    // double -1.5707963109016418
.LCPI13_10:
	.xword	-4732983366498910208    // double -1.5893254712295857E-8
.LCPI13_11:
	.xword	-4858919840011780096    // double -6.1232339320535943E-17
.LCPI13_12:
	.xword	-4978550304178490294    // double -6.3683171635109499E-25
.LCPI13_13:
	.xword	-4613618979930100456    // double -1.5707963267948966
.LCPI13_14:
	.xword	-4858919839960114169    // double -6.123233995736766E-17
.LCPI13_15:
	.xword	-9223372036854775808    // double -0
.LCPI13_16:
	.xword	-4681884050735370910    // double -4.3118458546732475E-5
.LCPI13_17:
	.xword	4532018124942478777     // double 9.9958348536214996E-6
.LCPI13_18:
	.xword	4547270780475451209     // double 1.03573238391744E-4
.LCPI13_19:
	.xword	-4674152666097137174    // double -1.3789280971428171E-4
.LCPI13_20:
	.xword	4549947336417616128     // double 1.5762435846534278E-4
.LCPI13_21:
	.xword	-4679282090023714130    // double -6.0750030148608788E-5
.LCPI13_22:
	.xword	4549625417722554925     // double 1.4889873475161641E-4
.LCPI13_23:
	.xword	4552213193978791596     // double 2.1904055072457151E-4
.LCPI13_24:
	.xword	4558634504597481768     // double 5.9579959519709836E-4
.LCPI13_25:
	.xword	4564351038588036767     // double 0.0014546124047235887
.LCPI13_26:
	.xword	4570429737133837933     // double 0.0035923150771440177
.LCPI13_27:
	.xword	4576262917636772490     // double 0.0088632154666268455
.LCPI13_28:
	.xword	4581960672729254820     // double 0.021869489971844694
.LCPI13_29:
	.xword	4587938466097438502     // double 0.053968253904996197
.LCPI13_30:
	.xword	4593971859893117479     // double 0.13333333333481898
.LCPI13_31:
	.xword	4599676419421066342     // double 0.33333333333332005
	.text
	.globl	xtan
	.p2align	2
	.type	xtan,@function
xtan:                                   // @xtan
	.cfi_startproc
// BB#0:
	addvl	sp, sp, #-7
	str	z8, [sp, #6, mul vl]
	str	z9, [sp, #5, mul vl]
	str	z10, [sp, #4, mul vl]
	str	z11, [sp, #3, mul vl]
	str	z12, [sp, #2, mul vl]
	str	z13, [sp, #1, mul vl]
	str	z14, [sp]
.Lcfi96:                                // cfa = SP + 0 + VG * 56
	.cfi_escape 0x0f, 0x0d, 0x11, 0x38, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi97:                                // cfi(Z8) = SP + 0 + VG * 48
	.cfi_escape 0x10, 0x68, 0x0d, 0x11, 0x30, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi98:                                // cfi(Z9) = SP + 0 + VG * 40
	.cfi_escape 0x10, 0x69, 0x0d, 0x11, 0x28, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi99:                                // cfi(Z10) = SP + 0 + VG * 32
	.cfi_escape 0x10, 0x6a, 0x0d, 0x11, 0x20, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi100:                               // cfi(Z11) = SP + 0 + VG * 24
	.cfi_escape 0x10, 0x6b, 0x0d, 0x11, 0x18, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi101:                               // cfi(Z12) = SP + 0 + VG * 16
	.cfi_escape 0x10, 0x6c, 0x0d, 0x11, 0x10, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi102:                               // cfi(Z13) = SP + 0 + VG * 8
	.cfi_escape 0x10, 0x6d, 0x0d, 0x11, 0x08, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi103:                               // cfi(Z14) = SP + 0 + VG * 0
	.cfi_escape 0x10, 0x6e, 0x06, 0x11, 0x00, 0x92, 0x1f, 0x00, 0x22
	ptrue	p0.b
	fmov	z2.d, #15.00000000
	fabs	z1.d, p0/m, z0.d
	ptrue	p1.d
	fcmgt	p2.d, p0/z, z2.d, z1.d
	cntp	x9, p1, p2.d
	cntd	x8
	cmp	x9, x8
	b.ne	.LBB13_3
// BB#1:
	adrp	x8, .LCPI13_8
	ldr	d1, [x8, :lo12:.LCPI13_8]
	adrp	x8, .LCPI13_13
	ldr	d2, [x8, :lo12:.LCPI13_13]
	mov	z3.d, z0.d
	mov	z1.d, d1
	adrp	x8, .LCPI13_14
	fmul	z3.d, p0/m, z3.d, z1.d
	ldr	d4, [x8, :lo12:.LCPI13_14]
	frinta	z1.d, p0/m, z3.d
	mov	z2.d, d2
	mov	z5.d, z1.d
	fmad	z5.d, p0/m, z2.d, z0.d
	frinta	z2.d, p0/m, z1.d
	fcvtzs	z3.s, p0/m, z2.d
	mov	z2.d, d4
	fmad	z1.d, p0/m, z2.d, z5.d
.LBB13_2:
	adrp	x8, .LCPI13_15
	ldr	d2, [x8, :lo12:.LCPI13_15]
	adrp	x8, .LCPI13_16
	ldr	d4, [x8, :lo12:.LCPI13_16]
	adrp	x8, .LCPI13_17
	ldr	d5, [x8, :lo12:.LCPI13_17]
	adrp	x8, .LCPI13_18
	ldr	d6, [x8, :lo12:.LCPI13_18]
	adrp	x8, .LCPI13_19
	ldr	d7, [x8, :lo12:.LCPI13_19]
	adrp	x8, .LCPI13_20
	ldr	d8, [x8, :lo12:.LCPI13_20]
	adrp	x8, .LCPI13_21
	ldr	d9, [x8, :lo12:.LCPI13_21]
	adrp	x8, .LCPI13_22
	ldr	d10, [x8, :lo12:.LCPI13_22]
	adrp	x8, .LCPI13_23
	ldr	d11, [x8, :lo12:.LCPI13_23]
	adrp	x8, .LCPI13_24
	ldr	d12, [x8, :lo12:.LCPI13_24]
	ptrue	p2.b
	mov	z13.s, #1               // =0x1
	and	z3.s, p2/m, z3.s, z13.s
	mov	z2.d, d2
	adrp	x8, .LCPI13_25
	cmpeq	p1.s, p2/z, z3.s, #1
	mov	z4.d, d4
	mov	z5.d, d5
	mov	z6.d, d6
	mov	z7.d, d7
	mov	z8.d, d8
	mov	z9.d, d9
	mov	z10.d, d10
	mov	z11.d, d11
	mov	z12.d, d12
	ldr	d13, [x8, :lo12:.LCPI13_25]
	movprfx	z3.d, p1/z, z2.d
	and	z3.d, p1/m, z3.d, z2.d
	eor	z3.s, p2/m, z3.s, z1.s
	fmul	z1.d, p0/m, z1.d, z1.d
	fmad	z5.d, p0/m, z1.d, z4.d
	adrp	x8, .LCPI13_26
	fmad	z5.d, p0/m, z1.d, z6.d
	mov	z4.d, d13
	ldr	d13, [x8, :lo12:.LCPI13_26]
	adrp	x8, .LCPI13_27
	fmad	z5.d, p0/m, z1.d, z7.d
	ldr	d7, [x8, :lo12:.LCPI13_27]
	fmad	z5.d, p0/m, z1.d, z8.d
	adrp	x8, .LCPI13_28
	fmad	z5.d, p0/m, z1.d, z9.d
	ldr	d8, [x8, :lo12:.LCPI13_28]
	adrp	x8, .LCPI13_29
	fmad	z5.d, p0/m, z1.d, z10.d
	ldr	d9, [x8, :lo12:.LCPI13_29]
	fmad	z5.d, p0/m, z1.d, z11.d
	fmad	z5.d, p0/m, z1.d, z12.d
	mov	z6.d, d13
	adrp	x8, .LCPI13_30
	fmad	z5.d, p0/m, z1.d, z4.d
	mov	z7.d, d7
	mov	z8.d, d8
	mov	z4.d, d9
	ldr	d9, [x8, :lo12:.LCPI13_30]
	fmad	z5.d, p0/m, z1.d, z6.d
	adrp	x8, .LCPI13_31
	fmad	z5.d, p0/m, z1.d, z7.d
	ldr	d7, [x8, :lo12:.LCPI13_31]
	fmad	z5.d, p0/m, z1.d, z8.d
	mov	z6.d, d9
	fmad	z5.d, p0/m, z1.d, z4.d
	fmad	z5.d, p0/m, z1.d, z6.d
	mov	z4.d, d7
	fmad	z5.d, p0/m, z1.d, z4.d
	fmul	z5.d, p0/m, z5.d, z3.d
	fmad	z1.d, p0/m, z5.d, z3.d
	fmov	z3.d, #1.00000000
	mov	z4.d, z1.d
	ldr	z8, [sp, #6, mul vl]
	ldr	z9, [sp, #5, mul vl]
	ldr	z10, [sp, #4, mul vl]
	ldr	z11, [sp, #3, mul vl]
	ldr	z12, [sp, #2, mul vl]
	ldr	z13, [sp, #1, mul vl]
	ldr	z14, [sp]
	fdivr	z4.d, p0/m, z4.d, z3.d
	mov	z1.d, p1/m, z4.d
	cmpeq	p0.d, p0/z, z0.d, z2.d
	sel	z0.d, p0, z0.d, z1.d
	addvl	sp, sp, #7
	ret
.LBB13_3:
	adrp	x9, .LCPI13_0
	ldr	d2, [x9, :lo12:.LCPI13_0]
	mov	z2.d, d2
	fcmgt	p2.d, p0/z, z2.d, z1.d
	cntp	x9, p1, p2.d
	cmp	x9, x8
	b.ne	.LBB13_5
// BB#4:
	adrp	x8, .LCPI13_6
	ldr	d1, [x8, :lo12:.LCPI13_6]
	adrp	x8, .LCPI13_7
	ldr	d2, [x8, :lo12:.LCPI13_7]
	adrp	x8, .LCPI13_8
	ldr	d3, [x8, :lo12:.LCPI13_8]
	mov	z1.d, d1
	adrp	x8, .LCPI13_9
	mov	z6.d, z0.d
	ldr	d4, [x8, :lo12:.LCPI13_9]
	fmul	z6.d, p0/m, z6.d, z1.d
	mov	z2.d, d2
	adrp	x8, .LCPI13_10
	mov	z3.d, d3
	mov	z7.d, z0.d
	frintz	z1.d, p0/m, z6.d
	ldr	d5, [x8, :lo12:.LCPI13_10]
	fmul	z7.d, p0/m, z7.d, z3.d
	fmul	z1.d, p0/m, z1.d, z2.d
	fsub	z7.d, p0/m, z7.d, z1.d
	mov	z4.d, d4
	mov	z2.d, z1.d
	frinta	z6.d, p0/m, z7.d
	adrp	x8, .LCPI13_11
	fmad	z2.d, p0/m, z4.d, z0.d
	mov	z3.d, z6.d
	mov	z5.d, d5
	ldr	d8, [x8, :lo12:.LCPI13_11]
	fmad	z3.d, p0/m, z4.d, z2.d
	mov	z4.d, z1.d
	adrp	x8, .LCPI13_12
	fmad	z4.d, p0/m, z5.d, z3.d
	mov	z3.d, z6.d
	fmad	z3.d, p0/m, z5.d, z4.d
	ldr	d4, [x8, :lo12:.LCPI13_12]
	mov	z2.d, d8
	mov	z5.d, z1.d
	fmad	z5.d, p0/m, z2.d, z3.d
	frinta	z3.d, p0/m, z6.d
	fadd	z1.d, p0/m, z1.d, z6.d
	fmad	z6.d, p0/m, z2.d, z5.d
	mov	z2.d, d4
	fcvtzs	z3.s, p0/m, z3.d
	fmad	z1.d, p0/m, z2.d, z6.d
	b	.LBB13_2
.LBB13_5:
	mov	z3.d, z0.d
	orr	w8, wzr, #0x7ff
	lsr	z3.d, p0/m, z3.d, #32
	orr	w9, wzr, #0x3ff
	mov	z8.s, w8
	lsr	z3.s, p0/m, z3.s, #20
	mov	z11.s, w9
	and	z3.s, p0/m, z3.s, z8.s
	mov	z6.s, #55               // =0x37
	sub	z3.s, p0/m, z3.s, z11.s
	sub	z3.s, p0/m, z3.s, z6.s
	mov	z6.d, z3.d
	asr	z6.s, p0/m, z6.s, #31
	bic	z3.s, p0/m, z3.s, z6.s
	adrp	x8, rempitabdp
	add	z3.s, p0/m, z3.s, z3.s
	add	x8, x8, :lo12:rempitabdp
	add	z3.s, p0/m, z3.s, z3.s
	ld1d	{z6.d}, p0/z, [x8, z3.d, lsl #3]
	adrp	x9, .LCPI13_1
	ldr	d12, [x9, :lo12:.LCPI13_1]
	add	x9, x8, #8              // =8
	mov	z4.d, z0.d
	ld1d	{z8.d}, p0/z, [x9, z3.d, lsl #3]
	mov	z5.d, z0.d
	add	x9, x8, #16             // =16
	fmul	z4.d, p0/m, z4.d, z6.d
	fmov	z2.d, #4.00000000
	ld1d	{z11.d}, p0/z, [x9, z3.d, lsl #3]
	fnmsb	z5.d, p0/m, z6.d, z4.d
	mov	z6.d, z4.d
	mov	z9.d, z0.d
	fmul	z6.d, p0/m, z6.d, z2.d
	fmov	z7.d, #0.25000000
	mov	z10.d, z0.d
	add	x8, x8, #24             // =24
	fmul	z9.d, p0/m, z9.d, z8.d
	frinta	z6.d, p0/m, z6.d
	ld1d	{z3.d}, p0/z, [x8, z3.d, lsl #3]
	fnmsb	z10.d, p0/m, z8.d, z9.d
	mov	z8.d, z6.d
	fmul	z6.d, p0/m, z6.d, z7.d
	mov	z13.d, z11.d
	frinta	z14.d, p0/m, z4.d
	fsub	z4.d, p0/m, z4.d, z6.d
	fmul	z13.d, p0/m, z13.d, z0.d
	mov	z6.d, z4.d
	fnmsb	z11.d, p0/m, z0.d, z13.d
	fadd	z6.d, p0/m, z6.d, z5.d
	fmad	z3.d, p0/m, z0.d, z11.d
	mov	z11.d, z6.d
	fsub	z4.d, p0/m, z4.d, z6.d
	fadd	z11.d, p0/m, z11.d, z9.d
	fadd	z4.d, p0/m, z4.d, z5.d
	mov	z5.d, z11.d
	fadd	z4.d, p0/m, z4.d, z10.d
	mov	z10.d, z11.d
	fsub	z5.d, p0/m, z5.d, z6.d
	fsub	z10.d, p0/m, z10.d, z5.d
	fsub	z9.d, p0/m, z9.d, z5.d
	mov	z5.d, z11.d
	fmul	z5.d, p0/m, z5.d, z2.d
	frinta	z5.d, p0/m, z5.d
	fsub	z6.d, p0/m, z6.d, z10.d
	mov	z10.d, z5.d
	fmul	z5.d, p0/m, z5.d, z7.d
	fadd	z6.d, p0/m, z6.d, z9.d
	frinta	z9.d, p0/m, z11.d
	fsub	z11.d, p0/m, z11.d, z5.d
	fadd	z6.d, p0/m, z6.d, z4.d
	mov	z4.d, z11.d
	fadd	z4.d, p0/m, z4.d, z6.d
	mov	z5.d, z4.d
	fsub	z11.d, p0/m, z11.d, z4.d
	fadd	z5.d, p0/m, z5.d, z13.d
	adrp	x9, .LCPI13_2
	fadd	z11.d, p0/m, z11.d, z6.d
	mov	z6.d, z5.d
	mov	z7.d, d12
	ldr	d12, [x9, :lo12:.LCPI13_2]
	fadd	z11.d, p0/m, z11.d, z3.d
	mov	z3.d, z5.d
	fsub	z6.d, p0/m, z6.d, z4.d
	fsub	z3.d, p0/m, z3.d, z6.d
	fsub	z13.d, p0/m, z13.d, z6.d
	fsub	z4.d, p0/m, z4.d, z3.d
	fadd	z4.d, p0/m, z4.d, z13.d
	adrp	x8, .LCPI13_3
	mov	z3.d, d12
	mov	z12.d, z5.d
	fadd	z4.d, p0/m, z4.d, z11.d
	ldr	d6, [x8, :lo12:.LCPI13_3]
	fadd	z12.d, p0/m, z12.d, z4.d
	fsub	z5.d, p0/m, z5.d, z12.d
	mov	z11.d, z12.d
	fadd	z5.d, p0/m, z5.d, z4.d
	mov	z4.d, z12.d
	fmul	z11.d, p0/m, z11.d, z7.d
	fnmsb	z4.d, p0/m, z7.d, z11.d
	adrp	x8, .LCPI13_4
	fmad	z5.d, p0/m, z7.d, z4.d
	mov	z4.d, d6
	ldr	d6, [x8, :lo12:.LCPI13_4]
	adrp	x8, .LCPI13_5
	fmad	z12.d, p0/m, z3.d, z5.d
	fmul	z14.d, p0/m, z14.d, z2.d
	mov	z5.d, d6
	ldr	d6, [x8, :lo12:.LCPI13_5]
	fmul	z9.d, p0/m, z9.d, z2.d
	mov	z3.d, #0                // =0x0
	fcmgt	p1.d, p0/z, z4.d, z1.d
	fsub	z8.d, p0/m, z8.d, z14.d
	fsub	z10.d, p0/m, z10.d, z9.d
	sel	z4.d, p1, z0.d, z11.d
	sel	z7.d, p1, z3.d, z12.d
	fcmeq	p1.d, p0/z, z1.d, z5.d
	fcvtzs	z3.s, p0/m, z8.d
	fcvtzs	z1.s, p0/m, z10.d
	add	z3.s, p0/m, z3.s, z1.s
	fadd	z4.d, p0/m, z4.d, z7.d
	mov	z1.d, d6
	sel	z1.d, p1, z1.d, z4.d
	b	.LBB13_2
.Lfunc_end13:
	.size	xtan, .Lfunc_end13-xtan
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3               // -- Begin function xtan_u1
.LCPI14_0:
	.xword	4816244402031689728     // double 1.0E+14
.LCPI14_1:
	.xword	4618760256179416344     // double 6.2831853071795862
.LCPI14_2:
	.xword	4373459396149402631     // double 2.4492935982947064E-16
.LCPI14_3:
	.xword	4604480259023595110     // double 0.69999999999999996
.LCPI14_4:
	.xword	9218868437227405312     // double +Inf
.LCPI14_5:
	.xword	-1                      // double NaN
.LCPI14_6:
	.xword	4495822989627607171     // double 3.7945495388959729E-8
.LCPI14_7:
	.xword	4715268809856909312     // double 16777216
.LCPI14_8:
	.xword	4603909380684499075     // double 0.63661977236758138
.LCPI14_9:
	.xword	-4862005101494964138    // double -3.9357353350364972E-17
.LCPI14_10:
	.xword	-4613618980001677312    // double -1.5707963109016418
.LCPI14_11:
	.xword	-4732983366498910208    // double -1.5893254712295857E-8
.LCPI14_12:
	.xword	-4858919840011780096    // double -6.1232339320535943E-17
.LCPI14_13:
	.xword	-4978550304178490294    // double -6.3683171635109499E-25
.LCPI14_14:
	.xword	-4613618979930100456    // double -1.5707963267948966
.LCPI14_15:
	.xword	-4858919839960114169    // double -6.123233995736766E-17
.LCPI14_16:
	.xword	-9223372036854775808    // double -0
.LCPI14_17:
	.xword	-4685091139436140041    // double -2.595197915859247E-5
.LCPI14_18:
	.xword	4532104388999833658     // double 1.0141971851108337E-5
.LCPI14_19:
	.xword	4542848669560755340     // double 5.2338808191589986E-5
.LCPI14_20:
	.xword	-4683747826197984572    // double -3.0503301443394649E-5
.LCPI14_21:
	.xword	4544902034955620668     // double 7.1470750408424274E-5
.LCPI14_22:
	.xword	4545602767838147233     // double 8.0967451828015919E-5
.LCPI14_23:
	.xword	4553152953310086792     // double 2.4488493187933185E-4
.LCPI14_24:
	.xword	4558567225388505559     // double 5.8850516874358715E-4
.LCPI14_25:
	.xword	4564358027526737477     // double 0.0014561278892281243
.LCPI14_26:
	.xword	4570429212234560085     // double 0.0035920874383690662
.LCPI14_27:
	.xword	4576262931458570317     // double 0.0088632394436240161
.LCPI14_28:
	.xword	4581960672243165804     // double 0.021869488285384639
.LCPI14_29:
	.xword	4587938466107978171     // double 0.053968253978129842
.LCPI14_30:
	.xword	4593971859893056481     // double 0.13333333333312594
.LCPI14_31:
	.xword	4599676419421066611     // double 0.33333333333333498
	.text
	.globl	xtan_u1
	.p2align	2
	.type	xtan_u1,@function
xtan_u1:                                // @xtan_u1
	.cfi_startproc
// BB#0:
	addvl	sp, sp, #-8
	str	z8, [sp, #7, mul vl]
	str	z9, [sp, #6, mul vl]
	str	z10, [sp, #5, mul vl]
	str	z11, [sp, #4, mul vl]
	str	z12, [sp, #3, mul vl]
	str	z13, [sp, #2, mul vl]
	str	z14, [sp, #1, mul vl]
	str	z15, [sp]
.Lcfi104:                               // cfa = SP + 0 + VG * 64
	.cfi_escape 0x0f, 0x0e, 0x11, 0xc0, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi105:                               // cfi(Z8) = SP + 0 + VG * 56
	.cfi_escape 0x10, 0x68, 0x0d, 0x11, 0x38, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi106:                               // cfi(Z9) = SP + 0 + VG * 48
	.cfi_escape 0x10, 0x69, 0x0d, 0x11, 0x30, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi107:                               // cfi(Z10) = SP + 0 + VG * 40
	.cfi_escape 0x10, 0x6a, 0x0d, 0x11, 0x28, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi108:                               // cfi(Z11) = SP + 0 + VG * 32
	.cfi_escape 0x10, 0x6b, 0x0d, 0x11, 0x20, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi109:                               // cfi(Z12) = SP + 0 + VG * 24
	.cfi_escape 0x10, 0x6c, 0x0d, 0x11, 0x18, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi110:                               // cfi(Z13) = SP + 0 + VG * 16
	.cfi_escape 0x10, 0x6d, 0x0d, 0x11, 0x10, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi111:                               // cfi(Z14) = SP + 0 + VG * 8
	.cfi_escape 0x10, 0x6e, 0x0d, 0x11, 0x08, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi112:                               // cfi(Z15) = SP + 0 + VG * 0
	.cfi_escape 0x10, 0x6f, 0x06, 0x11, 0x00, 0x92, 0x1f, 0x00, 0x22
	ptrue	p0.b
	fmov	z2.d, #15.00000000
	fabs	z1.d, p0/m, z0.d
	ptrue	p1.d
	fcmgt	p2.d, p0/z, z2.d, z1.d
	cntp	x9, p1, p2.d
	cntd	x8
	cmp	x9, x8
	b.ne	.LBB14_3
// BB#1:
	adrp	x8, .LCPI14_8
	ldr	d1, [x8, :lo12:.LCPI14_8]
	adrp	x8, .LCPI14_14
	ldr	d2, [x8, :lo12:.LCPI14_14]
	mov	z3.d, z0.d
	mov	z1.d, d1
	adrp	x8, .LCPI14_15
	fmul	z3.d, p0/m, z3.d, z1.d
	ldr	d5, [x8, :lo12:.LCPI14_15]
	frinta	z4.d, p0/m, z3.d
	mov	z2.d, d2
	mov	z1.d, z4.d
	fmad	z1.d, p0/m, z2.d, z0.d
	frinta	z2.d, p0/m, z4.d
	fcvtzs	z3.s, p0/m, z2.d
	mov	z2.d, d5
	fmul	z4.d, p0/m, z4.d, z2.d
	mov	z2.d, z1.d
	fadd	z2.d, p0/m, z2.d, z4.d
	fsub	z1.d, p0/m, z1.d, z2.d
	fadd	z1.d, p0/m, z1.d, z4.d
.LBB14_2:
	adrp	x8, .LCPI14_16
	ldr	d4, [x8, :lo12:.LCPI14_16]
	adrp	x8, .LCPI14_17
	ldr	d5, [x8, :lo12:.LCPI14_17]
	adrp	x8, .LCPI14_18
	ldr	d6, [x8, :lo12:.LCPI14_18]
	adrp	x8, .LCPI14_19
	ldr	d7, [x8, :lo12:.LCPI14_19]
	adrp	x8, .LCPI14_20
	ldr	d8, [x8, :lo12:.LCPI14_20]
	adrp	x8, .LCPI14_21
	ldr	d9, [x8, :lo12:.LCPI14_21]
	adrp	x8, .LCPI14_22
	ldr	d10, [x8, :lo12:.LCPI14_22]
	adrp	x8, .LCPI14_23
	ldr	d11, [x8, :lo12:.LCPI14_23]
	adrp	x8, .LCPI14_24
	ldr	d12, [x8, :lo12:.LCPI14_24]
	adrp	x8, .LCPI14_25
	ldr	d13, [x8, :lo12:.LCPI14_25]
	adrp	x8, .LCPI14_26
	ldr	d14, [x8, :lo12:.LCPI14_26]
	ptrue	p2.b
	mov	z15.s, #1               // =0x1
	and	z3.s, p2/m, z3.s, z15.s
	mov	z4.d, d4
	cmpeq	p1.s, p2/z, z3.s, #1
	mov	z5.d, d5
	mov	z6.d, d6
	mov	z7.d, d7
	mov	z8.d, d8
	mov	z9.d, d9
	mov	z10.d, d10
	mov	z11.d, d11
	mov	z12.d, d12
	mov	z13.d, d13
	mov	z14.d, d14
	movprfx	z3.d, p1/z, z4.d
	and	z3.d, p1/m, z3.d, z4.d
	eor	z2.s, p2/m, z2.s, z3.s
	eor	z1.s, p2/m, z1.s, z3.s
	mov	z3.d, z2.d
	fmul	z3.d, p0/m, z3.d, z3.d
	fmad	z6.d, p0/m, z3.d, z5.d
	fmad	z6.d, p0/m, z3.d, z7.d
	fmad	z6.d, p0/m, z3.d, z8.d
	adrp	x8, .LCPI14_27
	fmad	z6.d, p0/m, z3.d, z9.d
	ldr	d15, [x8, :lo12:.LCPI14_27]
	adrp	x8, .LCPI14_28
	fmad	z6.d, p0/m, z3.d, z10.d
	ldr	d7, [x8, :lo12:.LCPI14_28]
	adrp	x8, .LCPI14_29
	fmad	z6.d, p0/m, z3.d, z11.d
	ldr	d8, [x8, :lo12:.LCPI14_29]
	adrp	x8, .LCPI14_30
	fmad	z6.d, p0/m, z3.d, z12.d
	ldr	d9, [x8, :lo12:.LCPI14_30]
	fmad	z6.d, p0/m, z3.d, z13.d
	adrp	x8, .LCPI14_31
	mov	z5.d, d15
	fmad	z6.d, p0/m, z3.d, z14.d
	ldr	d10, [x8, :lo12:.LCPI14_31]
	mov	z7.d, d7
	fmad	z6.d, p0/m, z3.d, z5.d
	mov	z8.d, d8
	fmad	z6.d, p0/m, z3.d, z7.d
	mov	z9.d, d9
	fmad	z6.d, p0/m, z3.d, z8.d
	mov	z10.d, d10
	fmad	z6.d, p0/m, z3.d, z9.d
	mov	z8.d, z10.d
	fmul	z6.d, p0/m, z6.d, z3.d
	fadd	z8.d, p0/m, z8.d, z6.d
	fsub	z10.d, p0/m, z10.d, z8.d
	mov	z9.d, z8.d
	fadd	z10.d, p0/m, z10.d, z6.d
	mov	z6.d, z8.d
	fmul	z9.d, p0/m, z9.d, z3.d
	fnmsb	z6.d, p0/m, z3.d, z9.d
	fmad	z10.d, p0/m, z3.d, z6.d
	mov	z6.d, z2.d
	fmov	z5.d, #1.00000000
	fnmsb	z6.d, p0/m, z6.d, z3.d
	mov	z3.d, z2.d
	mov	z7.d, z5.d
	fadd	z3.d, p0/m, z3.d, z3.d
	fmad	z3.d, p0/m, z1.d, z6.d
	mov	z6.d, z2.d
	fadd	z7.d, p0/m, z7.d, z9.d
	fmad	z8.d, p0/m, z3.d, z10.d
	mov	z3.d, z2.d
	fmul	z6.d, p0/m, z6.d, z7.d
	fnmsb	z3.d, p0/m, z7.d, z6.d
	fmad	z1.d, p0/m, z7.d, z3.d
	mov	z3.d, z5.d
	fsub	z3.d, p0/m, z3.d, z7.d
	fadd	z3.d, p0/m, z3.d, z9.d
	mov	z10.d, z6.d
	fadd	z3.d, p0/m, z3.d, z8.d
	fdivr	z10.d, p0/m, z10.d, z5.d
	fmad	z2.d, p0/m, z3.d, z1.d
	sel	z7.d, p1, z10.d, z6.d
	fmsb	z6.d, p0/m, z10.d, z5.d
	mov	z1.d, z2.d
	fmsb	z1.d, p0/m, z10.d, z6.d
	fmul	z10.d, p0/m, z10.d, z1.d
	sel	z1.d, p1, z10.d, z2.d
	ldr	z8, [sp, #7, mul vl]
	ldr	z9, [sp, #6, mul vl]
	ldr	z10, [sp, #5, mul vl]
	ldr	z11, [sp, #4, mul vl]
	ldr	z12, [sp, #3, mul vl]
	ldr	z13, [sp, #2, mul vl]
	ldr	z14, [sp, #1, mul vl]
	ldr	z15, [sp]
	fadd	z7.d, p0/m, z7.d, z1.d
	cmpeq	p0.d, p0/z, z0.d, z4.d
	sel	z0.d, p0, z0.d, z7.d
	addvl	sp, sp, #8
	ret
.LBB14_3:
	adrp	x9, .LCPI14_0
	ldr	d2, [x9, :lo12:.LCPI14_0]
	mov	z2.d, d2
	fcmgt	p2.d, p0/z, z2.d, z1.d
	cntp	x9, p1, p2.d
	cmp	x9, x8
	b.ne	.LBB14_5
// BB#4:
	adrp	x8, .LCPI14_6
	ldr	d1, [x8, :lo12:.LCPI14_6]
	adrp	x8, .LCPI14_7
	ldr	d2, [x8, :lo12:.LCPI14_7]
	adrp	x8, .LCPI14_8
	ldr	d3, [x8, :lo12:.LCPI14_8]
	adrp	x8, .LCPI14_9
	ldr	d4, [x8, :lo12:.LCPI14_9]
	adrp	x8, .LCPI14_10
	ldr	d7, [x8, :lo12:.LCPI14_10]
	mov	z1.d, d1
	mov	z6.d, z0.d
	mov	z5.d, d2
	mov	z3.d, d3
	fmul	z6.d, p0/m, z6.d, z1.d
	mov	z2.d, d4
	mov	z4.d, d7
	fcmlt	p1.d, p0/z, z0.d, #0.0
	fmov	z7.d, #0.50000000
	fmov	z10.d, #-0.50000000
	mov	z1.d, z3.d
	frintz	z6.d, p0/m, z6.d
	mov	z7.d, p1/m, z10.d
	fmul	z1.d, p0/m, z1.d, z0.d
	fmul	z6.d, p0/m, z6.d, z5.d
	mov	z5.d, z1.d
	fsub	z7.d, p0/m, z7.d, z6.d
	fnmsb	z3.d, p0/m, z0.d, z1.d
	fadd	z5.d, p0/m, z5.d, z7.d
	fmad	z2.d, p0/m, z0.d, z3.d
	mov	z3.d, z5.d
	mov	z12.d, z5.d
	fsub	z3.d, p0/m, z3.d, z1.d
	fsub	z12.d, p0/m, z12.d, z3.d
	fsub	z7.d, p0/m, z7.d, z3.d
	fsub	z1.d, p0/m, z1.d, z12.d
	fadd	z1.d, p0/m, z1.d, z7.d
	adrp	x8, .LCPI14_11
	fadd	z1.d, p0/m, z1.d, z2.d
	ldr	d8, [x8, :lo12:.LCPI14_11]
	fadd	z5.d, p0/m, z5.d, z1.d
	adrp	x8, .LCPI14_12
	mov	z11.d, z6.d
	frintz	z5.d, p0/m, z5.d
	ldr	d9, [x8, :lo12:.LCPI14_12]
	adrp	x8, .LCPI14_13
	mov	z2.d, z5.d
	fmad	z11.d, p0/m, z4.d, z0.d
	ldr	d10, [x8, :lo12:.LCPI14_13]
	fmul	z2.d, p0/m, z2.d, z4.d
	mov	z4.d, z11.d
	mov	z8.d, d8
	mov	z3.d, z6.d
	mov	z7.d, z5.d
	fadd	z4.d, p0/m, z4.d, z2.d
	fmul	z3.d, p0/m, z3.d, z8.d
	fmul	z7.d, p0/m, z7.d, z8.d
	mov	z8.d, z4.d
	mov	z9.d, d9
	mov	z12.d, z6.d
	fsub	z11.d, p0/m, z11.d, z4.d
	fadd	z8.d, p0/m, z8.d, z3.d
	fmul	z12.d, p0/m, z12.d, z9.d
	frinta	z1.d, p0/m, z5.d
	fadd	z6.d, p0/m, z6.d, z5.d
	fmul	z5.d, p0/m, z5.d, z9.d
	mov	z9.d, d10
	fadd	z11.d, p0/m, z11.d, z2.d
	mov	z2.d, z8.d
	fmul	z6.d, p0/m, z6.d, z9.d
	mov	z9.d, z8.d
	fsub	z2.d, p0/m, z2.d, z4.d
	fsub	z9.d, p0/m, z9.d, z2.d
	fsub	z3.d, p0/m, z3.d, z2.d
	mov	z10.d, z8.d
	fsub	z4.d, p0/m, z4.d, z9.d
	fadd	z10.d, p0/m, z10.d, z7.d
	fadd	z4.d, p0/m, z4.d, z3.d
	fadd	z4.d, p0/m, z4.d, z11.d
	mov	z11.d, z10.d
	mov	z2.d, z10.d
	fadd	z11.d, p0/m, z11.d, z12.d
	mov	z9.d, z10.d
	fsub	z2.d, p0/m, z2.d, z8.d
	fcvtzs	z3.s, p0/m, z1.d
	mov	z1.d, z11.d
	fsub	z9.d, p0/m, z9.d, z2.d
	fsub	z7.d, p0/m, z7.d, z2.d
	mov	z2.d, z11.d
	fsub	z1.d, p0/m, z1.d, z10.d
	fsub	z8.d, p0/m, z8.d, z9.d
	fsub	z2.d, p0/m, z2.d, z1.d
	fsub	z12.d, p0/m, z12.d, z1.d
	mov	z1.d, z11.d
	fadd	z8.d, p0/m, z8.d, z7.d
	fadd	z1.d, p0/m, z1.d, z5.d
	fadd	z8.d, p0/m, z8.d, z4.d
	mov	z4.d, z1.d
	mov	z7.d, z1.d
	fsub	z4.d, p0/m, z4.d, z11.d
	fsub	z10.d, p0/m, z10.d, z2.d
	mov	z2.d, z1.d
	fsub	z7.d, p0/m, z7.d, z4.d
	fadd	z10.d, p0/m, z10.d, z12.d
	fadd	z2.d, p0/m, z2.d, z6.d
	fsub	z5.d, p0/m, z5.d, z4.d
	fsub	z11.d, p0/m, z11.d, z7.d
	fsub	z1.d, p0/m, z1.d, z2.d
	fadd	z10.d, p0/m, z10.d, z8.d
	fadd	z11.d, p0/m, z11.d, z5.d
	fadd	z11.d, p0/m, z11.d, z10.d
	fadd	z1.d, p0/m, z1.d, z6.d
	fadd	z1.d, p0/m, z1.d, z11.d
	b	.LBB14_2
.LBB14_5:
	mov	z2.d, z0.d
	orr	w8, wzr, #0x7ff
	adrp	x9, .LCPI14_1
	lsr	z2.d, p0/m, z2.d, #32
	ldr	d3, [x9, :lo12:.LCPI14_1]
	orr	w9, wzr, #0x3ff
	mov	z5.s, w8
	lsr	z2.s, p0/m, z2.s, #20
	mov	z13.s, w9
	and	z2.s, p0/m, z2.s, z5.s
	mov	z4.s, #55               // =0x37
	sub	z2.s, p0/m, z2.s, z13.s
	adrp	x8, .LCPI14_3
	adrp	x9, .LCPI14_4
	sub	z2.s, p0/m, z2.s, z4.s
	mov	z6.d, d3
	ldr	d3, [x8, :lo12:.LCPI14_3]
	ldr	d14, [x9, :lo12:.LCPI14_4]
	mov	z4.d, z2.d
	asr	z4.s, p0/m, z4.s, #31
	adrp	x8, rempitabdp
	bic	z2.s, p0/m, z2.s, z4.s
	add	x8, x8, :lo12:rempitabdp
	adrp	x9, .LCPI14_2
	add	z2.s, p0/m, z2.s, z2.s
	mov	z3.d, d3
	mov	z5.d, d14
	ldr	d14, [x9, :lo12:.LCPI14_2]
	add	x9, x8, #8              // =8
	add	z2.s, p0/m, z2.s, z2.s
	ld1d	{z4.d}, p0/z, [x8, z2.d, lsl #3]
	ld1d	{z13.d}, p0/z, [x9, z2.d, lsl #3]
	add	x9, x8, #16             // =16
	fcmgt	p1.d, p0/z, z3.d, z1.d
	ld1d	{z3.d}, p0/z, [x9, z2.d, lsl #3]
	mov	z7.d, z0.d
	add	x8, x8, #24             // =24
	mov	z8.d, z0.d
	fcmeq	p2.d, p0/z, z1.d, z5.d
	ld1d	{z1.d}, p0/z, [x8, z2.d, lsl #3]
	fmul	z7.d, p0/m, z7.d, z4.d
	fmov	z9.d, #4.00000000
	mov	z2.d, z3.d
	fnmsb	z8.d, p0/m, z4.d, z7.d
	mov	z4.d, z7.d
	fmul	z2.d, p0/m, z2.d, z0.d
	fmul	z4.d, p0/m, z4.d, z9.d
	fmov	z10.d, #0.25000000
	fnmsb	z3.d, p0/m, z0.d, z2.d
	frinta	z4.d, p0/m, z4.d
	fmad	z1.d, p0/m, z0.d, z3.d
	mov	z3.d, z4.d
	fmul	z4.d, p0/m, z4.d, z10.d
	frinta	z5.d, p0/m, z7.d
	fsub	z7.d, p0/m, z7.d, z4.d
	mov	z4.d, z7.d
	mov	z11.d, z0.d
	fmul	z5.d, p0/m, z5.d, z9.d
	fadd	z4.d, p0/m, z4.d, z8.d
	mov	z12.d, z0.d
	fmul	z11.d, p0/m, z11.d, z13.d
	fsub	z3.d, p0/m, z3.d, z5.d
	fsub	z7.d, p0/m, z7.d, z4.d
	mov	z5.d, z4.d
	fnmsb	z12.d, p0/m, z13.d, z11.d
	fadd	z5.d, p0/m, z5.d, z11.d
	fadd	z7.d, p0/m, z7.d, z8.d
	mov	z8.d, z5.d
	fadd	z7.d, p0/m, z7.d, z12.d
	mov	z12.d, z5.d
	frinta	z13.d, p0/m, z5.d
	fmul	z12.d, p0/m, z12.d, z9.d
	fmul	z13.d, p0/m, z13.d, z9.d
	mov	z9.d, z5.d
	fsub	z8.d, p0/m, z8.d, z4.d
	fsub	z9.d, p0/m, z9.d, z8.d
	frinta	z12.d, p0/m, z12.d
	fsub	z11.d, p0/m, z11.d, z8.d
	fsub	z4.d, p0/m, z4.d, z9.d
	mov	z9.d, z12.d
	fmul	z12.d, p0/m, z12.d, z10.d
	fadd	z4.d, p0/m, z4.d, z11.d
	fsub	z9.d, p0/m, z9.d, z13.d
	fsub	z5.d, p0/m, z5.d, z12.d
	fadd	z4.d, p0/m, z4.d, z7.d
	fcvtzs	z7.s, p0/m, z9.d
	mov	z9.d, z5.d
	fcvtzs	z3.s, p0/m, z3.d
	fadd	z9.d, p0/m, z9.d, z4.d
	add	z3.s, p0/m, z3.s, z7.s
	mov	z7.d, z9.d
	fsub	z5.d, p0/m, z5.d, z9.d
	fadd	z7.d, p0/m, z7.d, z2.d
	fadd	z5.d, p0/m, z5.d, z4.d
	mov	z4.d, z7.d
	mov	z11.d, z7.d
	fsub	z4.d, p0/m, z4.d, z9.d
	fsub	z11.d, p0/m, z11.d, z4.d
	fsub	z2.d, p0/m, z2.d, z4.d
	fsub	z9.d, p0/m, z9.d, z11.d
	fadd	z5.d, p0/m, z5.d, z1.d
	fadd	z9.d, p0/m, z9.d, z2.d
	mov	z1.d, z7.d
	fadd	z9.d, p0/m, z9.d, z5.d
	fadd	z1.d, p0/m, z1.d, z9.d
	adrp	x9, .LCPI14_5
	mov	z2.d, z1.d
	mov	z8.d, d14
	ldr	d14, [x9, :lo12:.LCPI14_5]
	fsub	z7.d, p0/m, z7.d, z1.d
	mov	z4.d, z1.d
	fmul	z2.d, p0/m, z2.d, z6.d
	fadd	z7.d, p0/m, z7.d, z9.d
	fnmsb	z4.d, p0/m, z6.d, z2.d
	fmad	z7.d, p0/m, z6.d, z4.d
	fmad	z1.d, p0/m, z8.d, z7.d
	mov	z4.d, #0                // =0x0
	mov	z10.d, d14
	mov	z2.d, p1/m, z0.d
	mov	z1.d, p1/m, z4.d
	mov	z2.d, p2/m, z10.d
	mov	z1.d, p2/m, z10.d
	b	.LBB14_2
.Lfunc_end14:
	.size	xtan_u1, .Lfunc_end14-xtan_u1
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3               // -- Begin function xatan2
.LCPI15_0:
	.xword	-9223372036854775808    // double -0
.LCPI15_1:
	.xword	4551874125332297903     // double 2.0985007664581698E-4
.LCPI15_2:
	.xword	-4687178537079646881    // double -1.887960084630735E-5
.LCPI15_3:
	.xword	-4660628143588436518    // double -0.0011061183148667248
.LCPI15_4:
	.xword	4570678658339408928     // double 0.0037002674418871312
.LCPI15_5:
	.xword	-4647088512768188842    // double -0.0088989619588765549
.LCPI15_6:
	.xword	4580441652472914566     // double 0.016599329773529202
.LCPI15_7:
	.xword	-4640378844369203796    // double -0.025451762493231264
.LCPI15_8:
	.xword	4585029789846675246     // double 0.033785258000135307
.LCPI15_9:
	.xword	-4637336660062374344    // double -0.04076291912768365
.LCPI15_10:
	.xword	4586886203446023598     // double 0.046666715007784063
.LCPI15_11:
	.xword	-4635664265835950134    // double -0.052367485230348246
.LCPI15_12:
	.xword	4588629986310043170     // double 0.058766639292667358
.LCPI15_13:
	.xword	-4633904447353809952    // double -0.066657357936108053
.LCPI15_14:
	.xword	4590207231584936113     // double 0.076921953831176962
.LCPI15_15:
	.xword	-4632156932734910744    // double -0.090908995008245008
.LCPI15_16:
	.xword	4592670819607072671     // double 0.11111110564826142
.LCPI15_17:
	.xword	-4629057045568356165    // double -0.14285714266771329
.LCPI15_18:
	.xword	4596373779694205405     // double 0.19999999999659127
.LCPI15_19:
	.xword	-4623695617433709627    // double -0.33333333333331111
.LCPI15_20:
	.xword	4609753056924675352     // double 1.5707963267948966
.LCPI15_21:
	.xword	9218868437227405312     // double +Inf
.LCPI15_22:
	.xword	4605249457297304856     // double 0.78539816339744828
.LCPI15_23:
	.xword	4614256656552045848     // double 3.1415926535897931
.LCPI15_24:
	.xword	-1                      // double NaN
	.text
	.globl	xatan2
	.p2align	2
	.type	xatan2,@function
xatan2:                                 // @xatan2
	.cfi_startproc
// BB#0:
	addvl	sp, sp, #-8
	str	z8, [sp, #7, mul vl]
	str	z9, [sp, #6, mul vl]
	str	z10, [sp, #5, mul vl]
	str	z11, [sp, #4, mul vl]
	str	z12, [sp, #3, mul vl]
	str	z13, [sp, #2, mul vl]
	str	z14, [sp, #1, mul vl]
	str	z15, [sp]
.Lcfi113:                               // cfa = SP + 0 + VG * 64
	.cfi_escape 0x0f, 0x0e, 0x11, 0xc0, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi114:                               // cfi(Z8) = SP + 0 + VG * 56
	.cfi_escape 0x10, 0x68, 0x0d, 0x11, 0x38, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi115:                               // cfi(Z9) = SP + 0 + VG * 48
	.cfi_escape 0x10, 0x69, 0x0d, 0x11, 0x30, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi116:                               // cfi(Z10) = SP + 0 + VG * 40
	.cfi_escape 0x10, 0x6a, 0x0d, 0x11, 0x28, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi117:                               // cfi(Z11) = SP + 0 + VG * 32
	.cfi_escape 0x10, 0x6b, 0x0d, 0x11, 0x20, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi118:                               // cfi(Z12) = SP + 0 + VG * 24
	.cfi_escape 0x10, 0x6c, 0x0d, 0x11, 0x18, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi119:                               // cfi(Z13) = SP + 0 + VG * 16
	.cfi_escape 0x10, 0x6d, 0x0d, 0x11, 0x10, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi120:                               // cfi(Z14) = SP + 0 + VG * 8
	.cfi_escape 0x10, 0x6e, 0x0d, 0x11, 0x08, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi121:                               // cfi(Z15) = SP + 0 + VG * 0
	.cfi_escape 0x10, 0x6f, 0x06, 0x11, 0x00, 0x92, 0x1f, 0x00, 0x22
	adrp	x8, .LCPI15_0
	ldr	d2, [x8, :lo12:.LCPI15_0]
	adrp	x8, .LCPI15_1
	ldr	d6, [x8, :lo12:.LCPI15_1]
	adrp	x8, .LCPI15_2
	ldr	d5, [x8, :lo12:.LCPI15_2]
	adrp	x8, .LCPI15_20
	ldr	d7, [x8, :lo12:.LCPI15_20]
	adrp	x8, .LCPI15_21
	ldr	d8, [x8, :lo12:.LCPI15_21]
	adrp	x8, .LCPI15_23
	ldr	d9, [x8, :lo12:.LCPI15_23]
	ptrue	p0.b
	mov	z2.d, d2
	fabs	z13.d, p0/m, z1.d
	fcmeq	p2.d, p0/z, z1.d, #0.0
	fcmne	p1.d, p0/z, z1.d, z1.d
	fcmne	p3.d, p0/z, z0.d, z0.d
	and	z1.s, p0/m, z1.s, z2.s
	mov	z3.s, #-2               // =0xfffffffffffffffe
	orr	p1.b, p0/z, p1.b, p3.b
	cmpeq	p3.d, p0/z, z1.d, z2.d
	mov	z6.d, d6
	mov	z5.d, d5
	mov	z7.d, d7
	mov	z8.d, d8
	mov	z9.d, d9
	movprfx	z14.s, p3/z, z3.s
	and	z14.s, p3/m, z14.s, z3.s
	mov	z4.s, #1                // =0x1
	fabs	z12.d, p0/m, z0.d
	movprfx	z3.d, p3/z, z9.d
	and	z3.d, p3/m, z3.d, z9.d
	mov	z9.d, z14.d
	fcmgt	p3.d, p0/z, z12.d, z13.d
	add	z9.s, p0/m, z9.s, z4.s
	fneg	z4.d, p0/m, z13.d
	adrp	x8, .LCPI15_3
	sel	z4.d, p3, z4.d, z12.d
	sel	z9.s, p3, z9.s, z14.s
	fcmeq	p3.d, p0/z, z13.d, z8.d
	mov	z14.d, z7.d
	fmax	z13.d, p0/m, z13.d, z12.d
	ldr	d10, [x8, :lo12:.LCPI15_3]
	eor	z14.s, p0/m, z14.s, z1.s
	fdiv	z4.d, p0/m, z4.d, z13.d
	mov	z13.d, z1.d
	orr	z13.s, p0/m, z13.s, z14.s
	adrp	x8, .LCPI15_4
	movprfx	z15.d, p3/z, z13.d
	and	z15.d, p3/m, z15.d, z13.d
	mov	z13.d, z4.d
	ldr	d11, [x8, :lo12:.LCPI15_4]
	adrp	x8, .LCPI15_5
	fmul	z13.d, p0/m, z13.d, z13.d
	fmad	z5.d, p0/m, z13.d, z6.d
	mov	z6.d, d10
	ldr	d10, [x8, :lo12:.LCPI15_5]
	adrp	x8, .LCPI15_6
	fmad	z5.d, p0/m, z13.d, z6.d
	mov	z6.d, d11
	ldr	d11, [x8, :lo12:.LCPI15_6]
	adrp	x8, .LCPI15_7
	fmad	z5.d, p0/m, z13.d, z6.d
	mov	z6.d, d10
	ldr	d10, [x8, :lo12:.LCPI15_7]
	adrp	x8, .LCPI15_8
	fmad	z5.d, p0/m, z13.d, z6.d
	mov	z6.d, d11
	ldr	d11, [x8, :lo12:.LCPI15_8]
	adrp	x8, .LCPI15_9
	fmad	z5.d, p0/m, z13.d, z6.d
	mov	z6.d, d10
	ldr	d10, [x8, :lo12:.LCPI15_9]
	adrp	x8, .LCPI15_10
	fmad	z5.d, p0/m, z13.d, z6.d
	mov	z6.d, d11
	ldr	d11, [x8, :lo12:.LCPI15_10]
	adrp	x8, .LCPI15_11
	fmad	z5.d, p0/m, z13.d, z6.d
	mov	z6.d, d10
	ldr	d10, [x8, :lo12:.LCPI15_11]
	adrp	x8, .LCPI15_12
	fmad	z5.d, p0/m, z13.d, z6.d
	mov	z6.d, d11
	ldr	d11, [x8, :lo12:.LCPI15_12]
	adrp	x8, .LCPI15_13
	fmad	z5.d, p0/m, z13.d, z6.d
	mov	z6.d, d10
	ldr	d10, [x8, :lo12:.LCPI15_13]
	adrp	x8, .LCPI15_14
	fmad	z5.d, p0/m, z13.d, z6.d
	mov	z6.d, d11
	ldr	d11, [x8, :lo12:.LCPI15_14]
	adrp	x8, .LCPI15_15
	fmad	z5.d, p0/m, z13.d, z6.d
	mov	z6.d, d10
	ldr	d10, [x8, :lo12:.LCPI15_15]
	adrp	x8, .LCPI15_16
	fmad	z5.d, p0/m, z13.d, z6.d
	mov	z6.d, d11
	ldr	d11, [x8, :lo12:.LCPI15_16]
	adrp	x8, .LCPI15_17
	fmad	z5.d, p0/m, z13.d, z6.d
	mov	z6.d, d10
	ldr	d10, [x8, :lo12:.LCPI15_17]
	adrp	x8, .LCPI15_18
	fmad	z5.d, p0/m, z13.d, z6.d
	mov	z6.d, d11
	ldr	d11, [x8, :lo12:.LCPI15_18]
	adrp	x8, .LCPI15_19
	fmad	z5.d, p0/m, z13.d, z6.d
	mov	z6.d, d10
	ldr	d10, [x8, :lo12:.LCPI15_19]
	fmad	z5.d, p0/m, z13.d, z6.d
	mov	z6.d, d11
	fmad	z5.d, p0/m, z13.d, z6.d
	mov	z6.d, d10
	fmad	z5.d, p0/m, z13.d, z6.d
	adrp	x8, .LCPI15_22
	fmul	z13.d, p0/m, z13.d, z5.d
	ldr	d5, [x8, :lo12:.LCPI15_22]
	fmad	z4.d, p0/m, z13.d, z4.d
	scvtf	z6.d, p0/m, z9.s
	mov	z14.d, z7.d
	mov	z5.d, d5
	fmad	z6.d, p0/m, z7.d, z4.d
	eor	z5.s, p0/m, z5.s, z1.s
	fsub	z14.d, p0/m, z14.d, z15.d
	adrp	x8, .LCPI15_24
	orr	p2.b, p0/z, p3.b, p2.b
	eor	z6.s, p0/m, z6.s, z1.s
	orr	z1.s, p0/m, z1.s, z5.s
	sel	z4.d, p2, z14.d, z6.d
	ldr	d6, [x8, :lo12:.LCPI15_24]
	movprfx	z5.d, p3/z, z1.d
	and	z5.d, p3/m, z5.d, z1.d
	fcmeq	p3.d, p0/z, z12.d, z8.d
	fsub	z7.d, p0/m, z7.d, z5.d
	fcmeq	p2.d, p0/z, z0.d, #0.0
	sel	z1.d, p3, z7.d, z4.d
	and	z0.s, p0/m, z0.s, z2.s
	mov	z1.d, p2/m, z3.d
	eor	z1.s, p0/m, z1.s, z0.s
	mov	z0.d, d6
	ldr	z8, [sp, #7, mul vl]
	ldr	z9, [sp, #6, mul vl]
	ldr	z10, [sp, #5, mul vl]
	ldr	z11, [sp, #4, mul vl]
	ldr	z12, [sp, #3, mul vl]
	ldr	z13, [sp, #2, mul vl]
	ldr	z14, [sp, #1, mul vl]
	ldr	z15, [sp]
	sel	z0.d, p1, z0.d, z1.d
	addvl	sp, sp, #8
	ret
.Lfunc_end15:
	.size	xatan2, .Lfunc_end15-xatan2
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3               // -- Begin function xatan2_u1
.LCPI16_0:
	.xword	1125899906842625        // double 5.5626846462680084E-309
.LCPI16_1:
	.xword	4845873199050653696     // double 9007199254740992
.LCPI16_2:
	.xword	-9223372036854775808    // double -0
.LCPI16_3:
	.xword	-4674605428877306162    // double -1.2562064996728687E-4
.LCPI16_4:
	.xword	4532392380493917810     // double 1.0629848419144875E-5
.LCPI16_5:
	.xword	4559647019150142872     // double 7.0557664296393412E-4
.LCPI16_6:
	.xword	-4655417988663931666    // double -0.0025186561449871336
.LCPI16_7:
	.xword	4574100926092976051     // double 0.0064626289903699117
.LCPI16_8:
	.xword	-4644823499662713419    // double -0.012828133366339903
.LCPI16_9:
	.xword	4581653128041526048     // double 0.02080247999241458
.LCPI16_10:
	.xword	-4639384889991748633    // double -0.028900234478474032
.LCPI16_11:
	.xword	4585345869402545117     // double 0.035978500503510459
.LCPI16_12:
	.xword	-4637180199884290697    // double -0.041848579703592508
.LCPI16_13:
	.xword	4586946383953655974     // double 0.047084301165328399
.LCPI16_14:
	.xword	-4635646404800717010    // double -0.052491421058844842
.LCPI16_15:
	.xword	4588634024389408379     // double 0.0587946590969581
.LCPI16_16:
	.xword	-4633904106482351402    // double -0.06666208847787955
.LCPI16_17:
	.xword	4590207273320582416     // double 0.076922533029620376
.LCPI16_18:
	.xword	-4632156929184698388    // double -0.090909044277338757
.LCPI16_19:
	.xword	4592670819803691531     // double 0.11111110837689624
.LCPI16_20:
	.xword	-4629057045565165625    // double -0.14285714275626857
.LCPI16_21:
	.xword	4596373779694255344     // double 0.19999999999797735
.LCPI16_22:
	.xword	-4623695617433709510    // double -0.33333333333331761
.LCPI16_23:
	.xword	4609753056924675352     // double 1.5707963267948966
.LCPI16_24:
	.xword	4364452196894661639     // double 6.123233995736766E-17
.LCPI16_25:
	.xword	9218868437227405312     // double +Inf
.LCPI16_26:
	.xword	4605249457297304856     // double 0.78539816339744828
.LCPI16_27:
	.xword	4614256656552045848     // double 3.1415926535897931
.LCPI16_28:
	.xword	-1                      // double NaN
	.text
	.globl	xatan2_u1
	.p2align	2
	.type	xatan2_u1,@function
xatan2_u1:                              // @xatan2_u1
	.cfi_startproc
// BB#0:
	addvl	sp, sp, #-9
	str	z8, [sp, #8, mul vl]
	str	z9, [sp, #7, mul vl]
	str	z10, [sp, #6, mul vl]
	str	z11, [sp, #5, mul vl]
	str	z12, [sp, #4, mul vl]
	str	z13, [sp, #3, mul vl]
	str	z14, [sp, #2, mul vl]
	str	z15, [sp, #1, mul vl]
	str	z16, [sp]
	addvl	sp, sp, #-1
	str	p4, [sp, #7, mul vl]
.Lcfi122:                               // cfa = SP + 0 + VG * 80
	.cfi_escape 0x0f, 0x0e, 0x11, 0xd0, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi123:                               // cfi(Z8) = SP + 0 + VG * 72
	.cfi_escape 0x10, 0x68, 0x0e, 0x11, 0xc8, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi124:                               // cfi(Z9) = SP + 0 + VG * 64
	.cfi_escape 0x10, 0x69, 0x0e, 0x11, 0xc0, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi125:                               // cfi(Z10) = SP + 0 + VG * 56
	.cfi_escape 0x10, 0x6a, 0x0d, 0x11, 0x38, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi126:                               // cfi(Z11) = SP + 0 + VG * 48
	.cfi_escape 0x10, 0x6b, 0x0d, 0x11, 0x30, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi127:                               // cfi(Z12) = SP + 0 + VG * 40
	.cfi_escape 0x10, 0x6c, 0x0d, 0x11, 0x28, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi128:                               // cfi(Z13) = SP + 0 + VG * 32
	.cfi_escape 0x10, 0x6d, 0x0d, 0x11, 0x20, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi129:                               // cfi(Z14) = SP + 0 + VG * 24
	.cfi_escape 0x10, 0x6e, 0x0d, 0x11, 0x18, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi130:                               // cfi(Z15) = SP + 0 + VG * 16
	.cfi_escape 0x10, 0x6f, 0x0d, 0x11, 0x10, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi131:                               // cfi(Z16) = SP + 0 + VG * 8
	.cfi_escape 0x10, 0x70, 0x0d, 0x11, 0x08, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi132:                               // cfi(P4) = SP + 0 + VG * 7
	.cfi_escape 0x10, 0x34, 0x0d, 0x11, 0x07, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
	adrp	x8, .LCPI16_0
	ldr	d2, [x8, :lo12:.LCPI16_0]
	adrp	x8, .LCPI16_1
	ldr	d9, [x8, :lo12:.LCPI16_1]
	adrp	x8, .LCPI16_2
	ptrue	p0.b
	mov	z10.d, d2
	ldr	d2, [x8, :lo12:.LCPI16_2]
	mov	z7.d, z1.d
	fabs	z11.d, p0/m, z1.d
	mov	z9.d, d9
	mov	z8.d, z0.d
	fcmgt	p1.d, p0/z, z10.d, z11.d
	fmul	z7.d, p0/m, z7.d, z9.d
	fmul	z8.d, p0/m, z8.d, z9.d
	sel	z7.d, p1, z7.d, z1.d
	mov	z2.d, d2
	mov	z0.d, p1/m, z8.d
	fcmlt	p1.d, p0/z, z7.d, #0.0
	movprfx	z9.d, p1/z, z2.d
	and	z9.d, p1/m, z9.d, z2.d
	mov	z5.s, #0                // =0x0
	mov	z10.d, z9.d
	fabs	z1.d, p0/m, z0.d
	fabs	z8.d, p0/m, z7.d
	fcmeq	p2.d, p0/z, z7.d, #0.0
	fcmne	p3.d, p0/z, z7.d, z7.d
	fcmne	p4.d, p0/z, z0.d, z0.d
	eor	z9.s, p0/m, z9.s, z5.s
	eor	z10.s, p0/m, z10.s, z7.s
	and	z7.s, p0/m, z7.s, z2.s
	mov	z3.s, #-2               // =0xfffffffffffffffe
	mov	z4.d, #0                // =0x0
	orr	p1.b, p0/z, p3.b, p4.b
	fneg	z5.d, p0/m, z9.d
	fcmgt	p4.d, p0/z, z1.d, z10.d
	cmpeq	p3.d, p0/z, z7.d, z2.d
	sel	z12.d, p4, z5.d, z4.d
	movprfx	z5.s, p3/z, z3.s
	and	z5.s, p3/m, z5.s, z3.s
	mov	z6.s, #1                // =0x1
	mov	z3.d, z5.d
	add	z3.s, p0/m, z3.s, z6.s
	adrp	x8, .LCPI16_3
	sel	z14.s, p4, z3.s, z5.s
	ldr	d3, [x8, :lo12:.LCPI16_3]
	adrp	x8, .LCPI16_4
	fneg	z11.d, p0/m, z10.d
	mov	z10.d, p4/m, z1.d
	ldr	d6, [x8, :lo12:.LCPI16_4]
	adrp	x8, .LCPI16_23
	sel	z11.d, p4, z11.d, z1.d
	sel	z13.d, p4, z4.d, z9.d
	fmov	z5.d, #1.00000000
	mov	z15.d, d3
	ldr	d3, [x8, :lo12:.LCPI16_23]
	mov	z9.d, z10.d
	mov	z4.d, z11.d
	fdivr	z9.d, p0/m, z9.d, z5.d
	adrp	x8, .LCPI16_24
	fmul	z4.d, p0/m, z4.d, z9.d
	mov	z16.d, z9.d
	fnmsb	z16.d, p0/m, z11.d, z4.d
	mov	z11.d, d6
	ldr	d6, [x8, :lo12:.LCPI16_24]
	fmsb	z10.d, p0/m, z9.d, z5.d
	mov	z3.d, d3
	fmsb	z13.d, p0/m, z9.d, z10.d
	fmad	z12.d, p0/m, z9.d, z16.d
	mov	z9.d, z3.d
	mov	z10.d, z4.d
	scvtf	z14.d, p0/m, z14.s
	fmad	z10.d, p0/m, z13.d, z12.d
	mov	z12.d, z3.d
	fmul	z9.d, p0/m, z9.d, z14.d
	mov	z6.d, d6
	mov	z13.d, z4.d
	fnmsb	z12.d, p0/m, z14.d, z9.d
	fmad	z6.d, p0/m, z14.d, z12.d
	mov	z12.d, z4.d
	mov	z14.d, z4.d
	fmul	z13.d, p0/m, z13.d, z13.d
	fadd	z12.d, p0/m, z12.d, z12.d
	fnmsb	z14.d, p0/m, z14.d, z13.d
	fmad	z12.d, p0/m, z10.d, z14.d
	mov	z14.d, z13.d
	adrp	x8, .LCPI16_5
	fadd	z14.d, p0/m, z14.d, z12.d
	fmad	z11.d, p0/m, z14.d, z15.d
	ldr	d15, [x8, :lo12:.LCPI16_5]
	adrp	x8, .LCPI16_6
	ldr	d16, [x8, :lo12:.LCPI16_6]
	adrp	x8, .LCPI16_7
	fsub	z13.d, p0/m, z13.d, z14.d
	fadd	z13.d, p0/m, z13.d, z12.d
	mov	z12.d, d15
	ldr	d15, [x8, :lo12:.LCPI16_7]
	adrp	x8, .LCPI16_8
	fmad	z11.d, p0/m, z14.d, z12.d
	mov	z12.d, d16
	ldr	d16, [x8, :lo12:.LCPI16_8]
	adrp	x8, .LCPI16_9
	fmad	z11.d, p0/m, z14.d, z12.d
	mov	z12.d, d15
	ldr	d15, [x8, :lo12:.LCPI16_9]
	adrp	x8, .LCPI16_10
	fmad	z11.d, p0/m, z14.d, z12.d
	mov	z12.d, d16
	ldr	d16, [x8, :lo12:.LCPI16_10]
	adrp	x8, .LCPI16_11
	fmad	z11.d, p0/m, z14.d, z12.d
	mov	z12.d, d15
	ldr	d15, [x8, :lo12:.LCPI16_11]
	adrp	x8, .LCPI16_12
	fmad	z11.d, p0/m, z14.d, z12.d
	mov	z12.d, d16
	ldr	d16, [x8, :lo12:.LCPI16_12]
	adrp	x8, .LCPI16_13
	fmad	z11.d, p0/m, z14.d, z12.d
	mov	z12.d, d15
	ldr	d15, [x8, :lo12:.LCPI16_13]
	adrp	x8, .LCPI16_14
	fmad	z11.d, p0/m, z14.d, z12.d
	mov	z12.d, d16
	ldr	d16, [x8, :lo12:.LCPI16_14]
	adrp	x8, .LCPI16_15
	fmad	z11.d, p0/m, z14.d, z12.d
	mov	z12.d, d15
	ldr	d15, [x8, :lo12:.LCPI16_15]
	adrp	x8, .LCPI16_16
	fmad	z11.d, p0/m, z14.d, z12.d
	mov	z12.d, d16
	ldr	d16, [x8, :lo12:.LCPI16_16]
	adrp	x8, .LCPI16_17
	fmad	z11.d, p0/m, z14.d, z12.d
	mov	z12.d, d15
	ldr	d15, [x8, :lo12:.LCPI16_17]
	adrp	x8, .LCPI16_18
	fmad	z11.d, p0/m, z14.d, z12.d
	mov	z12.d, d16
	ldr	d16, [x8, :lo12:.LCPI16_18]
	adrp	x8, .LCPI16_19
	fmad	z11.d, p0/m, z14.d, z12.d
	mov	z12.d, d15
	ldr	d15, [x8, :lo12:.LCPI16_19]
	adrp	x8, .LCPI16_20
	fmad	z11.d, p0/m, z14.d, z12.d
	mov	z12.d, d16
	ldr	d16, [x8, :lo12:.LCPI16_20]
	adrp	x8, .LCPI16_21
	fmad	z11.d, p0/m, z14.d, z12.d
	mov	z12.d, d15
	ldr	d15, [x8, :lo12:.LCPI16_21]
	adrp	x8, .LCPI16_22
	fmad	z11.d, p0/m, z14.d, z12.d
	mov	z12.d, d16
	ldr	d16, [x8, :lo12:.LCPI16_22]
	fmad	z11.d, p0/m, z14.d, z12.d
	mov	z12.d, d15
	fmad	z11.d, p0/m, z14.d, z12.d
	mov	z15.d, d16
	fmad	z11.d, p0/m, z14.d, z15.d
	mov	z15.d, z14.d
	fmul	z15.d, p0/m, z15.d, z11.d
	mov	z12.d, z5.d
	fnmsb	z14.d, p0/m, z11.d, z15.d
	fmad	z13.d, p0/m, z11.d, z14.d
	mov	z11.d, z4.d
	fadd	z12.d, p0/m, z12.d, z15.d
	mov	z14.d, z4.d
	fmul	z11.d, p0/m, z11.d, z12.d
	fnmsb	z14.d, p0/m, z12.d, z11.d
	adrp	x8, .LCPI16_25
	fmad	z10.d, p0/m, z12.d, z14.d
	fsub	z5.d, p0/m, z5.d, z12.d
	ldr	d12, [x8, :lo12:.LCPI16_25]
	adrp	x8, .LCPI16_27
	ldr	d14, [x8, :lo12:.LCPI16_27]
	fadd	z5.d, p0/m, z5.d, z15.d
	fadd	z5.d, p0/m, z5.d, z13.d
	mov	z12.d, d12
	fmad	z4.d, p0/m, z5.d, z10.d
	mov	z5.d, d14
	mov	z14.d, z3.d
	movprfx	z15.d, p3/z, z5.d
	and	z15.d, p3/m, z15.d, z5.d
	eor	z14.s, p0/m, z14.s, z7.s
	mov	z5.d, z7.d
	fcmeq	p3.d, p0/z, z8.d, z12.d
	orr	z5.s, p0/m, z5.s, z14.s
	adrp	x8, .LCPI16_26
	movprfx	z14.d, p3/z, z5.d
	and	z14.d, p3/m, z14.d, z5.d
	mov	z5.d, z9.d
	ldr	d13, [x8, :lo12:.LCPI16_26]
	fadd	z5.d, p0/m, z5.d, z11.d
	fsub	z9.d, p0/m, z9.d, z5.d
	fadd	z9.d, p0/m, z9.d, z11.d
	fadd	z9.d, p0/m, z9.d, z6.d
	mov	z11.d, d13
	fadd	z9.d, p0/m, z9.d, z4.d
	mov	z8.d, z3.d
	fadd	z5.d, p0/m, z5.d, z9.d
	eor	z11.s, p0/m, z11.s, z7.s
	adrp	x8, .LCPI16_28
	fsub	z8.d, p0/m, z8.d, z14.d
	orr	p2.b, p0/z, p3.b, p2.b
	eor	z5.s, p0/m, z5.s, z7.s
	orr	z7.s, p0/m, z7.s, z11.s
	ldr	d10, [x8, :lo12:.LCPI16_28]
	sel	z4.d, p2, z8.d, z5.d
	fcmeq	p2.d, p0/z, z0.d, #0.0
	and	z0.s, p0/m, z0.s, z2.s
	movprfx	z2.d, p3/z, z7.d
	and	z2.d, p3/m, z2.d, z7.d
	fcmeq	p3.d, p0/z, z1.d, z12.d
	fsub	z3.d, p0/m, z3.d, z2.d
	sel	z1.d, p3, z3.d, z4.d
	mov	z1.d, p2/m, z15.d
	eor	z1.s, p0/m, z1.s, z0.s
	mov	z0.d, d10
	ldr	p4, [sp, #7, mul vl]
	ldr	z8, [sp, #9, mul vl]
	ldr	z9, [sp, #8, mul vl]
	ldr	z10, [sp, #7, mul vl]
	ldr	z11, [sp, #6, mul vl]
	ldr	z12, [sp, #5, mul vl]
	ldr	z13, [sp, #4, mul vl]
	ldr	z14, [sp, #3, mul vl]
	ldr	z15, [sp, #2, mul vl]
	ldr	z16, [sp, #1, mul vl]
	sel	z0.d, p1, z0.d, z1.d
	addvl	sp, sp, #10
	ret
.Lfunc_end16:
	.size	xatan2_u1, .Lfunc_end16-xatan2_u1
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3               // -- Begin function xasin
.LCPI17_0:
	.xword	-4643155246543189272    // double -0.015819182433299966
.LCPI17_1:
	.xword	4584717149024717383     // double 0.031615876506539346
.LCPI17_2:
	.xword	4581217316443690818     // double 0.019290454772679107
.LCPI17_3:
	.xword	4574266310937181822     // double 0.0066060774762771706
.LCPI17_4:
	.xword	4578159698209995631     // double 0.012153605255773773
.LCPI17_5:
	.xword	4579159019780983292     // double 0.013887151845016092
.LCPI17_6:
	.xword	4580660776774059698     // double 0.017359569912236146
.LCPI17_7:
	.xword	4582105442732783182     // double 0.022371761819320483
.LCPI17_8:
	.xword	4584414224960034234     // double 0.030381959280381322
.LCPI17_9:
	.xword	4586594534741754547     // double 0.044642856813771024
.LCPI17_10:
	.xword	4590068740216282320     // double 0.075000000003785816
.LCPI17_11:
	.xword	4595172819793695476     // double 0.16666666666664975
.LCPI17_12:
	.xword	4609753056924675352     // double 1.5707963267948966
.LCPI17_13:
	.xword	-9223372036854775808    // double -0
	.text
	.globl	xasin
	.p2align	2
	.type	xasin,@function
xasin:                                  // @xasin
	.cfi_startproc
// BB#0:
	addvl	sp, sp, #-3
	str	z8, [sp, #2, mul vl]
	str	z9, [sp, #1, mul vl]
	str	z10, [sp]
.Lcfi133:                               // cfa = SP + 0 + VG * 24
	.cfi_escape 0x0f, 0x0d, 0x11, 0x18, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi134:                               // cfi(Z8) = SP + 0 + VG * 16
	.cfi_escape 0x10, 0x68, 0x0d, 0x11, 0x10, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi135:                               // cfi(Z9) = SP + 0 + VG * 8
	.cfi_escape 0x10, 0x69, 0x0d, 0x11, 0x08, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi136:                               // cfi(Z10) = SP + 0 + VG * 0
	.cfi_escape 0x10, 0x6a, 0x06, 0x11, 0x00, 0x92, 0x1f, 0x00, 0x22
	adrp	x8, .LCPI17_0
	ldr	d1, [x8, :lo12:.LCPI17_0]
	adrp	x8, .LCPI17_1
	ldr	d2, [x8, :lo12:.LCPI17_1]
	adrp	x8, .LCPI17_2
	ldr	d3, [x8, :lo12:.LCPI17_2]
	adrp	x8, .LCPI17_3
	ldr	d4, [x8, :lo12:.LCPI17_3]
	adrp	x8, .LCPI17_4
	ptrue	p0.b
	ldr	d5, [x8, :lo12:.LCPI17_4]
	adrp	x8, .LCPI17_5
	fmov	z8.d, #1.00000000
	ldr	d9, [x8, :lo12:.LCPI17_5]
	fabs	z10.d, p0/m, z0.d
	fmov	z6.d, #0.50000000
	mov	z7.d, z0.d
	fsub	z8.d, p0/m, z8.d, z10.d
	fcmgt	p1.d, p0/z, z6.d, z10.d
	fmul	z7.d, p0/m, z7.d, z7.d
	fmul	z8.d, p0/m, z8.d, #0.5
	mov	z1.d, d1
	mov	z2.d, d2
	adrp	x8, .LCPI17_6
	sel	z7.d, p1, z7.d, z8.d
	mov	z3.d, d3
	mov	z4.d, d4
	mov	z5.d, d5
	mov	z6.d, d9
	ldr	d9, [x8, :lo12:.LCPI17_6]
	adrp	x8, .LCPI17_7
	fsqrt	z8.d, p0/m, z7.d
	fmad	z2.d, p0/m, z7.d, z1.d
	mov	z8.d, p1/m, z10.d
	ldr	d10, [x8, :lo12:.LCPI17_7]
	adrp	x8, .LCPI17_8
	fmad	z2.d, p0/m, z7.d, z3.d
	ldr	d3, [x8, :lo12:.LCPI17_8]
	fmad	z2.d, p0/m, z7.d, z4.d
	fmad	z2.d, p0/m, z7.d, z5.d
	mov	z9.d, d9
	adrp	x8, .LCPI17_9
	fmad	z2.d, p0/m, z7.d, z6.d
	mov	z1.d, d10
	ldr	d4, [x8, :lo12:.LCPI17_9]
	adrp	x8, .LCPI17_10
	fmad	z2.d, p0/m, z7.d, z9.d
	mov	z3.d, d3
	ldr	d5, [x8, :lo12:.LCPI17_10]
	fmad	z2.d, p0/m, z7.d, z1.d
	adrp	x8, .LCPI17_11
	fmad	z2.d, p0/m, z7.d, z3.d
	ldr	d3, [x8, :lo12:.LCPI17_11]
	mov	z4.d, d4
	mov	z1.d, d5
	fmad	z2.d, p0/m, z7.d, z4.d
	adrp	x8, .LCPI17_12
	fmad	z2.d, p0/m, z7.d, z1.d
	mov	z1.d, d3
	ldr	d3, [x8, :lo12:.LCPI17_12]
	adrp	x8, .LCPI17_13
	fmad	z2.d, p0/m, z7.d, z1.d
	mov	z1.d, z8.d
	ldr	d4, [x8, :lo12:.LCPI17_13]
	fmul	z1.d, p0/m, z1.d, z7.d
	fmad	z2.d, p0/m, z1.d, z8.d
	mov	z3.d, d3
	fmov	z1.d, #-2.00000000
	mov	z5.d, z2.d
	fmad	z5.d, p0/m, z1.d, z3.d
	mov	z3.d, d4
	ldr	z8, [sp, #2, mul vl]
	ldr	z9, [sp, #1, mul vl]
	ldr	z10, [sp]
	sel	z1.d, p1, z2.d, z5.d
	and	z0.s, p0/m, z0.s, z3.s
	eor	z1.s, p0/m, z1.s, z0.s
	mov	z0.d, z1.d
	addvl	sp, sp, #3
	ret
.Lfunc_end17:
	.size	xasin, .Lfunc_end17-xasin
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3               // -- Begin function xasin_u1
.LCPI18_0:
	.xword	-4643155246543189272    // double -0.015819182433299966
.LCPI18_1:
	.xword	4584717149024717383     // double 0.031615876506539346
.LCPI18_2:
	.xword	4581217316443690818     // double 0.019290454772679107
.LCPI18_3:
	.xword	4574266310937181822     // double 0.0066060774762771706
.LCPI18_4:
	.xword	4578159698209995631     // double 0.012153605255773773
.LCPI18_5:
	.xword	4579159019780983292     // double 0.013887151845016092
.LCPI18_6:
	.xword	4580660776774059698     // double 0.017359569912236146
.LCPI18_7:
	.xword	4582105442732783182     // double 0.022371761819320483
.LCPI18_8:
	.xword	4584414224960034234     // double 0.030381959280381322
.LCPI18_9:
	.xword	4586594534741754547     // double 0.044642856813771024
.LCPI18_10:
	.xword	4590068740216282320     // double 0.075000000003785816
.LCPI18_11:
	.xword	4595172819793695476     // double 0.16666666666664975
.LCPI18_12:
	.xword	4605249457297304856     // double 0.78539816339744828
.LCPI18_13:
	.xword	4359948597267291143     // double 3.061616997868383E-17
.LCPI18_14:
	.xword	-9223372036854775808    // double -0
	.text
	.globl	xasin_u1
	.p2align	2
	.type	xasin_u1,@function
xasin_u1:                               // @xasin_u1
	.cfi_startproc
// BB#0:
	addvl	sp, sp, #-10
	str	z8, [sp, #9, mul vl]
	str	z9, [sp, #8, mul vl]
	str	z10, [sp, #7, mul vl]
	str	z11, [sp, #6, mul vl]
	str	z12, [sp, #5, mul vl]
	str	z13, [sp, #4, mul vl]
	str	z14, [sp, #3, mul vl]
	str	z15, [sp, #2, mul vl]
	str	z16, [sp, #1, mul vl]
	str	z17, [sp]
.Lcfi137:                               // cfa = SP + 0 + VG * 80
	.cfi_escape 0x0f, 0x0e, 0x11, 0xd0, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi138:                               // cfi(Z8) = SP + 0 + VG * 72
	.cfi_escape 0x10, 0x68, 0x0e, 0x11, 0xc8, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi139:                               // cfi(Z9) = SP + 0 + VG * 64
	.cfi_escape 0x10, 0x69, 0x0e, 0x11, 0xc0, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi140:                               // cfi(Z10) = SP + 0 + VG * 56
	.cfi_escape 0x10, 0x6a, 0x0d, 0x11, 0x38, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi141:                               // cfi(Z11) = SP + 0 + VG * 48
	.cfi_escape 0x10, 0x6b, 0x0d, 0x11, 0x30, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi142:                               // cfi(Z12) = SP + 0 + VG * 40
	.cfi_escape 0x10, 0x6c, 0x0d, 0x11, 0x28, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi143:                               // cfi(Z13) = SP + 0 + VG * 32
	.cfi_escape 0x10, 0x6d, 0x0d, 0x11, 0x20, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi144:                               // cfi(Z14) = SP + 0 + VG * 24
	.cfi_escape 0x10, 0x6e, 0x0d, 0x11, 0x18, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi145:                               // cfi(Z15) = SP + 0 + VG * 16
	.cfi_escape 0x10, 0x6f, 0x0d, 0x11, 0x10, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi146:                               // cfi(Z16) = SP + 0 + VG * 8
	.cfi_escape 0x10, 0x70, 0x0d, 0x11, 0x08, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi147:                               // cfi(Z17) = SP + 0 + VG * 0
	.cfi_escape 0x10, 0x71, 0x06, 0x11, 0x00, 0x92, 0x1f, 0x00, 0x22
	ptrue	p0.b
	fmov	z9.d, #1.00000000
	fabs	z11.d, p0/m, z0.d
	mov	z12.d, z9.d
	fmov	z7.d, #0.50000000
	mov	z8.d, z0.d
	fsub	z12.d, p0/m, z12.d, z11.d
	fmul	z8.d, p0/m, z8.d, z8.d
	fcmgt	p1.d, p0/z, z7.d, z11.d
	fmul	z12.d, p0/m, z12.d, #0.5
	sel	z7.d, p1, z8.d, z12.d
	adrp	x8, .LCPI18_0
	fsqrt	z8.d, p0/m, z7.d
	ldr	d1, [x8, :lo12:.LCPI18_0]
	adrp	x8, .LCPI18_1
	mov	z14.d, z8.d
	ldr	d2, [x8, :lo12:.LCPI18_1]
	mov	z12.d, z7.d
	fmul	z14.d, p0/m, z14.d, z14.d
	fadd	z12.d, p0/m, z12.d, z14.d
	adrp	x8, .LCPI18_2
	mov	z16.d, z12.d
	ldr	d4, [x8, :lo12:.LCPI18_2]
	adrp	x8, .LCPI18_3
	mov	z15.d, z8.d
	mov	z17.d, z12.d
	fsub	z16.d, p0/m, z16.d, z7.d
	mov	z3.d, d1
	mov	z1.d, d2
	ldr	d2, [x8, :lo12:.LCPI18_3]
	adrp	x8, .LCPI18_4
	fnmsb	z15.d, p0/m, z15.d, z14.d
	fsub	z17.d, p0/m, z17.d, z16.d
	fsub	z14.d, p0/m, z14.d, z16.d
	mov	z16.d, z7.d
	ldr	d5, [x8, :lo12:.LCPI18_4]
	adrp	x8, .LCPI18_5
	fsub	z16.d, p0/m, z16.d, z17.d
	mov	z17.d, z8.d
	ldr	d6, [x8, :lo12:.LCPI18_5]
	adrp	x8, .LCPI18_6
	fdivr	z17.d, p0/m, z17.d, z9.d
	fadd	z16.d, p0/m, z16.d, z14.d
	mov	z14.d, z12.d
	ldr	d10, [x8, :lo12:.LCPI18_6]
	adrp	x8, .LCPI18_7
	fadd	z16.d, p0/m, z16.d, z15.d
	mov	z15.d, z12.d
	fmul	z14.d, p0/m, z14.d, z17.d
	ldr	d13, [x8, :lo12:.LCPI18_7]
	adrp	x8, .LCPI18_8
	fnmsb	z15.d, p0/m, z17.d, z14.d
	fmad	z16.d, p0/m, z17.d, z15.d
	ldr	d15, [x8, :lo12:.LCPI18_8]
	adrp	x8, .LCPI18_9
	fmsb	z8.d, p0/m, z17.d, z9.d
	mov	z4.d, d4
	mov	z2.d, d2
	mov	z5.d, d5
	mov	z6.d, d6
	mov	z10.d, d10
	mov	z13.d, d13
	fmul	z17.d, p0/m, z17.d, z8.d
	mov	z8.d, d15
	ldr	d15, [x8, :lo12:.LCPI18_9]
	adrp	x8, .LCPI18_10
	fcmeq	p2.d, p0/z, z11.d, z9.d
	fmad	z1.d, p0/m, z7.d, z3.d
	mov	z9.d, d15
	ldr	d15, [x8, :lo12:.LCPI18_10]
	adrp	x8, .LCPI18_11
	fmad	z1.d, p0/m, z7.d, z4.d
	ldr	d4, [x8, :lo12:.LCPI18_11]
	fmad	z1.d, p0/m, z7.d, z2.d
	adrp	x8, .LCPI18_12
	fmad	z1.d, p0/m, z7.d, z5.d
	mov	z3.d, d15
	mov	z2.d, d4
	ldr	d4, [x8, :lo12:.LCPI18_12]
	fmad	z1.d, p0/m, z7.d, z6.d
	fmad	z1.d, p0/m, z7.d, z10.d
	fmad	z1.d, p0/m, z7.d, z13.d
	adrp	x8, .LCPI18_13
	fmul	z14.d, p0/m, z14.d, #0.5
	fmad	z1.d, p0/m, z7.d, z8.d
	mov	z4.d, d4
	ldr	d5, [x8, :lo12:.LCPI18_13]
	sel	z6.d, p1, z11.d, z14.d
	fmad	z1.d, p0/m, z7.d, z9.d
	mov	z9.d, #0                // =0x0
	fmad	z1.d, p0/m, z7.d, z3.d
	mov	z3.d, z4.d
	mov	z6.d, p2/m, z9.d
	fsub	z3.d, p0/m, z3.d, z6.d
	fmad	z1.d, p0/m, z7.d, z2.d
	fmul	z7.d, p0/m, z7.d, z6.d
	fmad	z12.d, p0/m, z17.d, z16.d
	adrp	x8, .LCPI18_14
	ptrue	p3.d
	fsub	z4.d, p0/m, z4.d, z3.d
	mov	z2.d, z3.d
	fmul	z1.d, p0/m, z1.d, z7.d
	mov	z5.d, d5
	ldr	d8, [x8, :lo12:.LCPI18_14]
	orr	p3.b, p3/z, p2.b, p1.b
	fsub	z4.d, p0/m, z4.d, z6.d
	fmul	z12.d, p0/m, z12.d, #0.5
	fsub	z2.d, p0/m, z2.d, z1.d
	fadd	z4.d, p0/m, z4.d, z5.d
	sel	z5.d, p3, z9.d, z12.d
	fsub	z3.d, p0/m, z3.d, z2.d
	fsub	z4.d, p0/m, z4.d, z5.d
	fsub	z3.d, p0/m, z3.d, z1.d
	fadd	z3.d, p0/m, z3.d, z4.d
	mov	z8.d, d8
	fadd	z2.d, p0/m, z2.d, z3.d
	fadd	z1.d, p0/m, z1.d, z6.d
	fmul	z2.d, p0/m, z2.d, #2.0
	and	z0.s, p0/m, z0.s, z8.s
	ldr	z8, [sp, #9, mul vl]
	ldr	z9, [sp, #8, mul vl]
	ldr	z10, [sp, #7, mul vl]
	ldr	z11, [sp, #6, mul vl]
	ldr	z12, [sp, #5, mul vl]
	ldr	z13, [sp, #4, mul vl]
	ldr	z14, [sp, #3, mul vl]
	ldr	z15, [sp, #2, mul vl]
	ldr	z16, [sp, #1, mul vl]
	ldr	z17, [sp]
	sel	z1.d, p1, z1.d, z2.d
	eor	z1.s, p0/m, z1.s, z0.s
	mov	z0.d, z1.d
	addvl	sp, sp, #10
	ret
.Lfunc_end18:
	.size	xasin_u1, .Lfunc_end18-xasin_u1
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3               // -- Begin function xacos
.LCPI19_0:
	.xword	-4643155246543189272    // double -0.015819182433299966
.LCPI19_1:
	.xword	4584717149024717383     // double 0.031615876506539346
.LCPI19_2:
	.xword	4581217316443690818     // double 0.019290454772679107
.LCPI19_3:
	.xword	4574266310937181822     // double 0.0066060774762771706
.LCPI19_4:
	.xword	4578159698209995631     // double 0.012153605255773773
.LCPI19_5:
	.xword	4579159019780983292     // double 0.013887151845016092
.LCPI19_6:
	.xword	4580660776774059698     // double 0.017359569912236146
.LCPI19_7:
	.xword	4582105442732783182     // double 0.022371761819320483
.LCPI19_8:
	.xword	4584414224960034234     // double 0.030381959280381322
.LCPI19_9:
	.xword	4586594534741754547     // double 0.044642856813771024
.LCPI19_10:
	.xword	4590068740216282320     // double 0.075000000003785816
.LCPI19_11:
	.xword	4595172819793695476     // double 0.16666666666664975
.LCPI19_12:
	.xword	-9223372036854775808    // double -0
.LCPI19_13:
	.xword	4609753056924675352     // double 1.5707963267948966
.LCPI19_14:
	.xword	4614256656552045848     // double 3.1415926535897931
	.text
	.globl	xacos
	.p2align	2
	.type	xacos,@function
xacos:                                  // @xacos
	.cfi_startproc
// BB#0:
	addvl	sp, sp, #-3
	str	z8, [sp, #2, mul vl]
	str	z9, [sp, #1, mul vl]
	str	z10, [sp]
.Lcfi148:                               // cfa = SP + 0 + VG * 24
	.cfi_escape 0x0f, 0x0d, 0x11, 0x18, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi149:                               // cfi(Z8) = SP + 0 + VG * 16
	.cfi_escape 0x10, 0x68, 0x0d, 0x11, 0x10, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi150:                               // cfi(Z9) = SP + 0 + VG * 8
	.cfi_escape 0x10, 0x69, 0x0d, 0x11, 0x08, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi151:                               // cfi(Z10) = SP + 0 + VG * 0
	.cfi_escape 0x10, 0x6a, 0x06, 0x11, 0x00, 0x92, 0x1f, 0x00, 0x22
	adrp	x8, .LCPI19_0
	ldr	d1, [x8, :lo12:.LCPI19_0]
	adrp	x8, .LCPI19_1
	ldr	d2, [x8, :lo12:.LCPI19_1]
	adrp	x8, .LCPI19_2
	ldr	d4, [x8, :lo12:.LCPI19_2]
	adrp	x8, .LCPI19_3
	mov	z3.d, d1
	mov	z1.d, d2
	ldr	d2, [x8, :lo12:.LCPI19_3]
	adrp	x8, .LCPI19_4
	ldr	d5, [x8, :lo12:.LCPI19_4]
	adrp	x8, .LCPI19_5
	ldr	d9, [x8, :lo12:.LCPI19_5]
	ptrue	p0.b
	fmov	z6.d, #0.50000000
	fmov	z8.d, #1.00000000
	adrp	x8, .LCPI19_6
	fabs	z10.d, p0/m, z0.d
	mov	z4.d, d4
	mov	z2.d, d2
	mov	z7.d, z0.d
	mov	z5.d, d5
	fcmgt	p1.d, p0/z, z6.d, z10.d
	mov	z6.d, d9
	ldr	d9, [x8, :lo12:.LCPI19_6]
	fcmeq	p2.d, p0/z, z10.d, z8.d
	fsub	z8.d, p0/m, z8.d, z10.d
	fmul	z7.d, p0/m, z7.d, z7.d
	fmul	z8.d, p0/m, z8.d, #0.5
	sel	z7.d, p1, z7.d, z8.d
	adrp	x8, .LCPI19_12
	fmad	z1.d, p0/m, z7.d, z3.d
	fsqrt	z3.d, p0/m, z7.d
	mov	z8.d, d9
	ldr	d9, [x8, :lo12:.LCPI19_12]
	mov	z3.d, p1/m, z10.d
	mov	z10.d, #0               // =0x0
	adrp	x8, .LCPI19_7
	mov	z3.d, p2/m, z10.d
	ldr	d10, [x8, :lo12:.LCPI19_7]
	mov	z9.d, d9
	adrp	x8, .LCPI19_8
	fmad	z1.d, p0/m, z7.d, z4.d
	fcmlt	p2.d, p0/z, z0.d, #0.0
	and	z0.s, p0/m, z0.s, z9.s
	mov	z9.d, d10
	ldr	d10, [x8, :lo12:.LCPI19_8]
	adrp	x8, .LCPI19_9
	fmad	z1.d, p0/m, z7.d, z2.d
	ldr	d4, [x8, :lo12:.LCPI19_9]
	fmad	z1.d, p0/m, z7.d, z5.d
	adrp	x8, .LCPI19_10
	fmad	z1.d, p0/m, z7.d, z6.d
	ldr	d5, [x8, :lo12:.LCPI19_10]
	fmad	z1.d, p0/m, z7.d, z8.d
	adrp	x8, .LCPI19_11
	mov	z2.d, d10
	fmad	z1.d, p0/m, z7.d, z9.d
	ldr	d6, [x8, :lo12:.LCPI19_11]
	mov	z4.d, d4
	fmad	z1.d, p0/m, z7.d, z2.d
	adrp	x8, .LCPI19_13
	fmad	z1.d, p0/m, z7.d, z4.d
	ldr	d4, [x8, :lo12:.LCPI19_13]
	mov	z5.d, d5
	mov	z2.d, d6
	fmad	z1.d, p0/m, z7.d, z5.d
	fmad	z1.d, p0/m, z7.d, z2.d
	fmul	z7.d, p0/m, z7.d, z3.d
	adrp	x8, .LCPI19_14
	mov	z2.d, d4
	fmul	z1.d, p0/m, z1.d, z7.d
	mov	z4.d, z3.d
	eor	z4.s, p0/m, z4.s, z0.s
	fadd	z3.d, p0/m, z3.d, z1.d
	eor	z1.s, p0/m, z1.s, z0.s
	ldr	d0, [x8, :lo12:.LCPI19_14]
	fadd	z4.d, p0/m, z4.d, z1.d
	fmul	z3.d, p0/m, z3.d, #2.0
	fsub	z2.d, p0/m, z2.d, z4.d
	sel	z1.d, p1, z2.d, z3.d
	mov	z0.d, d0
	ldr	z8, [sp, #2, mul vl]
	ldr	z9, [sp, #1, mul vl]
	ldr	z10, [sp]
	fneg	z2.d, p0/m, z1.d
	bic	p2.b, p0/z, p2.b, p1.b
	fadd	z0.d, p0/m, z0.d, z2.d
	sel	z0.d, p2, z0.d, z1.d
	addvl	sp, sp, #3
	ret
.Lfunc_end19:
	.size	xacos, .Lfunc_end19-xacos
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3               // -- Begin function xacos_u1
.LCPI20_0:
	.xword	-4643155246543189272    // double -0.015819182433299966
.LCPI20_1:
	.xword	4584717149024717383     // double 0.031615876506539346
.LCPI20_2:
	.xword	4581217316443690818     // double 0.019290454772679107
.LCPI20_3:
	.xword	4574266310937181822     // double 0.0066060774762771706
.LCPI20_4:
	.xword	4578159698209995631     // double 0.012153605255773773
.LCPI20_5:
	.xword	4579159019780983292     // double 0.013887151845016092
.LCPI20_6:
	.xword	4580660776774059698     // double 0.017359569912236146
.LCPI20_7:
	.xword	4582105442732783182     // double 0.022371761819320483
.LCPI20_8:
	.xword	4584414224960034234     // double 0.030381959280381322
.LCPI20_9:
	.xword	4586594534741754547     // double 0.044642856813771024
.LCPI20_10:
	.xword	4590068740216282320     // double 0.075000000003785816
.LCPI20_11:
	.xword	4595172819793695476     // double 0.16666666666664975
.LCPI20_12:
	.xword	-9223372036854775808    // double -0
.LCPI20_13:
	.xword	4609753056924675352     // double 1.5707963267948966
.LCPI20_14:
	.xword	4364452196894661639     // double 6.123233995736766E-17
.LCPI20_15:
	.xword	4614256656552045848     // double 3.1415926535897931
.LCPI20_16:
	.xword	4368955796522032135     // double 1.2246467991473532E-16
	.text
	.globl	xacos_u1
	.p2align	2
	.type	xacos_u1,@function
xacos_u1:                               // @xacos_u1
	.cfi_startproc
// BB#0:
	addvl	sp, sp, #-13
	str	z8, [sp, #12, mul vl]
	str	z9, [sp, #11, mul vl]
	str	z10, [sp, #10, mul vl]
	str	z11, [sp, #9, mul vl]
	str	z12, [sp, #8, mul vl]
	str	z13, [sp, #7, mul vl]
	str	z14, [sp, #6, mul vl]
	str	z15, [sp, #5, mul vl]
	str	z16, [sp, #4, mul vl]
	str	z17, [sp, #3, mul vl]
	str	z18, [sp, #2, mul vl]
	str	z19, [sp, #1, mul vl]
	str	z20, [sp]
	addvl	sp, sp, #-1
	str	p4, [sp, #7, mul vl]
.Lcfi152:                               // cfa = SP + 0 + VG * 112
	.cfi_escape 0x0f, 0x0e, 0x11, 0xf0, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi153:                               // cfi(Z8) = SP + 0 + VG * 104
	.cfi_escape 0x10, 0x68, 0x0e, 0x11, 0xe8, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi154:                               // cfi(Z9) = SP + 0 + VG * 96
	.cfi_escape 0x10, 0x69, 0x0e, 0x11, 0xe0, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi155:                               // cfi(Z10) = SP + 0 + VG * 88
	.cfi_escape 0x10, 0x6a, 0x0e, 0x11, 0xd8, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi156:                               // cfi(Z11) = SP + 0 + VG * 80
	.cfi_escape 0x10, 0x6b, 0x0e, 0x11, 0xd0, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi157:                               // cfi(Z12) = SP + 0 + VG * 72
	.cfi_escape 0x10, 0x6c, 0x0e, 0x11, 0xc8, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi158:                               // cfi(Z13) = SP + 0 + VG * 64
	.cfi_escape 0x10, 0x6d, 0x0e, 0x11, 0xc0, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi159:                               // cfi(Z14) = SP + 0 + VG * 56
	.cfi_escape 0x10, 0x6e, 0x0d, 0x11, 0x38, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi160:                               // cfi(Z15) = SP + 0 + VG * 48
	.cfi_escape 0x10, 0x6f, 0x0d, 0x11, 0x30, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi161:                               // cfi(Z16) = SP + 0 + VG * 40
	.cfi_escape 0x10, 0x70, 0x0d, 0x11, 0x28, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi162:                               // cfi(Z17) = SP + 0 + VG * 32
	.cfi_escape 0x10, 0x71, 0x0d, 0x11, 0x20, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi163:                               // cfi(Z18) = SP + 0 + VG * 24
	.cfi_escape 0x10, 0x72, 0x0d, 0x11, 0x18, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi164:                               // cfi(Z19) = SP + 0 + VG * 16
	.cfi_escape 0x10, 0x73, 0x0d, 0x11, 0x10, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi165:                               // cfi(Z20) = SP + 0 + VG * 8
	.cfi_escape 0x10, 0x74, 0x0d, 0x11, 0x08, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi166:                               // cfi(P4) = SP + 0 + VG * 7
	.cfi_escape 0x10, 0x34, 0x0d, 0x11, 0x07, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
	ptrue	p0.b
	fmov	z1.d, #1.00000000
	fabs	z5.d, p0/m, z0.d
	mov	z6.d, z1.d
	fmov	z3.d, #0.50000000
	fsub	z6.d, p0/m, z6.d, z5.d
	mov	z4.d, z0.d
	fcmlt	p3.d, p0/z, z0.d, #0.0
	fcmgt	p2.d, p0/z, z3.d, z5.d
	fmul	z0.d, p0/m, z0.d, z0.d
	fmul	z6.d, p0/m, z6.d, #0.5
	sel	z0.d, p2, z0.d, z6.d
	fsqrt	z3.d, p0/m, z0.d
	mov	z7.d, z3.d
	mov	z6.d, z0.d
	fmul	z7.d, p0/m, z7.d, z7.d
	mov	z8.d, z3.d
	fadd	z6.d, p0/m, z6.d, z7.d
	fdivr	z8.d, p0/m, z8.d, z1.d
	mov	z9.d, z6.d
	mov	z10.d, z6.d
	fmul	z9.d, p0/m, z9.d, z8.d
	fnmsb	z10.d, p0/m, z8.d, z9.d
	fmul	z9.d, p0/m, z9.d, #0.5
	adrp	x8, .LCPI20_0
	fcmeq	p4.d, p0/z, z5.d, z1.d
	sel	z5.d, p2, z5.d, z9.d
	ldr	d9, [x8, :lo12:.LCPI20_0]
	adrp	x8, .LCPI20_1
	ldr	d11, [x8, :lo12:.LCPI20_1]
	adrp	x8, .LCPI20_2
	ldr	d12, [x8, :lo12:.LCPI20_2]
	adrp	x8, .LCPI20_3
	ldr	d13, [x8, :lo12:.LCPI20_3]
	adrp	x8, .LCPI20_4
	ldr	d14, [x8, :lo12:.LCPI20_4]
	adrp	x8, .LCPI20_5
	ldr	d15, [x8, :lo12:.LCPI20_5]
	adrp	x8, .LCPI20_6
	mov	z19.d, z3.d
	fmsb	z3.d, p0/m, z8.d, z1.d
	mov	z1.d, z6.d
	mov	z9.d, d9
	mov	z11.d, d11
	ldr	d16, [x8, :lo12:.LCPI20_6]
	adrp	x8, .LCPI20_7
	mov	z20.d, z6.d
	fsub	z1.d, p0/m, z1.d, z0.d
	mov	z12.d, d12
	ldr	d17, [x8, :lo12:.LCPI20_7]
	adrp	x8, .LCPI20_8
	fnmsb	z19.d, p0/m, z19.d, z7.d
	fsub	z20.d, p0/m, z20.d, z1.d
	fsub	z7.d, p0/m, z7.d, z1.d
	mov	z1.d, z0.d
	fmad	z11.d, p0/m, z0.d, z9.d
	mov	z13.d, d13
	ldr	d18, [x8, :lo12:.LCPI20_8]
	adrp	x8, .LCPI20_9
	fsub	z1.d, p0/m, z1.d, z20.d
	fmad	z11.d, p0/m, z0.d, z12.d
	mov	z14.d, d14
	ldr	d20, [x8, :lo12:.LCPI20_9]
	fadd	z1.d, p0/m, z1.d, z7.d
	adrp	x8, .LCPI20_10
	fmad	z11.d, p0/m, z0.d, z13.d
	mov	z15.d, d15
	fadd	z1.d, p0/m, z1.d, z19.d
	ldr	d19, [x8, :lo12:.LCPI20_10]
	adrp	x8, .LCPI20_12
	fmad	z11.d, p0/m, z0.d, z14.d
	mov	z16.d, d16
	fmad	z1.d, p0/m, z8.d, z10.d
	fmul	z8.d, p0/m, z8.d, z3.d
	ldr	d10, [x8, :lo12:.LCPI20_12]
	adrp	x8, .LCPI20_11
	fmad	z11.d, p0/m, z0.d, z15.d
	mov	z17.d, d17
	fmad	z6.d, p0/m, z8.d, z1.d
	ldr	d8, [x8, :lo12:.LCPI20_11]
	fmad	z11.d, p0/m, z0.d, z16.d
	mov	z18.d, d18
	fmad	z11.d, p0/m, z0.d, z17.d
	mov	z7.d, d20
	fmad	z11.d, p0/m, z0.d, z18.d
	mov	z2.d, #0                // =0x0
	mov	z3.d, d19
	mov	z1.d, d10
	fmad	z11.d, p0/m, z0.d, z7.d
	ptrue	p1.d
	mov	z5.d, p4/m, z2.d
	and	z4.s, p0/m, z4.s, z1.s
	mov	z1.d, d8
	fmad	z11.d, p0/m, z0.d, z3.d
	orr	p1.b, p1/z, p4.b, p2.b
	adrp	x8, .LCPI20_13
	fmad	z11.d, p0/m, z0.d, z1.d
	fmul	z0.d, p0/m, z0.d, z5.d
	fmul	z6.d, p0/m, z6.d, #0.5
	ldr	d8, [x8, :lo12:.LCPI20_13]
	adrp	x8, .LCPI20_14
	fmul	z11.d, p0/m, z11.d, z0.d
	sel	z2.d, p1, z2.d, z6.d
	mov	z6.d, z5.d
	ldr	d9, [x8, :lo12:.LCPI20_14]
	adrp	x8, .LCPI20_15
	fadd	z6.d, p0/m, z6.d, z11.d
	ldr	d10, [x8, :lo12:.LCPI20_15]
	mov	z0.d, z5.d
	fsub	z5.d, p0/m, z5.d, z6.d
	eor	z0.s, p0/m, z0.s, z4.s
	fadd	z5.d, p0/m, z5.d, z11.d
	mov	z8.d, d8
	eor	z11.s, p0/m, z11.s, z4.s
	fadd	z5.d, p0/m, z5.d, z2.d
	mov	z2.d, z0.d
	adrp	x8, .LCPI20_16
	mov	z1.d, z8.d
	fadd	z2.d, p0/m, z2.d, z11.d
	mov	z9.d, d9
	mov	z10.d, d10
	ldr	d12, [x8, :lo12:.LCPI20_16]
	fmul	z6.d, p0/m, z6.d, #2.0
	fsub	z1.d, p0/m, z1.d, z2.d
	mov	z4.d, z10.d
	fsub	z8.d, p0/m, z8.d, z1.d
	sel	z1.d, p2, z1.d, z6.d
	fsub	z0.d, p0/m, z0.d, z2.d
	fsub	z8.d, p0/m, z8.d, z2.d
	fsub	z4.d, p0/m, z4.d, z1.d
	fadd	z0.d, p0/m, z0.d, z11.d
	fadd	z8.d, p0/m, z8.d, z9.d
	fsub	z10.d, p0/m, z10.d, z4.d
	mov	z3.d, d12
	fmul	z5.d, p0/m, z5.d, #2.0
	fsub	z8.d, p0/m, z8.d, z0.d
	fsub	z10.d, p0/m, z10.d, z1.d
	sel	z2.d, p2, z8.d, z5.d
	fadd	z10.d, p0/m, z10.d, z3.d
	bic	p3.b, p0/z, p3.b, p2.b
	fsub	z10.d, p0/m, z10.d, z2.d
	sel	z0.d, p3, z4.d, z1.d
	sel	z1.d, p3, z10.d, z2.d
	ldr	p4, [sp, #7, mul vl]
	ldr	z8, [sp, #13, mul vl]
	ldr	z9, [sp, #12, mul vl]
	ldr	z10, [sp, #11, mul vl]
	ldr	z11, [sp, #10, mul vl]
	ldr	z12, [sp, #9, mul vl]
	ldr	z13, [sp, #8, mul vl]
	ldr	z14, [sp, #7, mul vl]
	ldr	z15, [sp, #6, mul vl]
	ldr	z16, [sp, #5, mul vl]
	ldr	z17, [sp, #4, mul vl]
	ldr	z18, [sp, #3, mul vl]
	ldr	z19, [sp, #2, mul vl]
	ldr	z20, [sp, #1, mul vl]
	fadd	z0.d, p0/m, z0.d, z1.d
	addvl	sp, sp, #14
	ret
.Lfunc_end20:
	.size	xacos_u1, .Lfunc_end20-xacos_u1
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3               // -- Begin function xatan_u1
.LCPI21_0:
	.xword	-9223372036854775808    // double -0
.LCPI21_1:
	.xword	-4674605428877306162    // double -1.2562064996728687E-4
.LCPI21_2:
	.xword	4532392380493917810     // double 1.0629848419144875E-5
.LCPI21_3:
	.xword	4559647019150142872     // double 7.0557664296393412E-4
.LCPI21_4:
	.xword	-4655417988663931666    // double -0.0025186561449871336
.LCPI21_5:
	.xword	4574100926092976051     // double 0.0064626289903699117
.LCPI21_6:
	.xword	-4644823499662713419    // double -0.012828133366339903
.LCPI21_7:
	.xword	4581653128041526048     // double 0.02080247999241458
.LCPI21_8:
	.xword	-4639384889991748633    // double -0.028900234478474032
.LCPI21_9:
	.xword	4585345869402545117     // double 0.035978500503510459
.LCPI21_10:
	.xword	-4637180199884290697    // double -0.041848579703592508
.LCPI21_11:
	.xword	4586946383953655974     // double 0.047084301165328399
.LCPI21_12:
	.xword	-4635646404800717010    // double -0.052491421058844842
.LCPI21_13:
	.xword	4588634024389408379     // double 0.0587946590969581
.LCPI21_14:
	.xword	-4633904106482351402    // double -0.06666208847787955
.LCPI21_15:
	.xword	4590207273320582416     // double 0.076922533029620376
.LCPI21_16:
	.xword	-4632156929184698388    // double -0.090909044277338757
.LCPI21_17:
	.xword	4592670819803691531     // double 0.11111110837689624
.LCPI21_18:
	.xword	-4629057045565165625    // double -0.14285714275626857
.LCPI21_19:
	.xword	4596373779694255344     // double 0.19999999999797735
.LCPI21_20:
	.xword	-4623695617433709510    // double -0.33333333333331761
.LCPI21_21:
	.xword	4609753056924675352     // double 1.5707963267948966
.LCPI21_22:
	.xword	4364452196894661639     // double 6.123233995736766E-17
.LCPI21_23:
	.xword	9218868437227405312     // double +Inf
	.text
	.globl	xatan_u1
	.p2align	2
	.type	xatan_u1,@function
xatan_u1:                               // @xatan_u1
	.cfi_startproc
// BB#0:
	addvl	sp, sp, #-14
	str	z8, [sp, #13, mul vl]
	str	z9, [sp, #12, mul vl]
	str	z10, [sp, #11, mul vl]
	str	z11, [sp, #10, mul vl]
	str	z12, [sp, #9, mul vl]
	str	z13, [sp, #8, mul vl]
	str	z14, [sp, #7, mul vl]
	str	z15, [sp, #6, mul vl]
	str	z16, [sp, #5, mul vl]
	str	z17, [sp, #4, mul vl]
	str	z18, [sp, #3, mul vl]
	str	z19, [sp, #2, mul vl]
	str	z20, [sp, #1, mul vl]
	str	z21, [sp]
.Lcfi167:                               // cfa = SP + 0 + VG * 112
	.cfi_escape 0x0f, 0x0e, 0x11, 0xf0, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi168:                               // cfi(Z8) = SP + 0 + VG * 104
	.cfi_escape 0x10, 0x68, 0x0e, 0x11, 0xe8, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi169:                               // cfi(Z9) = SP + 0 + VG * 96
	.cfi_escape 0x10, 0x69, 0x0e, 0x11, 0xe0, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi170:                               // cfi(Z10) = SP + 0 + VG * 88
	.cfi_escape 0x10, 0x6a, 0x0e, 0x11, 0xd8, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi171:                               // cfi(Z11) = SP + 0 + VG * 80
	.cfi_escape 0x10, 0x6b, 0x0e, 0x11, 0xd0, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi172:                               // cfi(Z12) = SP + 0 + VG * 72
	.cfi_escape 0x10, 0x6c, 0x0e, 0x11, 0xc8, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi173:                               // cfi(Z13) = SP + 0 + VG * 64
	.cfi_escape 0x10, 0x6d, 0x0e, 0x11, 0xc0, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi174:                               // cfi(Z14) = SP + 0 + VG * 56
	.cfi_escape 0x10, 0x6e, 0x0d, 0x11, 0x38, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi175:                               // cfi(Z15) = SP + 0 + VG * 48
	.cfi_escape 0x10, 0x6f, 0x0d, 0x11, 0x30, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi176:                               // cfi(Z16) = SP + 0 + VG * 40
	.cfi_escape 0x10, 0x70, 0x0d, 0x11, 0x28, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi177:                               // cfi(Z17) = SP + 0 + VG * 32
	.cfi_escape 0x10, 0x71, 0x0d, 0x11, 0x20, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi178:                               // cfi(Z18) = SP + 0 + VG * 24
	.cfi_escape 0x10, 0x72, 0x0d, 0x11, 0x18, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi179:                               // cfi(Z19) = SP + 0 + VG * 16
	.cfi_escape 0x10, 0x73, 0x0d, 0x11, 0x10, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi180:                               // cfi(Z20) = SP + 0 + VG * 8
	.cfi_escape 0x10, 0x74, 0x0d, 0x11, 0x08, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi181:                               // cfi(Z21) = SP + 0 + VG * 0
	.cfi_escape 0x10, 0x75, 0x06, 0x11, 0x00, 0x92, 0x1f, 0x00, 0x22
	adrp	x8, .LCPI21_0
	ldr	d1, [x8, :lo12:.LCPI21_0]
	adrp	x8, .LCPI21_1
	ldr	d3, [x8, :lo12:.LCPI21_1]
	adrp	x8, .LCPI21_2
	ldr	d5, [x8, :lo12:.LCPI21_2]
	adrp	x8, .LCPI21_3
	ldr	d6, [x8, :lo12:.LCPI21_3]
	adrp	x8, .LCPI21_4
	mov	z2.d, d1
	mov	z4.d, d3
	ldr	d3, [x8, :lo12:.LCPI21_4]
	adrp	x8, .LCPI21_5
	ldr	d7, [x8, :lo12:.LCPI21_5]
	adrp	x8, .LCPI21_6
	ldr	d8, [x8, :lo12:.LCPI21_6]
	adrp	x8, .LCPI21_7
	mov	z1.d, d5
	mov	z5.d, d6
	mov	z6.d, d3
	ldr	d3, [x8, :lo12:.LCPI21_7]
	adrp	x8, .LCPI21_8
	ldr	d10, [x8, :lo12:.LCPI21_8]
	adrp	x8, .LCPI21_9
	ldr	d11, [x8, :lo12:.LCPI21_9]
	adrp	x8, .LCPI21_10
	ldr	d14, [x8, :lo12:.LCPI21_10]
	adrp	x8, .LCPI21_23
	ldr	d15, [x8, :lo12:.LCPI21_23]
	mov	z9.d, d7
	mov	z8.d, d8
	mov	z7.d, d3
	fmov	z3.d, #1.00000000
	ptrue	p0.b
	mov	z20.d, z3.d
	fcmlt	p1.d, p0/z, z3.d, #0.0
	and	z20.s, p0/m, z20.s, z2.s
	mov	z10.d, d10
	mov	z11.d, d11
	mov	z13.s, #0               // =0x0
	mov	z12.s, #-2              // =0xfffffffffffffffe
	mov	z14.d, d14
	mov	z15.d, d15
	movprfx	z21.d, p1/z, z2.d
	and	z21.d, p1/m, z21.d, z2.d
	cmpeq	p1.d, p0/z, z20.d, z2.d
	mov	z20.d, z21.d
	eor	z21.s, p0/m, z21.s, z13.s
	movprfx	z13.s, p1/z, z12.s
	and	z13.s, p1/m, z13.s, z12.s
	mov	z17.s, #1               // =0x1
	fabs	z19.d, p0/m, z0.d
	eor	z20.s, p0/m, z20.s, z3.s
	mov	z12.d, z13.d
	mov	z16.d, #0               // =0x0
	add	z12.s, p0/m, z12.s, z17.s
	fneg	z17.d, p0/m, z21.d
	fcmgt	p1.d, p0/z, z19.d, z20.d
	adrp	x8, .LCPI21_21
	sel	z17.d, p1, z17.d, z16.d
	sel	z16.d, p1, z16.d, z21.d
	fneg	z21.d, p0/m, z20.d
	mov	z20.d, p1/m, z19.d
	ldr	d18, [x8, :lo12:.LCPI21_21]
	sel	z21.d, p1, z21.d, z19.d
	sel	z12.s, p1, z12.s, z13.s
	mov	z13.d, z20.d
	fcmeq	p1.d, p0/z, z19.d, z15.d
	mov	z15.d, z21.d
	fdivr	z13.d, p0/m, z13.d, z3.d
	adrp	x8, .LCPI21_22
	fmul	z15.d, p0/m, z15.d, z13.d
	mov	z19.d, z13.d
	fnmsb	z19.d, p0/m, z21.d, z15.d
	ldr	d21, [x8, :lo12:.LCPI21_22]
	mov	z18.d, d18
	fmsb	z20.d, p0/m, z13.d, z3.d
	fmsb	z16.d, p0/m, z13.d, z20.d
	fmad	z17.d, p0/m, z13.d, z19.d
	mov	z13.d, z18.d
	scvtf	z12.d, p0/m, z12.s
	mov	z19.d, z18.d
	fmul	z13.d, p0/m, z13.d, z12.d
	mov	z20.d, d21
	fnmsb	z19.d, p0/m, z12.d, z13.d
	adrp	x8, .LCPI21_11
	fmad	z20.d, p0/m, z12.d, z19.d
	mov	z12.d, z15.d
	mov	z19.d, z15.d
	ldr	d21, [x8, :lo12:.LCPI21_11]
	fmad	z12.d, p0/m, z16.d, z17.d
	mov	z16.d, z15.d
	mov	z17.d, z15.d
	fmul	z19.d, p0/m, z19.d, z19.d
	fadd	z16.d, p0/m, z16.d, z16.d
	fnmsb	z17.d, p0/m, z17.d, z19.d
	fmad	z16.d, p0/m, z12.d, z17.d
	mov	z17.d, z19.d
	adrp	x8, .LCPI21_12
	fadd	z17.d, p0/m, z17.d, z16.d
	fmad	z1.d, p0/m, z17.d, z4.d
	mov	z4.d, d21
	ldr	d21, [x8, :lo12:.LCPI21_12]
	adrp	x8, .LCPI21_13
	fsub	z19.d, p0/m, z19.d, z17.d
	fmad	z1.d, p0/m, z17.d, z5.d
	fadd	z19.d, p0/m, z19.d, z16.d
	mov	z16.d, d21
	ldr	d21, [x8, :lo12:.LCPI21_13]
	adrp	x8, .LCPI21_14
	fmad	z1.d, p0/m, z17.d, z6.d
	ldr	d6, [x8, :lo12:.LCPI21_14]
	fmad	z1.d, p0/m, z17.d, z9.d
	adrp	x8, .LCPI21_15
	fmad	z1.d, p0/m, z17.d, z8.d
	ldr	d8, [x8, :lo12:.LCPI21_15]
	fmad	z1.d, p0/m, z17.d, z7.d
	adrp	x8, .LCPI21_16
	mov	z5.d, d21
	mov	z6.d, d6
	fmad	z1.d, p0/m, z17.d, z10.d
	mov	z7.d, d8
	ldr	d8, [x8, :lo12:.LCPI21_16]
	adrp	x8, .LCPI21_17
	fmad	z1.d, p0/m, z17.d, z11.d
	ldr	d9, [x8, :lo12:.LCPI21_17]
	fmad	z1.d, p0/m, z17.d, z14.d
	fmad	z1.d, p0/m, z17.d, z4.d
	adrp	x8, .LCPI21_18
	fmad	z1.d, p0/m, z17.d, z16.d
	mov	z8.d, d8
	mov	z4.d, d9
	ldr	d9, [x8, :lo12:.LCPI21_18]
	fmad	z1.d, p0/m, z17.d, z5.d
	adrp	x8, .LCPI21_19
	fmad	z1.d, p0/m, z17.d, z6.d
	ldr	d6, [x8, :lo12:.LCPI21_19]
	adrp	x8, .LCPI21_20
	fmad	z1.d, p0/m, z17.d, z7.d
	ldr	d7, [x8, :lo12:.LCPI21_20]
	fmad	z1.d, p0/m, z17.d, z8.d
	mov	z5.d, d9
	fmad	z1.d, p0/m, z17.d, z4.d
	mov	z6.d, d6
	fmad	z1.d, p0/m, z17.d, z5.d
	fmad	z1.d, p0/m, z17.d, z6.d
	mov	z4.d, d7
	fmad	z1.d, p0/m, z17.d, z4.d
	mov	z4.d, z17.d
	fmul	z4.d, p0/m, z4.d, z1.d
	fnmsb	z17.d, p0/m, z1.d, z4.d
	fmad	z19.d, p0/m, z1.d, z17.d
	mov	z1.d, z3.d
	mov	z5.d, z15.d
	fadd	z1.d, p0/m, z1.d, z4.d
	fsub	z3.d, p0/m, z3.d, z1.d
	mov	z6.d, z13.d
	fmul	z5.d, p0/m, z5.d, z1.d
	fadd	z3.d, p0/m, z3.d, z4.d
	mov	z4.d, z15.d
	fadd	z6.d, p0/m, z6.d, z5.d
	fnmsb	z4.d, p0/m, z1.d, z5.d
	fsub	z13.d, p0/m, z13.d, z6.d
	fadd	z3.d, p0/m, z3.d, z19.d
	fmad	z12.d, p0/m, z1.d, z4.d
	fadd	z13.d, p0/m, z13.d, z5.d
	fmad	z15.d, p0/m, z3.d, z12.d
	fadd	z13.d, p0/m, z13.d, z20.d
	fadd	z13.d, p0/m, z13.d, z15.d
	fadd	z6.d, p0/m, z6.d, z13.d
	sel	z1.d, p1, z18.d, z6.d
	ldr	z8, [sp, #13, mul vl]
	ldr	z9, [sp, #12, mul vl]
	ldr	z10, [sp, #11, mul vl]
	ldr	z11, [sp, #10, mul vl]
	ldr	z12, [sp, #9, mul vl]
	ldr	z13, [sp, #8, mul vl]
	ldr	z14, [sp, #7, mul vl]
	ldr	z15, [sp, #6, mul vl]
	ldr	z16, [sp, #5, mul vl]
	ldr	z17, [sp, #4, mul vl]
	ldr	z18, [sp, #3, mul vl]
	ldr	z19, [sp, #2, mul vl]
	ldr	z20, [sp, #1, mul vl]
	ldr	z21, [sp]
	and	z0.s, p0/m, z0.s, z2.s
	eor	z1.s, p0/m, z1.s, z0.s
	mov	z0.d, z1.d
	addvl	sp, sp, #14
	ret
.Lfunc_end21:
	.size	xatan_u1, .Lfunc_end21-xatan_u1
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3               // -- Begin function xatan
.LCPI22_0:
	.xword	-9223372036854775808    // double -0
.LCPI22_1:
	.xword	4551874125332297903     // double 2.0985007664581698E-4
.LCPI22_2:
	.xword	-4687178537079646881    // double -1.887960084630735E-5
.LCPI22_3:
	.xword	-4660628143588436518    // double -0.0011061183148667248
.LCPI22_4:
	.xword	4570678658339408928     // double 0.0037002674418871312
.LCPI22_5:
	.xword	-4647088512768188842    // double -0.0088989619588765549
.LCPI22_6:
	.xword	4580441652472914566     // double 0.016599329773529202
.LCPI22_7:
	.xword	-4640378844369203796    // double -0.025451762493231264
.LCPI22_8:
	.xword	4585029789846675246     // double 0.033785258000135307
.LCPI22_9:
	.xword	-4637336660062374344    // double -0.04076291912768365
.LCPI22_10:
	.xword	4586886203446023598     // double 0.046666715007784063
.LCPI22_11:
	.xword	-4635664265835950134    // double -0.052367485230348246
.LCPI22_12:
	.xword	4588629986310043170     // double 0.058766639292667358
.LCPI22_13:
	.xword	-4633904447353809952    // double -0.066657357936108053
.LCPI22_14:
	.xword	4590207231584936113     // double 0.076921953831176962
.LCPI22_15:
	.xword	-4632156932734910744    // double -0.090908995008245008
.LCPI22_16:
	.xword	4592670819607072671     // double 0.11111110564826142
.LCPI22_17:
	.xword	-4629057045568356165    // double -0.14285714266771329
.LCPI22_18:
	.xword	4596373779694205405     // double 0.19999999999659127
.LCPI22_19:
	.xword	-4623695617433709627    // double -0.33333333333331111
.LCPI22_20:
	.xword	4609753056924675352     // double 1.5707963267948966
	.text
	.globl	xatan
	.p2align	2
	.type	xatan,@function
xatan:                                  // @xatan
	.cfi_startproc
// BB#0:
	addvl	sp, sp, #-9
	str	z8, [sp, #8, mul vl]
	str	z9, [sp, #7, mul vl]
	str	z10, [sp, #6, mul vl]
	str	z11, [sp, #5, mul vl]
	str	z12, [sp, #4, mul vl]
	str	z13, [sp, #3, mul vl]
	str	z14, [sp, #2, mul vl]
	str	z15, [sp, #1, mul vl]
	str	z16, [sp]
.Lcfi182:                               // cfa = SP + 0 + VG * 72
	.cfi_escape 0x0f, 0x0e, 0x11, 0xc8, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi183:                               // cfi(Z8) = SP + 0 + VG * 64
	.cfi_escape 0x10, 0x68, 0x0e, 0x11, 0xc0, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi184:                               // cfi(Z9) = SP + 0 + VG * 56
	.cfi_escape 0x10, 0x69, 0x0d, 0x11, 0x38, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi185:                               // cfi(Z10) = SP + 0 + VG * 48
	.cfi_escape 0x10, 0x6a, 0x0d, 0x11, 0x30, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi186:                               // cfi(Z11) = SP + 0 + VG * 40
	.cfi_escape 0x10, 0x6b, 0x0d, 0x11, 0x28, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi187:                               // cfi(Z12) = SP + 0 + VG * 32
	.cfi_escape 0x10, 0x6c, 0x0d, 0x11, 0x20, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi188:                               // cfi(Z13) = SP + 0 + VG * 24
	.cfi_escape 0x10, 0x6d, 0x0d, 0x11, 0x18, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi189:                               // cfi(Z14) = SP + 0 + VG * 16
	.cfi_escape 0x10, 0x6e, 0x0d, 0x11, 0x10, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi190:                               // cfi(Z15) = SP + 0 + VG * 8
	.cfi_escape 0x10, 0x6f, 0x0d, 0x11, 0x08, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi191:                               // cfi(Z16) = SP + 0 + VG * 0
	.cfi_escape 0x10, 0x70, 0x06, 0x11, 0x00, 0x92, 0x1f, 0x00, 0x22
	adrp	x8, .LCPI22_0
	ldr	d1, [x8, :lo12:.LCPI22_0]
	adrp	x8, .LCPI22_1
	ldr	d2, [x8, :lo12:.LCPI22_1]
	adrp	x8, .LCPI22_2
	ldr	d3, [x8, :lo12:.LCPI22_2]
	adrp	x8, .LCPI22_3
	ldr	d4, [x8, :lo12:.LCPI22_3]
	adrp	x8, .LCPI22_4
	mov	z1.d, d1
	mov	z6.d, d2
	mov	z2.d, d3
	ldr	d3, [x8, :lo12:.LCPI22_4]
	adrp	x8, .LCPI22_5
	mov	z7.d, d4
	ldr	d4, [x8, :lo12:.LCPI22_5]
	adrp	x8, .LCPI22_6
	mov	z8.d, d3
	ldr	d3, [x8, :lo12:.LCPI22_6]
	adrp	x8, .LCPI22_7
	mov	z9.d, d4
	ldr	d4, [x8, :lo12:.LCPI22_7]
	adrp	x8, .LCPI22_8
	mov	z10.d, d3
	ldr	d3, [x8, :lo12:.LCPI22_8]
	adrp	x8, .LCPI22_9
	mov	z11.d, d4
	ldr	d4, [x8, :lo12:.LCPI22_9]
	adrp	x8, .LCPI22_10
	ldr	d5, [x8, :lo12:.LCPI22_10]
	adrp	x8, .LCPI22_11
	ldr	d14, [x8, :lo12:.LCPI22_11]
	ptrue	p0.b
	fabs	z15.d, p0/m, z0.d
	and	z0.s, p0/m, z0.s, z1.s
	mov	z12.s, #2               // =0x2
	fmov	z13.d, #1.00000000
	adrp	x8, .LCPI22_12
	cmpeq	p1.d, p0/z, z0.d, z1.d
	mov	z0.d, z15.d
	mov	z3.d, d3
	mov	z4.d, d4
	mov	z5.d, d5
	movprfx	z16.s, p1/z, z12.s
	and	z16.s, p1/m, z16.s, z12.s
	fcmgt	p1.d, p0/z, z15.d, z13.d
	fdivr	z0.d, p0/m, z0.d, z13.d
	mov	z13.d, d14
	ldr	d14, [x8, :lo12:.LCPI22_12]
	sel	z0.d, p1, z0.d, z15.d
	mov	z15.d, z0.d
	adrp	x8, .LCPI22_13
	fmul	z15.d, p0/m, z15.d, z15.d
	fmad	z2.d, p0/m, z15.d, z6.d
	mov	z6.d, d14
	ldr	d14, [x8, :lo12:.LCPI22_13]
	fmad	z2.d, p0/m, z15.d, z7.d
	adrp	x8, .LCPI22_14
	fmad	z2.d, p0/m, z15.d, z8.d
	mov	z8.d, d14
	ldr	d14, [x8, :lo12:.LCPI22_14]
	mov	z7.s, #1                // =0x1
	fmad	z2.d, p0/m, z15.d, z9.d
	mov	z9.d, z16.d
	add	z9.s, p0/m, z9.s, z7.s
	adrp	x8, .LCPI22_15
	sel	z9.s, p1, z9.s, z16.s
	fmad	z2.d, p0/m, z15.d, z10.d
	mov	z10.d, d14
	ldr	d14, [x8, :lo12:.LCPI22_15]
	adrp	x8, .LCPI22_16
	fmad	z2.d, p0/m, z15.d, z11.d
	mov	z11.d, z9.d
	and	z9.s, p0/m, z9.s, z12.s
	ldr	d12, [x8, :lo12:.LCPI22_16]
	adrp	x8, .LCPI22_17
	and	z11.s, p0/m, z11.s, z7.s
	ldr	d7, [x8, :lo12:.LCPI22_17]
	fmad	z2.d, p0/m, z15.d, z3.d
	fmad	z2.d, p0/m, z15.d, z4.d
	adrp	x8, .LCPI22_18
	mov	z3.d, d14
	mov	z4.d, d12
	fmad	z2.d, p0/m, z15.d, z5.d
	mov	z5.d, d7
	ldr	d7, [x8, :lo12:.LCPI22_18]
	fmad	z2.d, p0/m, z15.d, z13.d
	fmad	z2.d, p0/m, z15.d, z6.d
	adrp	x8, .LCPI22_19
	fmad	z2.d, p0/m, z15.d, z8.d
	mov	z6.d, d7
	ldr	d7, [x8, :lo12:.LCPI22_19]
	fmad	z2.d, p0/m, z15.d, z10.d
	fmad	z2.d, p0/m, z15.d, z3.d
	adrp	x8, .LCPI22_20
	fmad	z2.d, p0/m, z15.d, z4.d
	ldr	d8, [x8, :lo12:.LCPI22_20]
	fmad	z2.d, p0/m, z15.d, z5.d
	mov	z7.d, d7
	fmad	z2.d, p0/m, z15.d, z6.d
	fmad	z2.d, p0/m, z15.d, z7.d
	fmul	z15.d, p0/m, z15.d, z2.d
	mov	z3.d, d8
	fmad	z0.d, p0/m, z15.d, z0.d
	cmpeq	p1.s, p0/z, z11.s, #1
	fsub	z3.d, p0/m, z3.d, z0.d
	sel	z2.d, p1, z3.d, z0.d
	cmpeq	p1.s, p0/z, z9.s, #2
	movprfx	z0.d, p1/z, z1.d
	and	z0.d, p1/m, z0.d, z1.d
	ldr	z8, [sp, #8, mul vl]
	ldr	z9, [sp, #7, mul vl]
	ldr	z10, [sp, #6, mul vl]
	ldr	z11, [sp, #5, mul vl]
	ldr	z12, [sp, #4, mul vl]
	ldr	z13, [sp, #3, mul vl]
	ldr	z14, [sp, #2, mul vl]
	ldr	z15, [sp, #1, mul vl]
	ldr	z16, [sp]
	eor	z0.s, p0/m, z0.s, z2.s
	addvl	sp, sp, #9
	ret
.Lfunc_end22:
	.size	xatan, .Lfunc_end22-xatan
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3               // -- Begin function xlog
.LCPI23_0:
	.xword	4503599627370496        // double 2.2250738585072014E-308
.LCPI23_1:
	.xword	4895412794951729152     // double 1.8446744073709552E+19
.LCPI23_2:
	.xword	4608683618675807573     // double 1.3333333333333333
.LCPI23_3:
	.xword	4594663129421706509     // double 0.15251991700635195
.LCPI23_4:
	.xword	4594697984454023993     // double 0.15348733849142507
.LCPI23_5:
	.xword	4595720334995533919     // double 0.18186326625198299
.LCPI23_6:
	.xword	4597174388798116889     // double 0.22222136651876737
.LCPI23_7:
	.xword	4598818591083325831     // double 0.28571429474654803
.LCPI23_8:
	.xword	4600877379320812398     // double 0.3999999999507996
.LCPI23_9:
	.xword	4604180019048438079     // double 0.66666666666677787
.LCPI23_10:
	.xword	4604418534313441775     // double 0.69314718055994529
.LCPI23_11:
	.xword	9218868437227405312     // double +Inf
.LCPI23_12:
	.xword	9221120237041090560     // double NaN
.LCPI23_13:
	.xword	-4503599627370496       // double -Inf
	.text
	.globl	xlog
	.p2align	2
	.type	xlog,@function
xlog:                                   // @xlog
	.cfi_startproc
// BB#0:
	addvl	sp, sp, #-1
	str	p4, [sp, #7, mul vl]
.Lcfi192:                               // cfa = SP + 0 + VG * 8
	.cfi_escape 0x0f, 0x0d, 0x11, 0x08, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi193:                               // cfi(P4) = SP + 0 + VG * 7
	.cfi_escape 0x10, 0x34, 0x0d, 0x11, 0x07, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
	adrp	x8, .LCPI23_0
	ldr	d2, [x8, :lo12:.LCPI23_0]
	adrp	x8, .LCPI23_1
	ldr	d3, [x8, :lo12:.LCPI23_1]
	adrp	x8, .LCPI23_2
	ldr	d5, [x8, :lo12:.LCPI23_2]
	orr	w8, wzr, #0x7ff
	mov	z4.d, d2
	mov	z2.s, w8
	orr	w8, wzr, #0x3ff
	mov	z6.s, w8
	adrp	x8, .LCPI23_11
	ldr	d7, [x8, :lo12:.LCPI23_11]
	ptrue	p0.b
	mov	z1.d, z0.d
	mov	z3.d, d3
	fcmgt	p3.d, p0/z, z4.d, z0.d
	fmul	z1.d, p0/m, z1.d, z3.d
	mov	z0.d, p3/m, z1.d
	mov	z4.d, d5
	mov	z1.d, d7
	fcmlt	p2.d, p0/z, z0.d, #0.0
	fcmne	p4.d, p0/z, z0.d, z0.d
	mov	z3.d, z0.d
	fcmeq	p1.d, p0/z, z0.d, z1.d
	orr	p2.b, p0/z, p2.b, p4.b
	fcmeq	p4.d, p0/z, z0.d, #0.0
	fmul	z0.d, p0/m, z0.d, z4.d
	lsr	z0.d, p0/m, z0.d, #32
	lsr	z0.s, p0/m, z0.s, #20
	and	z0.s, p0/m, z0.s, z2.s
	sub	z0.s, p0/m, z0.s, z6.s
	mov	z2.s, #64               // =0x40
	mov	z4.d, z0.d
	sub	z4.s, p0/m, z4.s, z2.s
	adrp	x8, .LCPI23_3
	sel	z2.s, p3, z4.s, z0.s
	ldr	d6, [x8, :lo12:.LCPI23_3]
	neg	z0.s, p0/m, z0.s
	lsl	z0.d, p0/m, z0.d, #32
	adrp	x8, .LCPI23_4
	lsl	z0.s, p0/m, z0.s, #20
	fmov	z4.d, #-1.00000000
	fmov	z5.d, #1.00000000
	ldr	d7, [x8, :lo12:.LCPI23_4]
	adrp	x8, .LCPI23_5
	add	z3.s, p0/m, z3.s, z0.s
	mov	z0.d, d6
	ldr	d6, [x8, :lo12:.LCPI23_5]
	fadd	z4.d, p0/m, z4.d, z3.d
	fadd	z5.d, p0/m, z5.d, z3.d
	fdiv	z4.d, p0/m, z4.d, z5.d
	adrp	x8, .LCPI23_6
	mov	z5.d, z4.d
	mov	z3.d, d7
	ldr	d7, [x8, :lo12:.LCPI23_6]
	adrp	x8, .LCPI23_7
	fmul	z5.d, p0/m, z5.d, z5.d
	fmad	z3.d, p0/m, z5.d, z0.d
	mov	z0.d, d6
	ldr	d6, [x8, :lo12:.LCPI23_7]
	adrp	x8, .LCPI23_8
	fmad	z3.d, p0/m, z5.d, z0.d
	mov	z0.d, d7
	ldr	d7, [x8, :lo12:.LCPI23_8]
	adrp	x8, .LCPI23_9
	fmad	z3.d, p0/m, z5.d, z0.d
	mov	z0.d, d6
	ldr	d6, [x8, :lo12:.LCPI23_9]
	fmad	z3.d, p0/m, z5.d, z0.d
	mov	z0.d, d7
	adrp	x8, .LCPI23_10
	fmad	z3.d, p0/m, z5.d, z0.d
	mov	z0.d, d6
	ldr	d6, [x8, :lo12:.LCPI23_10]
	fmad	z3.d, p0/m, z5.d, z0.d
	fmov	z0.d, #2.00000000
	adrp	x8, .LCPI23_12
	fmad	z3.d, p0/m, z5.d, z0.d
	ldr	d0, [x8, :lo12:.LCPI23_12]
	mov	z5.d, d6
	scvtf	z2.d, p0/m, z2.s
	adrp	x8, .LCPI23_13
	fmul	z5.d, p0/m, z5.d, z2.d
	ldr	d2, [x8, :lo12:.LCPI23_13]
	fmad	z4.d, p0/m, z3.d, z5.d
	mov	z0.d, d0
	sel	z1.d, p1, z1.d, z4.d
	sel	z0.d, p2, z0.d, z1.d
	mov	z1.d, d2
	mov	z0.d, p4/m, z1.d
	ldr	p4, [sp, #7, mul vl]
	addvl	sp, sp, #1
	ret
.Lfunc_end23:
	.size	xlog, .Lfunc_end23-xlog
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3               // -- Begin function xexp
.LCPI24_0:
	.xword	4609176140021203710     // double 1.4426950408889634
.LCPI24_1:
	.xword	-4618953502541336576    // double -0.69314718055966296
.LCPI24_2:
	.xword	-4804251826558276378    // double -2.8235290563031577E-13
.LCPI24_3:
	.xword	4493174897504515084     // double 2.511210703042288E-8
.LCPI24_4:
	.xword	4477106647481712390     // double 2.0812763782371645E-9
.LCPI24_5:
	.xword	4508805115798500948     // double 2.7557626281694912E-7
.LCPI24_6:
	.xword	4523617194167499591     // double 2.7557234020253882E-6
.LCPI24_7:
	.xword	4537941361545939002     // double 2.4801586874796863E-5
.LCPI24_8:
	.xword	4551452160575152637     // double 1.9841269898558658E-4
.LCPI24_9:
	.xword	4564047942369098091     // double 0.0013888888889144978
.LCPI24_10:
	.xword	4575957461383571365     // double 0.0083333333333149382
.LCPI24_11:
	.xword	4586165620538955001     // double 0.041666666666666026
.LCPI24_12:
	.xword	4595172819793696094     // double 0.16666666666666691
.LCPI24_13:
	.xword	4649454530571807875     // double 709.78271114955749
.LCPI24_14:
	.xword	-4571364728013586432    // double -1000
.LCPI24_15:
	.xword	9218868437227405312     // double +Inf
	.text
	.globl	xexp
	.p2align	2
	.type	xexp,@function
xexp:                                   // @xexp
	.cfi_startproc
// BB#0:
	addvl	sp, sp, #-3
	str	z8, [sp, #2, mul vl]
	str	z9, [sp, #1, mul vl]
	str	z10, [sp]
.Lcfi194:                               // cfa = SP + 0 + VG * 24
	.cfi_escape 0x0f, 0x0d, 0x11, 0x18, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi195:                               // cfi(Z8) = SP + 0 + VG * 16
	.cfi_escape 0x10, 0x68, 0x0d, 0x11, 0x10, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi196:                               // cfi(Z9) = SP + 0 + VG * 8
	.cfi_escape 0x10, 0x69, 0x0d, 0x11, 0x08, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi197:                               // cfi(Z10) = SP + 0 + VG * 0
	.cfi_escape 0x10, 0x6a, 0x06, 0x11, 0x00, 0x92, 0x1f, 0x00, 0x22
	adrp	x8, .LCPI24_0
	ldr	d1, [x8, :lo12:.LCPI24_0]
	adrp	x8, .LCPI24_1
	ldr	d2, [x8, :lo12:.LCPI24_1]
	adrp	x8, .LCPI24_2
	mov	z3.d, d1
	ldr	d1, [x8, :lo12:.LCPI24_2]
	adrp	x8, .LCPI24_3
	ldr	d4, [x8, :lo12:.LCPI24_3]
	adrp	x8, .LCPI24_4
	mov	z2.d, d2
	mov	z5.d, d1
	ldr	d1, [x8, :lo12:.LCPI24_4]
	adrp	x8, .LCPI24_5
	ldr	d6, [x8, :lo12:.LCPI24_5]
	adrp	x8, .LCPI24_6
	ldr	d7, [x8, :lo12:.LCPI24_6]
	adrp	x8, .LCPI24_7
	ptrue	p0.b
	mov	z9.d, z0.d
	ldr	d8, [x8, :lo12:.LCPI24_7]
	adrp	x8, .LCPI24_8
	fmul	z9.d, p0/m, z9.d, z3.d
	frinta	z3.d, p0/m, z9.d
	ldr	d9, [x8, :lo12:.LCPI24_8]
	mov	z10.d, z3.d
	fmad	z10.d, p0/m, z2.d, z0.d
	mov	z4.d, d4
	mov	z1.d, d1
	frinta	z2.d, p0/m, z3.d
	fmad	z3.d, p0/m, z5.d, z10.d
	adrp	x8, .LCPI24_9
	mov	z6.d, d6
	mov	z7.d, d7
	mov	z8.d, d8
	mov	z5.d, d9
	ldr	d9, [x8, :lo12:.LCPI24_9]
	fmad	z1.d, p0/m, z3.d, z4.d
	adrp	x8, .LCPI24_10
	fmad	z1.d, p0/m, z3.d, z6.d
	ldr	d6, [x8, :lo12:.LCPI24_10]
	adrp	x8, .LCPI24_11
	fmad	z1.d, p0/m, z3.d, z7.d
	ldr	d7, [x8, :lo12:.LCPI24_11]
	fmad	z1.d, p0/m, z3.d, z8.d
	mov	z4.d, d9
	adrp	x8, .LCPI24_12
	fmad	z1.d, p0/m, z3.d, z5.d
	mov	z6.d, d6
	fmad	z1.d, p0/m, z3.d, z4.d
	mov	z4.d, d7
	ldr	d7, [x8, :lo12:.LCPI24_12]
	fmad	z1.d, p0/m, z3.d, z6.d
	adrp	x8, .LCPI24_13
	fmad	z1.d, p0/m, z3.d, z4.d
	mov	z4.d, d7
	ldr	d7, [x8, :lo12:.LCPI24_13]
	orr	w8, wzr, #0x3ff
	fmov	z5.d, #0.50000000
	fmad	z1.d, p0/m, z3.d, z4.d
	mov	z4.s, w8
	adrp	x8, .LCPI24_14
	fmad	z1.d, p0/m, z3.d, z5.d
	mov	z5.d, d7
	ldr	d7, [x8, :lo12:.LCPI24_14]
	fmov	z6.d, #1.00000000
	fcvtzs	z2.s, p0/m, z2.d
	adrp	x8, .LCPI24_15
	fmad	z1.d, p0/m, z3.d, z6.d
	fcmgt	p1.d, p0/z, z0.d, z5.d
	mov	z5.d, z2.d
	fmad	z1.d, p0/m, z3.d, z6.d
	mov	z3.d, d7
	ldr	d6, [x8, :lo12:.LCPI24_15]
	mov	z7.d, z4.d
	asr	z5.s, p0/m, z5.s, #1
	add	z7.s, p0/m, z7.s, z5.s
	sub	z2.s, p0/m, z2.s, z5.s
	add	z4.s, p0/m, z4.s, z2.s
	lsl	z7.d, p0/m, z7.d, #32
	lsl	z7.s, p0/m, z7.s, #20
	lsl	z4.d, p0/m, z4.d, #32
	mov	z2.d, d6
	lsl	z4.s, p0/m, z4.s, #20
	fmul	z1.d, p0/m, z1.d, z7.d
	ldr	z8, [sp, #2, mul vl]
	ldr	z9, [sp, #1, mul vl]
	ldr	z10, [sp]
	fmul	z1.d, p0/m, z1.d, z4.d
	fcmgt	p0.d, p0/z, z3.d, z0.d
	sel	z0.d, p1, z2.d, z1.d
	mov	z1.d, #0                // =0x0
	mov	z0.d, p0/m, z1.d
	addvl	sp, sp, #3
	ret
.Lfunc_end24:
	.size	xexp, .Lfunc_end24-xexp
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3               // -- Begin function xlog_u1
.LCPI25_0:
	.xword	4503599627370496        // double 2.2250738585072014E-308
.LCPI25_1:
	.xword	4895412794951729152     // double 1.8446744073709552E+19
.LCPI25_2:
	.xword	4608683618675807573     // double 1.3333333333333333
.LCPI25_3:
	.xword	4594664678231019140     // double 0.15256290510034287
.LCPI25_4:
	.xword	4594687909374154366     // double 0.15320769885027014
.LCPI25_5:
	.xword	4595720238692065333     // double 0.1818605932937786
.LCPI25_6:
	.xword	4597174391877324174     // double 0.222221451983938
.LCPI25_7:
	.xword	4598818591056896581     // double 0.28571429327942993
.LCPI25_8:
	.xword	4600877379321041642     // double 0.3999999999635252
.LCPI25_9:
	.xword	4604180019048437678     // double 0.66666666666673335
.LCPI25_10:
	.xword	4604418534313441775     // double 0.69314718055994529
.LCPI25_11:
	.xword	4358002977218854975     // double 2.3190468138462996E-17
.LCPI25_12:
	.xword	9218868437227405312     // double +Inf
.LCPI25_13:
	.xword	9221120237041090560     // double NaN
.LCPI25_14:
	.xword	-4503599627370496       // double -Inf
	.text
	.globl	xlog_u1
	.p2align	2
	.type	xlog_u1,@function
xlog_u1:                                // @xlog_u1
	.cfi_startproc
// BB#0:
	addvl	sp, sp, #-4
	str	z8, [sp, #3, mul vl]
	str	z9, [sp, #2, mul vl]
	str	z10, [sp, #1, mul vl]
	str	z11, [sp]
	addvl	sp, sp, #-1
	str	p4, [sp, #7, mul vl]
.Lcfi198:                               // cfa = SP + 0 + VG * 40
	.cfi_escape 0x0f, 0x0d, 0x11, 0x28, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi199:                               // cfi(Z8) = SP + 0 + VG * 32
	.cfi_escape 0x10, 0x68, 0x0d, 0x11, 0x20, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi200:                               // cfi(Z9) = SP + 0 + VG * 24
	.cfi_escape 0x10, 0x69, 0x0d, 0x11, 0x18, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi201:                               // cfi(Z10) = SP + 0 + VG * 16
	.cfi_escape 0x10, 0x6a, 0x0d, 0x11, 0x10, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi202:                               // cfi(Z11) = SP + 0 + VG * 8
	.cfi_escape 0x10, 0x6b, 0x0d, 0x11, 0x08, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi203:                               // cfi(P4) = SP + 0 + VG * 7
	.cfi_escape 0x10, 0x34, 0x0d, 0x11, 0x07, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
	adrp	x8, .LCPI25_0
	ldr	d1, [x8, :lo12:.LCPI25_0]
	adrp	x8, .LCPI25_1
	ldr	d9, [x8, :lo12:.LCPI25_1]
	adrp	x8, .LCPI25_2
	ldr	d5, [x8, :lo12:.LCPI25_2]
	orr	w8, wzr, #0x7ff
	mov	z3.s, w8
	orr	w8, wzr, #0x3ff
	mov	z8.s, w8
	adrp	x8, .LCPI25_10
	ldr	d10, [x8, :lo12:.LCPI25_10]
	adrp	x8, .LCPI25_12
	ldr	d11, [x8, :lo12:.LCPI25_12]
	ptrue	p0.b
	mov	z2.d, z0.d
	mov	z4.d, d1
	mov	z9.d, d9
	fcmgt	p4.d, p0/z, z4.d, z0.d
	fmul	z2.d, p0/m, z2.d, z9.d
	mov	z0.d, p4/m, z2.d
	mov	z5.d, d5
	mov	z2.d, d11
	fcmlt	p2.d, p0/z, z0.d, #0.0
	fcmne	p3.d, p0/z, z0.d, z0.d
	mov	z4.d, z0.d
	fcmeq	p1.d, p0/z, z0.d, z2.d
	orr	p2.b, p0/z, p2.b, p3.b
	fcmeq	p3.d, p0/z, z0.d, #0.0
	fmul	z0.d, p0/m, z0.d, z5.d
	lsr	z0.d, p0/m, z0.d, #32
	lsr	z0.s, p0/m, z0.s, #20
	and	z0.s, p0/m, z0.s, z3.s
	sub	z0.s, p0/m, z0.s, z8.s
	mov	z6.s, #64               // =0x40
	mov	z5.d, z0.d
	sub	z5.s, p0/m, z5.s, z6.s
	adrp	x8, .LCPI25_11
	sel	z5.s, p4, z5.s, z0.s
	neg	z0.s, p0/m, z0.s
	ldr	d3, [x8, :lo12:.LCPI25_11]
	lsl	z0.d, p0/m, z0.d, #32
	mov	z9.d, d10
	lsl	z0.s, p0/m, z0.s, #20
	fmov	z7.d, #1.00000000
	mov	z10.d, z9.d
	add	z4.s, p0/m, z4.s, z0.s
	scvtf	z0.d, p0/m, z5.s
	mov	z8.d, z7.d
	fmul	z10.d, p0/m, z10.d, z0.d
	mov	z3.d, d3
	fadd	z8.d, p0/m, z8.d, z4.d
	fnmsb	z9.d, p0/m, z0.d, z10.d
	fmov	z1.d, #-1.00000000
	fmad	z3.d, p0/m, z0.d, z9.d
	mov	z0.d, z8.d
	mov	z6.d, z1.d
	mov	z9.d, z8.d
	fsub	z0.d, p0/m, z0.d, #1.0
	fadd	z6.d, p0/m, z6.d, z4.d
	mov	z5.d, z4.d
	fsub	z9.d, p0/m, z9.d, z0.d
	fsub	z4.d, p0/m, z4.d, z0.d
	mov	z0.d, z8.d
	fdivr	z0.d, p0/m, z0.d, z7.d
	fmsb	z8.d, p0/m, z0.d, z7.d
	fsub	z7.d, p0/m, z7.d, z9.d
	mov	z9.d, z6.d
	fmul	z9.d, p0/m, z9.d, z0.d
	fadd	z7.d, p0/m, z7.d, z4.d
	mov	z4.d, z0.d
	mov	z11.d, z6.d
	fnmsb	z4.d, p0/m, z6.d, z9.d
	fsub	z6.d, p0/m, z6.d, z1.d
	adrp	x8, .LCPI25_3
	fsub	z11.d, p0/m, z11.d, z6.d
	fsub	z5.d, p0/m, z5.d, z6.d
	ldr	d6, [x8, :lo12:.LCPI25_3]
	adrp	x8, .LCPI25_4
	fmsb	z7.d, p0/m, z0.d, z8.d
	fsub	z1.d, p0/m, z1.d, z11.d
	ldr	d8, [x8, :lo12:.LCPI25_4]
	adrp	x8, .LCPI25_5
	fadd	z1.d, p0/m, z1.d, z5.d
	mov	z5.d, d6
	ldr	d6, [x8, :lo12:.LCPI25_5]
	adrp	x8, .LCPI25_6
	fmad	z1.d, p0/m, z0.d, z4.d
	mov	z0.d, d8
	ldr	d4, [x8, :lo12:.LCPI25_6]
	adrp	x8, .LCPI25_7
	mov	z8.d, z9.d
	fmad	z8.d, p0/m, z7.d, z1.d
	mov	z1.d, d6
	ldr	d6, [x8, :lo12:.LCPI25_7]
	mov	z7.d, z9.d
	adrp	x8, .LCPI25_8
	fmul	z7.d, p0/m, z7.d, z7.d
	fmad	z0.d, p0/m, z7.d, z5.d
	ldr	d5, [x8, :lo12:.LCPI25_8]
	adrp	x8, .LCPI25_9
	mov	z4.d, d4
	fmad	z0.d, p0/m, z7.d, z1.d
	mov	z1.d, d6
	ldr	d6, [x8, :lo12:.LCPI25_9]
	fmad	z0.d, p0/m, z7.d, z4.d
	mov	z4.d, d5
	fmad	z0.d, p0/m, z7.d, z1.d
	mov	z1.d, d6
	fmad	z0.d, p0/m, z7.d, z4.d
	mov	z4.d, z10.d
	fmad	z0.d, p0/m, z7.d, z1.d
	fmul	z7.d, p0/m, z7.d, z9.d
	fmul	z9.d, p0/m, z9.d, #2.0
	adrp	x8, .LCPI25_13
	fadd	z4.d, p0/m, z4.d, z9.d
	ldr	d5, [x8, :lo12:.LCPI25_13]
	fmul	z7.d, p0/m, z7.d, z0.d
	fsub	z10.d, p0/m, z10.d, z4.d
	mov	z0.d, z4.d
	adrp	x8, .LCPI25_14
	fadd	z10.d, p0/m, z10.d, z9.d
	fadd	z0.d, p0/m, z0.d, z7.d
	ldr	d1, [x8, :lo12:.LCPI25_14]
	fmul	z8.d, p0/m, z8.d, #2.0
	fadd	z10.d, p0/m, z10.d, z3.d
	fsub	z4.d, p0/m, z4.d, z0.d
	fadd	z10.d, p0/m, z10.d, z8.d
	fadd	z4.d, p0/m, z4.d, z7.d
	fadd	z4.d, p0/m, z4.d, z10.d
	fadd	z0.d, p0/m, z0.d, z4.d
	mov	z3.d, d5
	mov	z1.d, d1
	ldr	p4, [sp, #7, mul vl]
	ldr	z8, [sp, #4, mul vl]
	ldr	z9, [sp, #3, mul vl]
	ldr	z10, [sp, #2, mul vl]
	ldr	z11, [sp, #1, mul vl]
	mov	z0.d, p1/m, z2.d
	mov	z0.d, p2/m, z3.d
	mov	z0.d, p3/m, z1.d
	addvl	sp, sp, #5
	ret
.Lfunc_end25:
	.size	xlog_u1, .Lfunc_end25-xlog_u1
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3               // -- Begin function xpow
.LCPI26_0:
	.xword	4467570830351532032     // double 4.6566128730773926E-10
.LCPI26_1:
	.xword	-4476578029606273024    // double -2147483648
.LCPI26_2:
	.xword	4845873199050653696     // double 9007199254740992
.LCPI26_3:
	.xword	4503599627370496        // double 2.2250738585072014E-308
.LCPI26_4:
	.xword	4895412794951729152     // double 1.8446744073709552E+19
.LCPI26_5:
	.xword	4608683618675807573     // double 1.3333333333333333
.LCPI26_6:
	.xword	4592103623678139665     // double 0.10323968090107295
.LCPI26_7:
	.xword	4593041514021983443     // double 0.11625552407993504
.LCPI26_8:
	.xword	4593149548915821834     // double 0.117754809412464
.LCPI26_9:
	.xword	4593971732982892124     // double 0.13332981086846274
.LCPI26_10:
	.xword	4594710914779377617     // double 0.15384622711451226
.LCPI26_11:
	.xword	4595718710622739185     // double 0.18181818085005078
.LCPI26_12:
	.xword	4597174419628366207     // double 0.22222222223008356
.LCPI26_13:
	.xword	4598818590920614400     // double 0.28571428571424917
.LCPI26_14:
	.xword	4600877379321698715     // double 0.40000000000000008
.LCPI26_15:
	.xword	4604418534313441775     // double 0.69314718055994529
.LCPI26_16:
	.xword	4358002977218854975     // double 2.3190468138462996E-17
.LCPI26_17:
	.xword	4604180019048437077     // double 0.66666666666666663
.LCPI26_18:
	.xword	4361155696968859648     // double 3.8055496254241206E-17
.LCPI26_19:
	.xword	4609176140021203710     // double 1.4426950408889634
.LCPI26_20:
	.xword	-4618953502541336576    // double -0.69314718055966296
.LCPI26_21:
	.xword	-4804251826558276378    // double -2.8235290563031577E-13
.LCPI26_22:
	.xword	4508818525505041837     // double 2.7628616677027065E-7
.LCPI26_23:
	.xword	4493173344431265465     // double 2.5106968342095042E-8
.LCPI26_24:
	.xword	4523617197863282270     // double 2.7557249672502357E-6
.LCPI26_25:
	.xword	4537941335137339675     // double 2.4801497398981979E-5
.LCPI26_26:
	.xword	4551452160568640317     // double 1.984126988090698E-4
.LCPI26_27:
	.xword	4564047942392540283     // double 0.0013888888939977129
.LCPI26_28:
	.xword	4575957461383576424     // double 0.0083333333333237141
.LCPI26_29:
	.xword	4586165620538936976     // double 0.041666666666540952
.LCPI26_30:
	.xword	4595172819793696088     // double 0.16666666666666674
.LCPI26_31:
	.xword	4602678819172646921     // double 0.500000000000001
.LCPI26_32:
	.xword	-4571364728013586432    // double -1000
.LCPI26_33:
	.xword	4649454530571807875     // double 709.78271114955749
.LCPI26_34:
	.xword	9218868437227405312     // double +Inf
.LCPI26_35:
	.xword	9221120237041090560     // double NaN
.LCPI26_36:
	.xword	-9223372036854775808    // double -0
.LCPI26_37:
	.xword	-1                      // double NaN
	.text
	.globl	xpow
	.p2align	2
	.type	xpow,@function
xpow:                                   // @xpow
	.cfi_startproc
// BB#0:
	addvl	sp, sp, #-16
	str	z8, [sp, #15, mul vl]
	str	z9, [sp, #14, mul vl]
	str	z10, [sp, #13, mul vl]
	str	z11, [sp, #12, mul vl]
	str	z12, [sp, #11, mul vl]
	str	z13, [sp, #10, mul vl]
	str	z14, [sp, #9, mul vl]
	str	z15, [sp, #8, mul vl]
	str	z16, [sp, #7, mul vl]
	str	z17, [sp, #6, mul vl]
	str	z18, [sp, #5, mul vl]
	str	z19, [sp, #4, mul vl]
	str	z20, [sp, #3, mul vl]
	str	z21, [sp, #2, mul vl]
	str	z22, [sp, #1, mul vl]
	str	z23, [sp]
	addvl	sp, sp, #-1
	str	p4, [sp, #7, mul vl]
	str	p5, [sp, #6, mul vl]
	str	p6, [sp, #5, mul vl]
.Lcfi204:                               // cfa = SP + 0 + VG * 136
	.cfi_escape 0x0f, 0x0e, 0x11, 0x88, 0x01, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi205:                               // cfi(Z8) = SP + 0 + VG * 128
	.cfi_escape 0x10, 0x68, 0x0e, 0x11, 0x80, 0x01, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi206:                               // cfi(Z9) = SP + 0 + VG * 120
	.cfi_escape 0x10, 0x69, 0x0e, 0x11, 0xf8, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi207:                               // cfi(Z10) = SP + 0 + VG * 112
	.cfi_escape 0x10, 0x6a, 0x0e, 0x11, 0xf0, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi208:                               // cfi(Z11) = SP + 0 + VG * 104
	.cfi_escape 0x10, 0x6b, 0x0e, 0x11, 0xe8, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi209:                               // cfi(Z12) = SP + 0 + VG * 96
	.cfi_escape 0x10, 0x6c, 0x0e, 0x11, 0xe0, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi210:                               // cfi(Z13) = SP + 0 + VG * 88
	.cfi_escape 0x10, 0x6d, 0x0e, 0x11, 0xd8, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi211:                               // cfi(Z14) = SP + 0 + VG * 80
	.cfi_escape 0x10, 0x6e, 0x0e, 0x11, 0xd0, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi212:                               // cfi(Z15) = SP + 0 + VG * 72
	.cfi_escape 0x10, 0x6f, 0x0e, 0x11, 0xc8, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi213:                               // cfi(Z16) = SP + 0 + VG * 64
	.cfi_escape 0x10, 0x70, 0x0e, 0x11, 0xc0, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi214:                               // cfi(Z17) = SP + 0 + VG * 56
	.cfi_escape 0x10, 0x71, 0x0d, 0x11, 0x38, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi215:                               // cfi(Z18) = SP + 0 + VG * 48
	.cfi_escape 0x10, 0x72, 0x0d, 0x11, 0x30, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi216:                               // cfi(Z19) = SP + 0 + VG * 40
	.cfi_escape 0x10, 0x73, 0x0d, 0x11, 0x28, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi217:                               // cfi(Z20) = SP + 0 + VG * 32
	.cfi_escape 0x10, 0x74, 0x0d, 0x11, 0x20, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi218:                               // cfi(Z21) = SP + 0 + VG * 24
	.cfi_escape 0x10, 0x75, 0x0d, 0x11, 0x18, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi219:                               // cfi(Z22) = SP + 0 + VG * 16
	.cfi_escape 0x10, 0x76, 0x0d, 0x11, 0x10, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi220:                               // cfi(Z23) = SP + 0 + VG * 8
	.cfi_escape 0x10, 0x77, 0x0d, 0x11, 0x08, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi221:                               // cfi(P4) = SP + 0 + VG * 7
	.cfi_escape 0x10, 0x34, 0x0d, 0x11, 0x07, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi222:                               // cfi(P5) = SP + 0 + VG * 6
	.cfi_escape 0x10, 0x35, 0x0d, 0x11, 0x06, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi223:                               // cfi(P6) = SP + 0 + VG * 5
	.cfi_escape 0x10, 0x36, 0x0d, 0x11, 0x05, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
	adrp	x8, .LCPI26_0
	ldr	d2, [x8, :lo12:.LCPI26_0]
	adrp	x8, .LCPI26_1
	ldr	d3, [x8, :lo12:.LCPI26_1]
	adrp	x8, .LCPI26_2
	mov	z4.d, d2
	ldr	d2, [x8, :lo12:.LCPI26_2]
	adrp	x8, .LCPI26_3
	mov	z13.d, d3
	ldr	d3, [x8, :lo12:.LCPI26_3]
	adrp	x8, .LCPI26_4
	ldr	d7, [x8, :lo12:.LCPI26_4]
	ptrue	p0.b
	mov	z8.d, z1.d
	mov	z6.d, d2
	adrp	x8, .LCPI26_5
	fmul	z8.d, p0/m, z8.d, z4.d
	fabs	z4.d, p0/m, z1.d
	mov	z14.d, d3
	ldr	d10, [x8, :lo12:.LCPI26_5]
	fcmgt	p1.d, p0/z, z4.d, z6.d
	fcmgt	p3.d, p0/z, z6.d, z4.d
	fabs	z6.d, p0/m, z0.d
	orr	w8, wzr, #0x7ff
	mov	z17.d, d7
	fcmgt	p2.d, p0/z, z14.d, z6.d
	mov	z14.d, z6.d
	mov	z15.s, w8
	orr	w8, wzr, #0x3ff
	fmul	z14.d, p0/m, z14.d, z17.d
	mov	z3.s, w8
	adrp	x8, .LCPI26_6
	sel	z22.d, p2, z14.d, z6.d
	ldr	d7, [x8, :lo12:.LCPI26_6]
	mov	z18.d, d10
	mov	z14.d, z22.d
	fmul	z14.d, p0/m, z14.d, z18.d
	adrp	x8, .LCPI26_7
	lsr	z14.d, p0/m, z14.d, #32
	ldr	d10, [x8, :lo12:.LCPI26_7]
	adrp	x8, .LCPI26_15
	frintz	z8.d, p0/m, z8.d
	lsr	z14.s, p0/m, z14.s, #20
	mov	z11.d, d7
	ldr	d7, [x8, :lo12:.LCPI26_15]
	fmad	z13.d, p0/m, z8.d, z1.d
	and	z14.s, p0/m, z14.s, z15.s
	mov	z9.s, #1                // =0x1
	fcvtzs	z17.s, p0/m, z13.d
	sub	z14.s, p0/m, z14.s, z3.s
	mov	z16.s, #64              // =0x40
	adrp	x8, .LCPI26_16
	and	z17.s, p0/m, z17.s, z9.s
	mov	z9.d, z14.d
	ldr	d12, [x8, :lo12:.LCPI26_16]
	sub	z9.s, p0/m, z9.s, z16.s
	neg	z15.s, p0/m, z14.s
	mov	z10.d, d10
	mov	z19.d, d7
	frintz	z8.d, p0/m, z13.d
	lsl	z15.d, p0/m, z15.d, #32
	sel	z9.s, p2, z9.s, z14.s
	fmov	z2.d, #1.00000000
	fcmeq	p4.d, p0/z, z8.d, z13.d
	mov	z8.d, z19.d
	lsl	z15.s, p0/m, z15.s, #20
	scvtf	z9.d, p0/m, z9.s
	mov	z23.d, z2.d
	add	z22.s, p0/m, z22.s, z15.s
	fmul	z8.d, p0/m, z8.d, z9.d
	fmov	z5.d, #-1.00000000
	mov	z7.d, d12
	fadd	z23.d, p0/m, z23.d, z22.d
	fnmsb	z19.d, p0/m, z9.d, z8.d
	adrp	x8, .LCPI26_8
	mov	z21.d, z5.d
	fmad	z7.d, p0/m, z9.d, z19.d
	mov	z9.d, z23.d
	ldr	d20, [x8, :lo12:.LCPI26_8]
	adrp	x8, .LCPI26_9
	cmpeq	p5.s, p0/z, z17.s, #1
	fadd	z21.d, p0/m, z21.d, z22.d
	mov	z15.d, z23.d
	fsub	z9.d, p0/m, z9.d, #1.0
	mov	z17.d, z23.d
	ldr	d12, [x8, :lo12:.LCPI26_9]
	adrp	x8, .LCPI26_10
	mov	z14.d, z22.d
	fsub	z15.d, p0/m, z15.d, z9.d
	fsub	z22.d, p0/m, z22.d, z9.d
	mov	z9.d, z21.d
	fdivr	z17.d, p0/m, z17.d, z2.d
	fmul	z9.d, p0/m, z9.d, z17.d
	mov	z18.d, z17.d
	ldr	d19, [x8, :lo12:.LCPI26_10]
	mov	z16.d, z21.d
	fnmsb	z18.d, p0/m, z21.d, z9.d
	fsub	z21.d, p0/m, z21.d, z5.d
	orr	p2.b, p0/z, p4.b, p1.b
	and	p1.b, p0/z, p5.b, p3.b
	mov	z13.d, z2.d
	fsub	z16.d, p0/m, z16.d, z21.d
	adrp	x8, .LCPI26_11
	and	p1.b, p0/z, p1.b, p2.b
	fsub	z13.d, p0/m, z13.d, z15.d
	fsub	z14.d, p0/m, z14.d, z21.d
	mov	z15.d, d20
	sel	z20.d, p1, z5.d, z2.d
	fsub	z5.d, p0/m, z5.d, z16.d
	mov	z16.d, d12
	ldr	d12, [x8, :lo12:.LCPI26_11]
	adrp	x8, .LCPI26_12
	fadd	z5.d, p0/m, z5.d, z14.d
	mov	z14.d, d19
	ldr	d19, [x8, :lo12:.LCPI26_12]
	fadd	z13.d, p0/m, z13.d, z22.d
	fmsb	z23.d, p0/m, z17.d, z2.d
	fmsb	z13.d, p0/m, z17.d, z23.d
	fmad	z5.d, p0/m, z17.d, z18.d
	mov	z17.d, d12
	mov	z12.d, z9.d
	fmad	z12.d, p0/m, z13.d, z5.d
	mov	z5.d, d19
	mov	z19.d, z9.d
	fmul	z19.d, p0/m, z19.d, z19.d
	adrp	x8, .LCPI26_13
	fmad	z10.d, p0/m, z19.d, z11.d
	ldr	d18, [x8, :lo12:.LCPI26_13]
	adrp	x8, .LCPI26_14
	fmad	z10.d, p0/m, z19.d, z15.d
	ldr	d13, [x8, :lo12:.LCPI26_14]
	fmad	z10.d, p0/m, z19.d, z16.d
	fmad	z10.d, p0/m, z19.d, z14.d
	adrp	x8, .LCPI26_17
	fmad	z10.d, p0/m, z19.d, z17.d
	mov	z11.d, d18
	ldr	d18, [x8, :lo12:.LCPI26_17]
	adrp	x8, .LCPI26_18
	fmad	z10.d, p0/m, z19.d, z5.d
	mov	z13.d, d13
	ldr	d15, [x8, :lo12:.LCPI26_18]
	fmad	z10.d, p0/m, z19.d, z11.d
	mov	z16.d, z9.d
	mov	z14.d, z9.d
	mov	z11.d, z19.d
	fmad	z10.d, p0/m, z19.d, z13.d
	fadd	z16.d, p0/m, z16.d, z16.d
	fnmsb	z14.d, p0/m, z14.d, z19.d
	fmul	z11.d, p0/m, z11.d, z10.d
	mov	z17.d, z19.d
	fmad	z16.d, p0/m, z12.d, z14.d
	mov	z14.d, z19.d
	mov	z5.d, z19.d
	fnmsb	z19.d, p0/m, z10.d, z11.d
	mov	z13.d, z16.d
	fmad	z16.d, p0/m, z10.d, z19.d
	mov	z10.d, d18
	mov	z15.d, d15
	fmul	z17.d, p0/m, z17.d, z9.d
	fnmsb	z14.d, p0/m, z9.d, z17.d
	fadd	z16.d, p0/m, z16.d, z15.d
	mov	z15.d, z11.d
	fmad	z13.d, p0/m, z9.d, z14.d
	mov	z14.d, z17.d
	fadd	z15.d, p0/m, z15.d, z10.d
	fmad	z5.d, p0/m, z12.d, z13.d
	mov	z13.d, z17.d
	fmul	z14.d, p0/m, z14.d, z15.d
	fnmsb	z13.d, p0/m, z15.d, z14.d
	fmad	z5.d, p0/m, z15.d, z13.d
	mov	z13.d, z15.d
	fsub	z15.d, p0/m, z15.d, z11.d
	fsub	z13.d, p0/m, z13.d, z15.d
	fsub	z10.d, p0/m, z10.d, z15.d
	fsub	z11.d, p0/m, z11.d, z13.d
	adrp	x8, .LCPI26_32
	fadd	z11.d, p0/m, z11.d, z10.d
	ldr	d10, [x8, :lo12:.LCPI26_32]
	adrp	x8, .LCPI26_35
	ldr	d13, [x8, :lo12:.LCPI26_35]
	adrp	x8, .LCPI26_36
	ldr	d15, [x8, :lo12:.LCPI26_36]
	mov	z19.d, z8.d
	fmul	z9.d, p0/m, z9.d, #2.0
	fadd	z19.d, p0/m, z19.d, z9.d
	fadd	z11.d, p0/m, z11.d, z16.d
	adrp	x8, .LCPI26_19
	fsub	z8.d, p0/m, z8.d, z19.d
	fmad	z17.d, p0/m, z11.d, z5.d
	ldr	d11, [x8, :lo12:.LCPI26_19]
	adrp	x8, .LCPI26_34
	fadd	z8.d, p0/m, z8.d, z9.d
	mov	z10.d, d10
	mov	z5.d, d13
	mov	z13.d, d15
	ldr	d15, [x8, :lo12:.LCPI26_34]
	fadd	z8.d, p0/m, z8.d, z7.d
	fmul	z12.d, p0/m, z12.d, #2.0
	fadd	z8.d, p0/m, z8.d, z12.d
	mov	z12.d, z19.d
	fcmeq	p4.d, p0/z, z0.d, #0.0
	sel	z16.d, p2, z20.d, z5.d
	fneg	z5.d, p0/m, z1.d
	fadd	z12.d, p0/m, z12.d, z14.d
	fcmgt	p6.d, p0/z, z0.d, #0.0
	fcmne	p5.d, p0/z, z0.d, z0.d
	fcmeq	p3.d, p0/z, z0.d, z2.d
	fcmne	p2.d, p0/z, z1.d, z1.d
	sel	z5.d, p4, z5.d, z1.d
	mov	z18.d, z2.d
	and	z0.s, p0/m, z0.s, z13.s
	fsub	z19.d, p0/m, z19.d, z12.d
	adrp	x8, .LCPI26_20
	orr	p2.b, p0/z, p5.b, p2.b
	fcmlt	p5.d, p0/z, z5.d, #0.0
	eor	z18.s, p0/m, z18.s, z0.s
	mov	z0.d, d15
	mov	z5.d, #0                // =0x0
	fadd	z19.d, p0/m, z19.d, z14.d
	mov	z14.d, z12.d
	ldr	d9, [x8, :lo12:.LCPI26_20]
	adrp	x8, .LCPI26_21
	sel	z7.d, p5, z5.d, z0.d
	fcmeq	p5.d, p0/z, z6.d, z0.d
	fadd	z19.d, p0/m, z19.d, z8.d
	fmul	z14.d, p0/m, z14.d, z1.d
	orr	p4.b, p0/z, p5.b, p4.b
	fcmgt	p5.d, p0/z, z10.d, z14.d
	mov	z10.d, d11
	ldr	d11, [x8, :lo12:.LCPI26_21]
	adrp	x8, .LCPI26_33
	fadd	z19.d, p0/m, z19.d, z17.d
	fnmsb	z12.d, p0/m, z1.d, z14.d
	ldr	d15, [x8, :lo12:.LCPI26_33]
	sel	z8.d, p1, z18.d, z2.d
	fcmeq	p1.d, p0/z, z1.d, #0.0
	fmad	z19.d, p0/m, z1.d, z12.d
	and	z1.s, p0/m, z1.s, z13.s
	mov	z13.d, z14.d
	fadd	z13.d, p0/m, z13.d, z19.d
	fsub	z6.d, p0/m, z6.d, #1.0
	fmul	z13.d, p0/m, z13.d, z10.d
	eor	z6.s, p0/m, z6.s, z1.s
	frinta	z10.d, p0/m, z13.d
	mov	z9.d, d9
	mov	z11.d, d11
	mov	z12.d, d15
	sel	z15.d, p6, z2.d, z16.d
	fcmeq	p6.d, p0/z, z6.d, #0.0
	mov	z13.d, z10.d
	sel	z1.d, p6, z2.d, z0.d
	fcmlt	p6.d, p0/z, z6.d, #0.0
	mov	z6.d, z14.d
	fmul	z13.d, p0/m, z13.d, z9.d
	fadd	z6.d, p0/m, z6.d, z13.d
	mov	z9.d, z6.d
	mov	z1.d, p6/m, z5.d
	fcmgt	p6.d, p0/z, z14.d, z12.d
	frinta	z12.d, p0/m, z10.d
	fmul	z10.d, p0/m, z10.d, z11.d
	mov	z11.d, z6.d
	fsub	z9.d, p0/m, z9.d, z14.d
	fsub	z11.d, p0/m, z11.d, z9.d
	fsub	z13.d, p0/m, z13.d, z9.d
	mov	z9.d, z6.d
	fadd	z9.d, p0/m, z9.d, z10.d
	fsub	z14.d, p0/m, z14.d, z11.d
	mov	z11.d, z9.d
	adrp	x8, .LCPI26_22
	fadd	z14.d, p0/m, z14.d, z13.d
	mov	z13.d, z9.d
	fsub	z11.d, p0/m, z11.d, z6.d
	fsub	z13.d, p0/m, z13.d, z11.d
	fsub	z10.d, p0/m, z10.d, z11.d
	ldr	d11, [x8, :lo12:.LCPI26_22]
	adrp	x8, .LCPI26_23
	ldr	d16, [x8, :lo12:.LCPI26_23]
	adrp	x8, .LCPI26_24
	ldr	d17, [x8, :lo12:.LCPI26_24]
	adrp	x8, .LCPI26_25
	fsub	z6.d, p0/m, z6.d, z13.d
	fadd	z14.d, p0/m, z14.d, z19.d
	mov	z11.d, d11
	mov	z13.d, d16
	ldr	d16, [x8, :lo12:.LCPI26_25]
	adrp	x8, .LCPI26_26
	fadd	z6.d, p0/m, z6.d, z10.d
	mov	z10.d, d17
	ldr	d17, [x8, :lo12:.LCPI26_26]
	fadd	z6.d, p0/m, z6.d, z14.d
	mov	z14.d, z9.d
	fadd	z14.d, p0/m, z14.d, z6.d
	adrp	x8, .LCPI26_27
	fmad	z13.d, p0/m, z14.d, z11.d
	mov	z11.d, d16
	ldr	d16, [x8, :lo12:.LCPI26_27]
	fsub	z9.d, p0/m, z9.d, z14.d
	fmad	z13.d, p0/m, z14.d, z10.d
	fadd	z9.d, p0/m, z9.d, z6.d
	mov	z6.d, d17
	mov	z10.d, z14.d
	fmad	z13.d, p0/m, z14.d, z11.d
	adrp	x8, .LCPI26_28
	mov	z11.d, z14.d
	fmad	z13.d, p0/m, z14.d, z6.d
	mov	z6.d, z14.d
	fmul	z10.d, p0/m, z10.d, z10.d
	ldr	d17, [x8, :lo12:.LCPI26_28]
	adrp	x8, .LCPI26_29
	fadd	z11.d, p0/m, z11.d, z11.d
	fnmsb	z6.d, p0/m, z6.d, z10.d
	fmad	z11.d, p0/m, z9.d, z6.d
	mov	z6.d, d16
	ldr	d16, [x8, :lo12:.LCPI26_29]
	adrp	x8, .LCPI26_30
	fmad	z13.d, p0/m, z14.d, z6.d
	mov	z6.d, d17
	ldr	d17, [x8, :lo12:.LCPI26_30]
	adrp	x8, .LCPI26_31
	fmad	z13.d, p0/m, z14.d, z6.d
	mov	z6.d, d16
	ldr	d16, [x8, :lo12:.LCPI26_31]
	fmad	z13.d, p0/m, z14.d, z6.d
	mov	z6.d, d17
	fmad	z13.d, p0/m, z14.d, z6.d
	mov	z16.d, d16
	fmad	z13.d, p0/m, z14.d, z16.d
	mov	z16.d, z10.d
	fmul	z16.d, p0/m, z16.d, z13.d
	fcvtzs	z12.s, p0/m, z12.d
	fnmsb	z10.d, p0/m, z13.d, z16.d
	fmad	z11.d, p0/m, z13.d, z10.d
	mov	z13.d, z12.d
	asr	z13.s, p0/m, z13.s, #1
	sub	z12.s, p0/m, z12.s, z13.s
	mov	z10.d, z3.d
	add	z3.s, p0/m, z3.s, z12.s
	mov	z12.d, z14.d
	fadd	z12.d, p0/m, z12.d, z16.d
	mov	z6.d, z2.d
	fsub	z14.d, p0/m, z14.d, z12.d
	add	z10.s, p0/m, z10.s, z13.s
	mov	z13.d, z2.d
	fadd	z6.d, p0/m, z6.d, z12.d
	fadd	z14.d, p0/m, z14.d, z16.d
	fsub	z13.d, p0/m, z13.d, z6.d
	fadd	z14.d, p0/m, z14.d, z9.d
	fadd	z13.d, p0/m, z13.d, z12.d
	fadd	z14.d, p0/m, z14.d, z11.d
	lsl	z10.d, p0/m, z10.d, #32
	fadd	z13.d, p0/m, z13.d, z14.d
	lsl	z10.s, p0/m, z10.s, #20
	lsl	z3.d, p0/m, z3.d, #32
	fadd	z6.d, p0/m, z6.d, z13.d
	lsl	z3.s, p0/m, z3.s, #20
	fmul	z6.d, p0/m, z6.d, z10.d
	fmul	z6.d, p0/m, z6.d, z3.d
	adrp	x8, .LCPI26_37
	sel	z3.d, p5, z5.d, z6.d
	ldr	d5, [x8, :lo12:.LCPI26_37]
	mov	z3.d, p6/m, z0.d
	fcmeq	p5.d, p0/z, z4.d, z0.d
	fmul	z3.d, p0/m, z3.d, z15.d
	sel	z0.d, p5, z1.d, z3.d
	fmul	z8.d, p0/m, z8.d, z7.d
	mov	z1.d, d5
	mov	z0.d, p4/m, z8.d
	ldr	p4, [sp, #7, mul vl]
	ldr	p5, [sp, #6, mul vl]
	ldr	p6, [sp, #5, mul vl]
	ldr	z8, [sp, #16, mul vl]
	ldr	z9, [sp, #15, mul vl]
	ldr	z10, [sp, #14, mul vl]
	ldr	z11, [sp, #13, mul vl]
	ldr	z12, [sp, #12, mul vl]
	ldr	z13, [sp, #11, mul vl]
	ldr	z14, [sp, #10, mul vl]
	ldr	z15, [sp, #9, mul vl]
	ldr	z16, [sp, #8, mul vl]
	ldr	z17, [sp, #7, mul vl]
	ldr	z18, [sp, #6, mul vl]
	ldr	z19, [sp, #5, mul vl]
	ldr	z20, [sp, #4, mul vl]
	ldr	z21, [sp, #3, mul vl]
	ldr	z22, [sp, #2, mul vl]
	ldr	z23, [sp, #1, mul vl]
	mov	z0.d, p2/m, z1.d
	orr	p0.b, p0/z, p1.b, p3.b
	mov	z0.d, p0/m, z2.d
	addvl	sp, sp, #17
	ret
.Lfunc_end26:
	.size	xpow, .Lfunc_end26-xpow
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3               // -- Begin function xsinh
.LCPI27_0:
	.xword	4609176140021203710     // double 1.4426950408889634
.LCPI27_1:
	.xword	-4618953502541336576    // double -0.69314718055966296
.LCPI27_2:
	.xword	-4804251826558276378    // double -2.8235290563031577E-13
.LCPI27_3:
	.xword	4477133192604166620     // double 2.092255183563157E-9
.LCPI27_4:
	.xword	4460259295602612556     // double 1.6024722197099321E-10
.LCPI27_5:
	.xword	4493156822010575542     // double 2.5052300237826445E-8
.LCPI27_6:
	.xword	4508805044344813148     // double 2.7557248009021353E-7
.LCPI27_7:
	.xword	4523617214214796886     // double 2.7557318923860444E-6
.LCPI27_8:
	.xword	4537941361687982263     // double 2.4801587356058151E-5
.LCPI27_9:
	.xword	4551452160554094594     // double 1.9841269841480719E-4
.LCPI27_10:
	.xword	4564047942368970188     // double 0.0013888888888867633
.LCPI27_11:
	.xword	4575957461383581977     // double 0.008333333333333347
.LCPI27_12:
	.xword	4586165620538955098     // double 0.041666666666666699
.LCPI27_13:
	.xword	4595172819793696085     // double 0.16666666666666666
.LCPI27_14:
	.xword	-4571364728013586432    // double -1000
.LCPI27_15:
	.xword	4649456441864749056     // double 710
.LCPI27_16:
	.xword	9218868437227405312     // double +Inf
.LCPI27_17:
	.xword	-9223372036854775808    // double -0
.LCPI27_18:
	.xword	-1                      // double NaN
	.text
	.globl	xsinh
	.p2align	2
	.type	xsinh,@function
xsinh:                                  // @xsinh
	.cfi_startproc
// BB#0:
	addvl	sp, sp, #-9
	str	z8, [sp, #8, mul vl]
	str	z9, [sp, #7, mul vl]
	str	z10, [sp, #6, mul vl]
	str	z11, [sp, #5, mul vl]
	str	z12, [sp, #4, mul vl]
	str	z13, [sp, #3, mul vl]
	str	z14, [sp, #2, mul vl]
	str	z15, [sp, #1, mul vl]
	str	z16, [sp]
.Lcfi224:                               // cfa = SP + 0 + VG * 72
	.cfi_escape 0x0f, 0x0e, 0x11, 0xc8, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi225:                               // cfi(Z8) = SP + 0 + VG * 64
	.cfi_escape 0x10, 0x68, 0x0e, 0x11, 0xc0, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi226:                               // cfi(Z9) = SP + 0 + VG * 56
	.cfi_escape 0x10, 0x69, 0x0d, 0x11, 0x38, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi227:                               // cfi(Z10) = SP + 0 + VG * 48
	.cfi_escape 0x10, 0x6a, 0x0d, 0x11, 0x30, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi228:                               // cfi(Z11) = SP + 0 + VG * 40
	.cfi_escape 0x10, 0x6b, 0x0d, 0x11, 0x28, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi229:                               // cfi(Z12) = SP + 0 + VG * 32
	.cfi_escape 0x10, 0x6c, 0x0d, 0x11, 0x20, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi230:                               // cfi(Z13) = SP + 0 + VG * 24
	.cfi_escape 0x10, 0x6d, 0x0d, 0x11, 0x18, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi231:                               // cfi(Z14) = SP + 0 + VG * 16
	.cfi_escape 0x10, 0x6e, 0x0d, 0x11, 0x10, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi232:                               // cfi(Z15) = SP + 0 + VG * 8
	.cfi_escape 0x10, 0x6f, 0x0d, 0x11, 0x08, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi233:                               // cfi(Z16) = SP + 0 + VG * 0
	.cfi_escape 0x10, 0x70, 0x06, 0x11, 0x00, 0x92, 0x1f, 0x00, 0x22
	adrp	x8, .LCPI27_0
	ldr	d1, [x8, :lo12:.LCPI27_0]
	adrp	x8, .LCPI27_1
	ldr	d2, [x8, :lo12:.LCPI27_1]
	adrp	x8, .LCPI27_2
	ldr	d4, [x8, :lo12:.LCPI27_2]
	adrp	x8, .LCPI27_3
	mov	z1.d, d1
	mov	z3.d, d2
	ldr	d2, [x8, :lo12:.LCPI27_3]
	adrp	x8, .LCPI27_4
	ldr	d6, [x8, :lo12:.LCPI27_4]
	adrp	x8, .LCPI27_5
	ldr	d7, [x8, :lo12:.LCPI27_5]
	adrp	x8, .LCPI27_6
	ldr	d8, [x8, :lo12:.LCPI27_6]
	adrp	x8, .LCPI27_7
	ldr	d10, [x8, :lo12:.LCPI27_7]
	adrp	x8, .LCPI27_8
	ldr	d9, [x8, :lo12:.LCPI27_8]
	adrp	x8, .LCPI27_9
	mov	z4.d, d4
	mov	z5.d, d2
	mov	z2.d, d6
	mov	z6.d, d7
	mov	z7.d, d8
	mov	z8.d, d10
	ldr	d10, [x8, :lo12:.LCPI27_9]
	adrp	x8, .LCPI27_14
	mov	z11.d, d9
	ldr	d9, [x8, :lo12:.LCPI27_14]
	ptrue	p0.b
	fabs	z14.d, p0/m, z0.d
	mov	z10.d, d10
	mov	z12.d, d9
	mov	z9.d, #0                // =0x0
	mov	z16.d, z14.d
	fadd	z16.d, p0/m, z16.d, z9.d
	adrp	x8, .LCPI27_15
	fmul	z16.d, p0/m, z16.d, z1.d
	ldr	d13, [x8, :lo12:.LCPI27_15]
	fcmgt	p2.d, p0/z, z12.d, z14.d
	frinta	z12.d, p0/m, z16.d
	mov	z16.d, z12.d
	mov	z1.d, z14.d
	fmul	z16.d, p0/m, z16.d, z3.d
	fadd	z1.d, p0/m, z1.d, z16.d
	mov	z13.d, d13
	mov	z3.d, z1.d
	adrp	x8, .LCPI27_10
	fcmgt	p1.d, p0/z, z14.d, z13.d
	frinta	z13.d, p0/m, z12.d
	fmul	z12.d, p0/m, z12.d, z4.d
	mov	z4.d, z1.d
	fsub	z3.d, p0/m, z3.d, z14.d
	ldr	d15, [x8, :lo12:.LCPI27_10]
	fsub	z4.d, p0/m, z4.d, z3.d
	fsub	z16.d, p0/m, z16.d, z3.d
	mov	z3.d, z1.d
	fadd	z3.d, p0/m, z3.d, z12.d
	fmad	z2.d, p0/m, z3.d, z5.d
	adrp	x8, .LCPI27_11
	fmad	z2.d, p0/m, z3.d, z6.d
	mov	z6.d, z3.d
	fsub	z14.d, p0/m, z14.d, z4.d
	mov	z4.d, d15
	ldr	d5, [x8, :lo12:.LCPI27_11]
	mov	z15.d, z3.d
	fsub	z6.d, p0/m, z6.d, z1.d
	adrp	x8, .LCPI27_12
	fmad	z2.d, p0/m, z3.d, z7.d
	fsub	z15.d, p0/m, z15.d, z6.d
	fsub	z12.d, p0/m, z12.d, z6.d
	ldr	d6, [x8, :lo12:.LCPI27_12]
	fmad	z2.d, p0/m, z3.d, z8.d
	fmad	z2.d, p0/m, z3.d, z11.d
	fmad	z2.d, p0/m, z3.d, z10.d
	mov	z5.d, d5
	adrp	x8, .LCPI27_13
	fmad	z2.d, p0/m, z3.d, z4.d
	fadd	z14.d, p0/m, z14.d, z16.d
	fsub	z1.d, p0/m, z1.d, z15.d
	mov	z6.d, d6
	ldr	d7, [x8, :lo12:.LCPI27_13]
	fmad	z2.d, p0/m, z3.d, z5.d
	fadd	z1.d, p0/m, z1.d, z12.d
	fadd	z14.d, p0/m, z14.d, z9.d
	mov	z11.d, z3.d
	fmad	z2.d, p0/m, z3.d, z6.d
	fadd	z1.d, p0/m, z1.d, z14.d
	mov	z10.d, z3.d
	fmul	z11.d, p0/m, z11.d, z2.d
	mov	z6.d, z1.d
	fnmsb	z10.d, p0/m, z2.d, z11.d
	mov	z7.d, d7
	fmad	z6.d, p0/m, z2.d, z10.d
	mov	z10.d, z11.d
	mov	z4.d, z3.d
	fadd	z10.d, p0/m, z10.d, z7.d
	mov	z5.d, z3.d
	fmul	z4.d, p0/m, z4.d, z10.d
	mov	z2.d, z1.d
	fnmsb	z5.d, p0/m, z10.d, z4.d
	fmad	z2.d, p0/m, z10.d, z5.d
	mov	z5.d, z10.d
	fsub	z10.d, p0/m, z10.d, z11.d
	fsub	z5.d, p0/m, z5.d, z10.d
	fsub	z7.d, p0/m, z7.d, z10.d
	fsub	z11.d, p0/m, z11.d, z5.d
	mov	z5.d, z3.d
	fadd	z11.d, p0/m, z11.d, z7.d
	mov	z7.d, z3.d
	fadd	z11.d, p0/m, z11.d, z6.d
	mov	z6.d, z3.d
	fmul	z5.d, p0/m, z5.d, z5.d
	fadd	z7.d, p0/m, z7.d, z7.d
	fnmsb	z6.d, p0/m, z6.d, z5.d
	mov	z10.d, z3.d
	fmad	z7.d, p0/m, z1.d, z6.d
	mov	z6.d, z4.d
	fmad	z10.d, p0/m, z11.d, z2.d
	mov	z2.d, z5.d
	fadd	z6.d, p0/m, z6.d, #0.5
	mov	z11.d, z5.d
	fmul	z2.d, p0/m, z2.d, z6.d
	fnmsb	z11.d, p0/m, z6.d, z2.d
	fmad	z7.d, p0/m, z6.d, z11.d
	mov	z11.d, z6.d
	fsub	z6.d, p0/m, z6.d, z4.d
	fmov	z8.d, #0.50000000
	fsub	z11.d, p0/m, z11.d, z6.d
	fsub	z8.d, p0/m, z8.d, z6.d
	fsub	z4.d, p0/m, z4.d, z11.d
	fadd	z4.d, p0/m, z4.d, z8.d
	orr	w8, wzr, #0x3ff
	fadd	z4.d, p0/m, z4.d, z10.d
	fcvtzs	z12.s, p0/m, z13.d
	mov	z10.s, w8
	fmad	z5.d, p0/m, z4.d, z7.d
	mov	z7.d, z12.d
	mov	z4.d, z10.d
	asr	z7.s, p0/m, z7.s, #1
	fmov	z6.d, #1.00000000
	add	z4.s, p0/m, z4.s, z7.s
	sub	z12.s, p0/m, z12.s, z7.s
	mov	z7.d, z3.d
	mov	z11.d, z6.d
	fadd	z7.d, p0/m, z7.d, z2.d
	mov	z8.d, z6.d
	fadd	z11.d, p0/m, z11.d, z7.d
	add	z10.s, p0/m, z10.s, z12.s
	fsub	z8.d, p0/m, z8.d, z11.d
	lsl	z4.d, p0/m, z4.d, #32
	mov	z12.d, z7.d
	fadd	z8.d, p0/m, z8.d, z7.d
	fsub	z7.d, p0/m, z7.d, z3.d
	lsl	z4.s, p0/m, z4.s, #20
	lsl	z10.d, p0/m, z10.d, #32
	fsub	z12.d, p0/m, z12.d, z7.d
	lsl	z10.s, p0/m, z10.s, #20
	fmul	z11.d, p0/m, z11.d, z4.d
	fsub	z2.d, p0/m, z2.d, z7.d
	fmul	z11.d, p0/m, z11.d, z10.d
	fsub	z3.d, p0/m, z3.d, z12.d
	mov	z11.d, p2/m, z9.d
	fadd	z3.d, p0/m, z3.d, z2.d
	fadd	z1.d, p0/m, z1.d, z5.d
	mov	z12.d, z11.d
	fadd	z3.d, p0/m, z3.d, z1.d
	fdivr	z12.d, p0/m, z12.d, z6.d
	mov	z1.d, z11.d
	fadd	z8.d, p0/m, z8.d, z3.d
	fsub	z1.d, p0/m, z1.d, z12.d
	fmul	z8.d, p0/m, z8.d, z4.d
	mov	z2.d, z11.d
	fsub	z11.d, p0/m, z11.d, z1.d
	fmul	z8.d, p0/m, z8.d, z10.d
	fmsb	z2.d, p0/m, z12.d, z6.d
	fsub	z11.d, p0/m, z11.d, z12.d
	sel	z3.d, p2, z9.d, z8.d
	adrp	x8, .LCPI27_16
	fadd	z11.d, p0/m, z11.d, z3.d
	fmsb	z3.d, p0/m, z12.d, z2.d
	ldr	d7, [x8, :lo12:.LCPI27_16]
	adrp	x8, .LCPI27_17
	fmul	z12.d, p0/m, z12.d, z3.d
	ldr	d5, [x8, :lo12:.LCPI27_17]
	fsub	z11.d, p0/m, z11.d, z12.d
	adrp	x8, .LCPI27_18
	fadd	z1.d, p0/m, z1.d, z11.d
	fmul	z1.d, p0/m, z1.d, #0.5
	ldr	d3, [x8, :lo12:.LCPI27_18]
	fcmne	p2.d, p0/z, z1.d, z1.d
	mov	z6.d, d7
	orr	p1.b, p0/z, p1.b, p2.b
	mov	z2.d, d5
	fcmne	p2.d, p0/z, z0.d, z0.d
	and	z0.s, p0/m, z0.s, z2.s
	mov	z1.d, p1/m, z6.d
	eor	z1.s, p0/m, z1.s, z0.s
	mov	z0.d, d3
	ldr	z8, [sp, #8, mul vl]
	ldr	z9, [sp, #7, mul vl]
	ldr	z10, [sp, #6, mul vl]
	ldr	z11, [sp, #5, mul vl]
	ldr	z12, [sp, #4, mul vl]
	ldr	z13, [sp, #3, mul vl]
	ldr	z14, [sp, #2, mul vl]
	ldr	z15, [sp, #1, mul vl]
	ldr	z16, [sp]
	sel	z0.d, p2, z0.d, z1.d
	addvl	sp, sp, #9
	ret
.Lfunc_end27:
	.size	xsinh, .Lfunc_end27-xsinh
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3               // -- Begin function xcosh
.LCPI28_0:
	.xword	4609176140021203710     // double 1.4426950408889634
.LCPI28_1:
	.xword	-4618953502541336576    // double -0.69314718055966296
.LCPI28_2:
	.xword	-4804251826558276378    // double -2.8235290563031577E-13
.LCPI28_3:
	.xword	4477133192604166620     // double 2.092255183563157E-9
.LCPI28_4:
	.xword	4460259295602612556     // double 1.6024722197099321E-10
.LCPI28_5:
	.xword	4493156822010575542     // double 2.5052300237826445E-8
.LCPI28_6:
	.xword	4508805044344813148     // double 2.7557248009021353E-7
.LCPI28_7:
	.xword	4523617214214796886     // double 2.7557318923860444E-6
.LCPI28_8:
	.xword	4537941361687982263     // double 2.4801587356058151E-5
.LCPI28_9:
	.xword	4551452160554094594     // double 1.9841269841480719E-4
.LCPI28_10:
	.xword	4564047942368970188     // double 0.0013888888888867633
.LCPI28_11:
	.xword	4575957461383581977     // double 0.008333333333333347
.LCPI28_12:
	.xword	4586165620538955098     // double 0.041666666666666699
.LCPI28_13:
	.xword	4595172819793696085     // double 0.16666666666666666
.LCPI28_14:
	.xword	-4571364728013586432    // double -1000
.LCPI28_15:
	.xword	4649456441864749056     // double 710
.LCPI28_16:
	.xword	9218868437227405312     // double +Inf
.LCPI28_17:
	.xword	-1                      // double NaN
	.text
	.globl	xcosh
	.p2align	2
	.type	xcosh,@function
xcosh:                                  // @xcosh
	.cfi_startproc
// BB#0:
	addvl	sp, sp, #-9
	str	z8, [sp, #8, mul vl]
	str	z9, [sp, #7, mul vl]
	str	z10, [sp, #6, mul vl]
	str	z11, [sp, #5, mul vl]
	str	z12, [sp, #4, mul vl]
	str	z13, [sp, #3, mul vl]
	str	z14, [sp, #2, mul vl]
	str	z15, [sp, #1, mul vl]
	str	z16, [sp]
.Lcfi234:                               // cfa = SP + 0 + VG * 72
	.cfi_escape 0x0f, 0x0e, 0x11, 0xc8, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi235:                               // cfi(Z8) = SP + 0 + VG * 64
	.cfi_escape 0x10, 0x68, 0x0e, 0x11, 0xc0, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi236:                               // cfi(Z9) = SP + 0 + VG * 56
	.cfi_escape 0x10, 0x69, 0x0d, 0x11, 0x38, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi237:                               // cfi(Z10) = SP + 0 + VG * 48
	.cfi_escape 0x10, 0x6a, 0x0d, 0x11, 0x30, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi238:                               // cfi(Z11) = SP + 0 + VG * 40
	.cfi_escape 0x10, 0x6b, 0x0d, 0x11, 0x28, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi239:                               // cfi(Z12) = SP + 0 + VG * 32
	.cfi_escape 0x10, 0x6c, 0x0d, 0x11, 0x20, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi240:                               // cfi(Z13) = SP + 0 + VG * 24
	.cfi_escape 0x10, 0x6d, 0x0d, 0x11, 0x18, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi241:                               // cfi(Z14) = SP + 0 + VG * 16
	.cfi_escape 0x10, 0x6e, 0x0d, 0x11, 0x10, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi242:                               // cfi(Z15) = SP + 0 + VG * 8
	.cfi_escape 0x10, 0x6f, 0x0d, 0x11, 0x08, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi243:                               // cfi(Z16) = SP + 0 + VG * 0
	.cfi_escape 0x10, 0x70, 0x06, 0x11, 0x00, 0x92, 0x1f, 0x00, 0x22
	adrp	x8, .LCPI28_0
	ldr	d1, [x8, :lo12:.LCPI28_0]
	adrp	x8, .LCPI28_1
	ldr	d2, [x8, :lo12:.LCPI28_1]
	adrp	x8, .LCPI28_2
	ldr	d4, [x8, :lo12:.LCPI28_2]
	adrp	x8, .LCPI28_3
	mov	z1.d, d1
	mov	z3.d, d2
	ldr	d2, [x8, :lo12:.LCPI28_3]
	adrp	x8, .LCPI28_4
	ldr	d6, [x8, :lo12:.LCPI28_4]
	adrp	x8, .LCPI28_5
	ldr	d7, [x8, :lo12:.LCPI28_5]
	adrp	x8, .LCPI28_6
	ldr	d8, [x8, :lo12:.LCPI28_6]
	adrp	x8, .LCPI28_7
	ldr	d10, [x8, :lo12:.LCPI28_7]
	adrp	x8, .LCPI28_8
	ldr	d9, [x8, :lo12:.LCPI28_8]
	adrp	x8, .LCPI28_9
	mov	z4.d, d4
	mov	z5.d, d2
	mov	z2.d, d6
	mov	z6.d, d7
	mov	z7.d, d8
	mov	z8.d, d10
	ldr	d10, [x8, :lo12:.LCPI28_9]
	adrp	x8, .LCPI28_14
	mov	z11.d, d9
	ldr	d9, [x8, :lo12:.LCPI28_14]
	ptrue	p0.b
	fabs	z14.d, p0/m, z0.d
	mov	z10.d, d10
	mov	z12.d, d9
	mov	z9.d, #0                // =0x0
	mov	z16.d, z14.d
	fadd	z16.d, p0/m, z16.d, z9.d
	adrp	x8, .LCPI28_15
	fmul	z16.d, p0/m, z16.d, z1.d
	ldr	d13, [x8, :lo12:.LCPI28_15]
	fcmgt	p2.d, p0/z, z12.d, z14.d
	frinta	z12.d, p0/m, z16.d
	mov	z16.d, z12.d
	mov	z1.d, z14.d
	fmul	z16.d, p0/m, z16.d, z3.d
	fadd	z1.d, p0/m, z1.d, z16.d
	mov	z13.d, d13
	mov	z3.d, z1.d
	adrp	x8, .LCPI28_10
	fcmgt	p1.d, p0/z, z14.d, z13.d
	frinta	z13.d, p0/m, z12.d
	fmul	z12.d, p0/m, z12.d, z4.d
	mov	z4.d, z1.d
	fsub	z3.d, p0/m, z3.d, z14.d
	ldr	d15, [x8, :lo12:.LCPI28_10]
	fsub	z4.d, p0/m, z4.d, z3.d
	fsub	z16.d, p0/m, z16.d, z3.d
	mov	z3.d, z1.d
	fadd	z3.d, p0/m, z3.d, z12.d
	fmad	z2.d, p0/m, z3.d, z5.d
	adrp	x8, .LCPI28_11
	fmad	z2.d, p0/m, z3.d, z6.d
	mov	z6.d, z3.d
	fsub	z14.d, p0/m, z14.d, z4.d
	mov	z4.d, d15
	ldr	d5, [x8, :lo12:.LCPI28_11]
	mov	z15.d, z3.d
	fsub	z6.d, p0/m, z6.d, z1.d
	adrp	x8, .LCPI28_12
	fmad	z2.d, p0/m, z3.d, z7.d
	fsub	z15.d, p0/m, z15.d, z6.d
	fsub	z12.d, p0/m, z12.d, z6.d
	ldr	d6, [x8, :lo12:.LCPI28_12]
	fmad	z2.d, p0/m, z3.d, z8.d
	fmad	z2.d, p0/m, z3.d, z11.d
	fmad	z2.d, p0/m, z3.d, z10.d
	mov	z5.d, d5
	adrp	x8, .LCPI28_13
	fmad	z2.d, p0/m, z3.d, z4.d
	fadd	z14.d, p0/m, z14.d, z16.d
	fsub	z1.d, p0/m, z1.d, z15.d
	mov	z6.d, d6
	ldr	d7, [x8, :lo12:.LCPI28_13]
	fmad	z2.d, p0/m, z3.d, z5.d
	fadd	z1.d, p0/m, z1.d, z12.d
	fadd	z14.d, p0/m, z14.d, z9.d
	mov	z11.d, z3.d
	fmad	z2.d, p0/m, z3.d, z6.d
	fadd	z1.d, p0/m, z1.d, z14.d
	mov	z10.d, z3.d
	fmul	z11.d, p0/m, z11.d, z2.d
	mov	z6.d, z1.d
	fnmsb	z10.d, p0/m, z2.d, z11.d
	mov	z7.d, d7
	fmad	z6.d, p0/m, z2.d, z10.d
	mov	z10.d, z11.d
	mov	z4.d, z3.d
	fadd	z10.d, p0/m, z10.d, z7.d
	mov	z5.d, z3.d
	fmul	z4.d, p0/m, z4.d, z10.d
	mov	z2.d, z1.d
	fnmsb	z5.d, p0/m, z10.d, z4.d
	fmad	z2.d, p0/m, z10.d, z5.d
	mov	z5.d, z10.d
	fsub	z10.d, p0/m, z10.d, z11.d
	fsub	z5.d, p0/m, z5.d, z10.d
	fsub	z7.d, p0/m, z7.d, z10.d
	fsub	z11.d, p0/m, z11.d, z5.d
	mov	z5.d, z3.d
	fadd	z11.d, p0/m, z11.d, z7.d
	mov	z7.d, z3.d
	fadd	z11.d, p0/m, z11.d, z6.d
	mov	z6.d, z3.d
	fmul	z5.d, p0/m, z5.d, z5.d
	fadd	z7.d, p0/m, z7.d, z7.d
	fnmsb	z6.d, p0/m, z6.d, z5.d
	mov	z10.d, z3.d
	fmad	z7.d, p0/m, z1.d, z6.d
	mov	z6.d, z4.d
	fmad	z10.d, p0/m, z11.d, z2.d
	mov	z2.d, z5.d
	fadd	z6.d, p0/m, z6.d, #0.5
	mov	z11.d, z5.d
	fmul	z2.d, p0/m, z2.d, z6.d
	fnmsb	z11.d, p0/m, z6.d, z2.d
	fmad	z7.d, p0/m, z6.d, z11.d
	mov	z11.d, z6.d
	fsub	z6.d, p0/m, z6.d, z4.d
	fmov	z8.d, #0.50000000
	fsub	z11.d, p0/m, z11.d, z6.d
	fsub	z8.d, p0/m, z8.d, z6.d
	fsub	z4.d, p0/m, z4.d, z11.d
	fadd	z4.d, p0/m, z4.d, z8.d
	orr	w8, wzr, #0x3ff
	fadd	z4.d, p0/m, z4.d, z10.d
	fcvtzs	z12.s, p0/m, z13.d
	mov	z10.s, w8
	fmad	z5.d, p0/m, z4.d, z7.d
	mov	z7.d, z12.d
	mov	z4.d, z10.d
	asr	z7.s, p0/m, z7.s, #1
	fmov	z6.d, #1.00000000
	add	z4.s, p0/m, z4.s, z7.s
	sub	z12.s, p0/m, z12.s, z7.s
	mov	z7.d, z3.d
	mov	z11.d, z6.d
	fadd	z7.d, p0/m, z7.d, z2.d
	mov	z8.d, z6.d
	fadd	z11.d, p0/m, z11.d, z7.d
	add	z10.s, p0/m, z10.s, z12.s
	fsub	z8.d, p0/m, z8.d, z11.d
	lsl	z4.d, p0/m, z4.d, #32
	mov	z12.d, z7.d
	fadd	z8.d, p0/m, z8.d, z7.d
	fsub	z7.d, p0/m, z7.d, z3.d
	lsl	z4.s, p0/m, z4.s, #20
	lsl	z10.d, p0/m, z10.d, #32
	fsub	z12.d, p0/m, z12.d, z7.d
	lsl	z10.s, p0/m, z10.s, #20
	fmul	z11.d, p0/m, z11.d, z4.d
	fsub	z2.d, p0/m, z2.d, z7.d
	fmul	z11.d, p0/m, z11.d, z10.d
	fsub	z3.d, p0/m, z3.d, z12.d
	mov	z11.d, p2/m, z9.d
	fadd	z3.d, p0/m, z3.d, z2.d
	fadd	z1.d, p0/m, z1.d, z5.d
	mov	z12.d, z11.d
	fadd	z3.d, p0/m, z3.d, z1.d
	fdivr	z12.d, p0/m, z12.d, z6.d
	mov	z1.d, z11.d
	fadd	z8.d, p0/m, z8.d, z3.d
	fadd	z1.d, p0/m, z1.d, z12.d
	fmul	z8.d, p0/m, z8.d, z4.d
	mov	z2.d, z11.d
	fsub	z11.d, p0/m, z11.d, z1.d
	fmul	z8.d, p0/m, z8.d, z10.d
	fmsb	z2.d, p0/m, z12.d, z6.d
	fadd	z11.d, p0/m, z11.d, z12.d
	sel	z3.d, p2, z9.d, z8.d
	fadd	z11.d, p0/m, z11.d, z3.d
	fmsb	z3.d, p0/m, z12.d, z2.d
	adrp	x8, .LCPI28_16
	fmul	z12.d, p0/m, z12.d, z3.d
	ldr	d7, [x8, :lo12:.LCPI28_16]
	adrp	x8, .LCPI28_17
	fadd	z11.d, p0/m, z11.d, z12.d
	ldr	d5, [x8, :lo12:.LCPI28_17]
	fadd	z1.d, p0/m, z1.d, z11.d
	fmul	z1.d, p0/m, z1.d, #0.5
	fcmne	p2.d, p0/z, z1.d, z1.d
	mov	z6.d, d7
	orr	p1.b, p0/z, p1.b, p2.b
	fcmne	p0.d, p0/z, z0.d, z0.d
	sel	z0.d, p1, z6.d, z1.d
	mov	z1.d, d5
	ldr	z8, [sp, #8, mul vl]
	ldr	z9, [sp, #7, mul vl]
	ldr	z10, [sp, #6, mul vl]
	ldr	z11, [sp, #5, mul vl]
	ldr	z12, [sp, #4, mul vl]
	ldr	z13, [sp, #3, mul vl]
	ldr	z14, [sp, #2, mul vl]
	ldr	z15, [sp, #1, mul vl]
	ldr	z16, [sp]
	mov	z0.d, p0/m, z1.d
	addvl	sp, sp, #9
	ret
.Lfunc_end28:
	.size	xcosh, .Lfunc_end28-xcosh
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3               // -- Begin function xtanh
.LCPI29_0:
	.xword	4609176140021203710     // double 1.4426950408889634
.LCPI29_1:
	.xword	-4618953502541336576    // double -0.69314718055966296
.LCPI29_2:
	.xword	-4804251826558276378    // double -2.8235290563031577E-13
.LCPI29_3:
	.xword	4477133192604166620     // double 2.092255183563157E-9
.LCPI29_4:
	.xword	4460259295602612556     // double 1.6024722197099321E-10
.LCPI29_5:
	.xword	4493156822010575542     // double 2.5052300237826445E-8
.LCPI29_6:
	.xword	4508805044344813148     // double 2.7557248009021353E-7
.LCPI29_7:
	.xword	4523617214214796886     // double 2.7557318923860444E-6
.LCPI29_8:
	.xword	4537941361687982263     // double 2.4801587356058151E-5
.LCPI29_9:
	.xword	4551452160554094594     // double 1.9841269841480719E-4
.LCPI29_10:
	.xword	4564047942368970188     // double 0.0013888888888867633
.LCPI29_11:
	.xword	4575957461383581977     // double 0.008333333333333347
.LCPI29_12:
	.xword	4586165620538955098     // double 0.041666666666666699
.LCPI29_13:
	.xword	4595172819793696085     // double 0.16666666666666666
.LCPI29_14:
	.xword	-4571364728013586432    // double -1000
.LCPI29_15:
	.xword	4625961014517735056     // double 18.714973874999998
.LCPI29_16:
	.xword	-9223372036854775808    // double -0
.LCPI29_17:
	.xword	-1                      // double NaN
	.text
	.globl	xtanh
	.p2align	2
	.type	xtanh,@function
xtanh:                                  // @xtanh
	.cfi_startproc
// BB#0:
	addvl	sp, sp, #-11
	str	z8, [sp, #10, mul vl]
	str	z9, [sp, #9, mul vl]
	str	z10, [sp, #8, mul vl]
	str	z11, [sp, #7, mul vl]
	str	z12, [sp, #6, mul vl]
	str	z13, [sp, #5, mul vl]
	str	z14, [sp, #4, mul vl]
	str	z15, [sp, #3, mul vl]
	str	z16, [sp, #2, mul vl]
	str	z17, [sp, #1, mul vl]
	str	z18, [sp]
.Lcfi244:                               // cfa = SP + 0 + VG * 88
	.cfi_escape 0x0f, 0x0e, 0x11, 0xd8, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi245:                               // cfi(Z8) = SP + 0 + VG * 80
	.cfi_escape 0x10, 0x68, 0x0e, 0x11, 0xd0, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi246:                               // cfi(Z9) = SP + 0 + VG * 72
	.cfi_escape 0x10, 0x69, 0x0e, 0x11, 0xc8, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi247:                               // cfi(Z10) = SP + 0 + VG * 64
	.cfi_escape 0x10, 0x6a, 0x0e, 0x11, 0xc0, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi248:                               // cfi(Z11) = SP + 0 + VG * 56
	.cfi_escape 0x10, 0x6b, 0x0d, 0x11, 0x38, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi249:                               // cfi(Z12) = SP + 0 + VG * 48
	.cfi_escape 0x10, 0x6c, 0x0d, 0x11, 0x30, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi250:                               // cfi(Z13) = SP + 0 + VG * 40
	.cfi_escape 0x10, 0x6d, 0x0d, 0x11, 0x28, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi251:                               // cfi(Z14) = SP + 0 + VG * 32
	.cfi_escape 0x10, 0x6e, 0x0d, 0x11, 0x20, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi252:                               // cfi(Z15) = SP + 0 + VG * 24
	.cfi_escape 0x10, 0x6f, 0x0d, 0x11, 0x18, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi253:                               // cfi(Z16) = SP + 0 + VG * 16
	.cfi_escape 0x10, 0x70, 0x0d, 0x11, 0x10, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi254:                               // cfi(Z17) = SP + 0 + VG * 8
	.cfi_escape 0x10, 0x71, 0x0d, 0x11, 0x08, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi255:                               // cfi(Z18) = SP + 0 + VG * 0
	.cfi_escape 0x10, 0x72, 0x06, 0x11, 0x00, 0x92, 0x1f, 0x00, 0x22
	adrp	x8, .LCPI29_0
	ldr	d1, [x8, :lo12:.LCPI29_0]
	adrp	x8, .LCPI29_1
	ldr	d2, [x8, :lo12:.LCPI29_1]
	adrp	x8, .LCPI29_2
	ldr	d4, [x8, :lo12:.LCPI29_2]
	adrp	x8, .LCPI29_3
	mov	z3.d, d1
	ldr	d1, [x8, :lo12:.LCPI29_3]
	adrp	x8, .LCPI29_4
	ldr	d6, [x8, :lo12:.LCPI29_4]
	adrp	x8, .LCPI29_5
	ldr	d7, [x8, :lo12:.LCPI29_5]
	adrp	x8, .LCPI29_6
	ldr	d10, [x8, :lo12:.LCPI29_6]
	adrp	x8, .LCPI29_7
	ldr	d8, [x8, :lo12:.LCPI29_7]
	adrp	x8, .LCPI29_8
	ldr	d9, [x8, :lo12:.LCPI29_8]
	adrp	x8, .LCPI29_9
	mov	z2.d, d2
	mov	z5.d, d4
	mov	z4.d, d1
	mov	z1.d, d6
	mov	z6.d, d7
	mov	z7.d, d10
	ldr	d10, [x8, :lo12:.LCPI29_9]
	adrp	x8, .LCPI29_14
	ldr	d12, [x8, :lo12:.LCPI29_14]
	adrp	x8, .LCPI29_15
	ptrue	p0.b
	mov	z11.d, d8
	mov	z9.d, d9
	mov	z8.d, d10
	mov	z14.d, d12
	ldr	d12, [x8, :lo12:.LCPI29_15]
	fabs	z17.d, p0/m, z0.d
	mov	z10.d, #0               // =0x0
	mov	z18.d, z17.d
	fadd	z18.d, p0/m, z18.d, z10.d
	fmul	z18.d, p0/m, z18.d, z3.d
	mov	z15.d, d12
	fcmgt	p2.d, p0/z, z14.d, z17.d
	frinta	z14.d, p0/m, z18.d
	adrp	x8, .LCPI29_10
	fcmgt	p1.d, p0/z, z17.d, z15.d
	frinta	z15.d, p0/m, z14.d
	mov	z18.d, z14.d
	ldr	d16, [x8, :lo12:.LCPI29_10]
	orr	w8, wzr, #0x3ff
	mov	z13.d, z17.d
	fcvtzs	z15.s, p0/m, z15.d
	fmul	z18.d, p0/m, z18.d, z2.d
	mov	z12.s, w8
	fadd	z13.d, p0/m, z13.d, z18.d
	mov	z2.d, z15.d
	mov	z3.d, z12.d
	fmul	z14.d, p0/m, z14.d, z5.d
	mov	z5.d, z13.d
	asr	z2.s, p0/m, z2.s, #1
	add	z3.s, p0/m, z3.s, z2.s
	sub	z15.s, p0/m, z15.s, z2.s
	mov	z2.d, z13.d
	fsub	z5.d, p0/m, z5.d, z17.d
	fsub	z2.d, p0/m, z2.d, z5.d
	fsub	z18.d, p0/m, z18.d, z5.d
	mov	z5.d, z13.d
	fadd	z5.d, p0/m, z5.d, z14.d
	fmad	z1.d, p0/m, z5.d, z4.d
	adrp	x8, .LCPI29_11
	fsub	z17.d, p0/m, z17.d, z2.d
	fmad	z1.d, p0/m, z5.d, z6.d
	mov	z2.d, z5.d
	mov	z4.d, d16
	ldr	d16, [x8, :lo12:.LCPI29_11]
	adrp	x8, .LCPI29_12
	mov	z6.d, z5.d
	fsub	z2.d, p0/m, z2.d, z13.d
	fmad	z1.d, p0/m, z5.d, z7.d
	fsub	z6.d, p0/m, z6.d, z2.d
	fsub	z14.d, p0/m, z14.d, z2.d
	ldr	d2, [x8, :lo12:.LCPI29_12]
	fmad	z1.d, p0/m, z5.d, z11.d
	fmad	z1.d, p0/m, z5.d, z9.d
	fmad	z1.d, p0/m, z5.d, z8.d
	add	z12.s, p0/m, z12.s, z15.s
	mov	z15.d, d16
	adrp	x8, .LCPI29_13
	fmad	z1.d, p0/m, z5.d, z4.d
	fadd	z17.d, p0/m, z17.d, z18.d
	mov	z16.d, d2
	fsub	z13.d, p0/m, z13.d, z6.d
	ldr	d6, [x8, :lo12:.LCPI29_13]
	fmad	z1.d, p0/m, z5.d, z15.d
	fadd	z13.d, p0/m, z13.d, z14.d
	fadd	z17.d, p0/m, z17.d, z10.d
	mov	z14.d, z5.d
	fmad	z1.d, p0/m, z5.d, z16.d
	fadd	z13.d, p0/m, z13.d, z17.d
	mov	z8.d, z5.d
	fmul	z14.d, p0/m, z14.d, z1.d
	mov	z16.d, z13.d
	fnmsb	z8.d, p0/m, z1.d, z14.d
	mov	z6.d, d6
	fmad	z16.d, p0/m, z1.d, z8.d
	mov	z8.d, z14.d
	mov	z4.d, z5.d
	fadd	z8.d, p0/m, z8.d, z6.d
	mov	z15.d, z5.d
	fmul	z4.d, p0/m, z4.d, z8.d
	mov	z1.d, z13.d
	fnmsb	z15.d, p0/m, z8.d, z4.d
	fmad	z1.d, p0/m, z8.d, z15.d
	mov	z15.d, z8.d
	fsub	z8.d, p0/m, z8.d, z14.d
	fsub	z15.d, p0/m, z15.d, z8.d
	fsub	z6.d, p0/m, z6.d, z8.d
	fsub	z14.d, p0/m, z14.d, z15.d
	mov	z15.d, z5.d
	fadd	z14.d, p0/m, z14.d, z6.d
	mov	z6.d, z5.d
	fadd	z14.d, p0/m, z14.d, z16.d
	mov	z16.d, z5.d
	fmul	z15.d, p0/m, z15.d, z15.d
	fadd	z6.d, p0/m, z6.d, z6.d
	fnmsb	z16.d, p0/m, z16.d, z15.d
	mov	z8.d, z5.d
	fmad	z6.d, p0/m, z13.d, z16.d
	mov	z16.d, z4.d
	fmad	z8.d, p0/m, z14.d, z1.d
	mov	z1.d, z15.d
	fadd	z16.d, p0/m, z16.d, #0.5
	mov	z14.d, z15.d
	fmul	z1.d, p0/m, z1.d, z16.d
	fnmsb	z14.d, p0/m, z16.d, z1.d
	fmov	z7.d, #0.50000000
	fmad	z6.d, p0/m, z16.d, z14.d
	mov	z14.d, z16.d
	fsub	z16.d, p0/m, z16.d, z4.d
	fmov	z2.d, #1.00000000
	fsub	z14.d, p0/m, z14.d, z16.d
	fsub	z7.d, p0/m, z7.d, z16.d
	mov	z16.d, z5.d
	mov	z11.d, z2.d
	lsl	z3.d, p0/m, z3.d, #32
	fadd	z16.d, p0/m, z16.d, z1.d
	mov	z9.d, z2.d
	lsl	z3.s, p0/m, z3.s, #20
	lsl	z12.d, p0/m, z12.d, #32
	fadd	z11.d, p0/m, z11.d, z16.d
	lsl	z12.s, p0/m, z12.s, #20
	fsub	z4.d, p0/m, z4.d, z14.d
	fsub	z9.d, p0/m, z9.d, z11.d
	fmul	z11.d, p0/m, z11.d, z3.d
	mov	z14.d, z16.d
	fadd	z9.d, p0/m, z9.d, z16.d
	fmul	z11.d, p0/m, z11.d, z12.d
	fsub	z16.d, p0/m, z16.d, z5.d
	fadd	z4.d, p0/m, z4.d, z7.d
	mov	z11.d, p2/m, z10.d
	fsub	z14.d, p0/m, z14.d, z16.d
	fadd	z4.d, p0/m, z4.d, z8.d
	fsub	z1.d, p0/m, z1.d, z16.d
	mov	z7.d, z11.d
	fmad	z15.d, p0/m, z4.d, z6.d
	fsub	z5.d, p0/m, z5.d, z14.d
	mov	z6.d, z11.d
	fdivr	z7.d, p0/m, z7.d, z2.d
	fadd	z5.d, p0/m, z5.d, z1.d
	fadd	z13.d, p0/m, z13.d, z15.d
	mov	z8.d, z11.d
	fneg	z1.d, p0/m, z7.d
	fadd	z6.d, p0/m, z6.d, z7.d
	fadd	z5.d, p0/m, z5.d, z13.d
	fadd	z8.d, p0/m, z8.d, z1.d
	mov	z13.d, z6.d
	fadd	z9.d, p0/m, z9.d, z5.d
	fdivr	z13.d, p0/m, z13.d, z2.d
	fmul	z9.d, p0/m, z9.d, z3.d
	mov	z3.d, z8.d
	fmul	z3.d, p0/m, z3.d, z13.d
	fmul	z9.d, p0/m, z9.d, z12.d
	mov	z12.d, z13.d
	mov	z5.d, z8.d
	fnmsb	z12.d, p0/m, z8.d, z3.d
	fsub	z8.d, p0/m, z8.d, z11.d
	mov	z16.d, z11.d
	mov	z4.d, z11.d
	mov	z14.d, z6.d
	mov	z9.d, p2/m, z10.d
	fsub	z5.d, p0/m, z5.d, z8.d
	mov	z15.d, z6.d
	fsub	z14.d, p0/m, z14.d, z11.d
	fsub	z1.d, p0/m, z1.d, z8.d
	fmsb	z16.d, p0/m, z7.d, z2.d
	fsub	z4.d, p0/m, z4.d, z5.d
	mov	z5.d, z9.d
	fsub	z15.d, p0/m, z15.d, z14.d
	fmsb	z5.d, p0/m, z7.d, z16.d
	fadd	z4.d, p0/m, z4.d, z1.d
	mov	z1.d, z7.d
	fsub	z11.d, p0/m, z11.d, z15.d
	fsub	z7.d, p0/m, z7.d, z14.d
	fmul	z1.d, p0/m, z1.d, z5.d
	fadd	z11.d, p0/m, z11.d, z7.d
	mov	z7.d, z9.d
	fadd	z9.d, p0/m, z9.d, z1.d
	fneg	z1.d, p0/m, z1.d
	fadd	z7.d, p0/m, z7.d, z1.d
	adrp	x8, .LCPI29_16
	fmsb	z6.d, p0/m, z13.d, z2.d
	fadd	z11.d, p0/m, z11.d, z9.d
	fadd	z4.d, p0/m, z4.d, z7.d
	ldr	d8, [x8, :lo12:.LCPI29_16]
	mov	z5.d, z3.d
	fmsb	z11.d, p0/m, z13.d, z6.d
	fmad	z4.d, p0/m, z13.d, z12.d
	adrp	x8, .LCPI29_17
	fmad	z5.d, p0/m, z11.d, z4.d
	fadd	z3.d, p0/m, z3.d, z5.d
	ldr	d4, [x8, :lo12:.LCPI29_17]
	fcmne	p2.d, p0/z, z3.d, z3.d
	orr	p1.b, p0/z, p1.b, p2.b
	mov	z1.d, d8
	fcmne	p2.d, p0/z, z0.d, z0.d
	and	z0.s, p0/m, z0.s, z1.s
	sel	z1.d, p1, z2.d, z3.d
	eor	z1.s, p0/m, z1.s, z0.s
	mov	z0.d, d4
	ldr	z8, [sp, #10, mul vl]
	ldr	z9, [sp, #9, mul vl]
	ldr	z10, [sp, #8, mul vl]
	ldr	z11, [sp, #7, mul vl]
	ldr	z12, [sp, #6, mul vl]
	ldr	z13, [sp, #5, mul vl]
	ldr	z14, [sp, #4, mul vl]
	ldr	z15, [sp, #3, mul vl]
	ldr	z16, [sp, #2, mul vl]
	ldr	z17, [sp, #1, mul vl]
	ldr	z18, [sp]
	sel	z0.d, p2, z0.d, z1.d
	addvl	sp, sp, #11
	ret
.Lfunc_end29:
	.size	xtanh, .Lfunc_end29-xtanh
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3               // -- Begin function xsinh_u35
.LCPI30_0:
	.xword	4609176140021203710     // double 1.4426950408889634
.LCPI30_1:
	.xword	-4618953502541336576    // double -0.69314718055966296
.LCPI30_2:
	.xword	-4804251826558276378    // double -2.8235290563031577E-13
.LCPI30_3:
	.xword	4493174651505901578     // double 2.5111293089287652E-8
.LCPI30_4:
	.xword	4477124369930049397     // double 2.0886062110728369E-9
.LCPI30_5:
	.xword	4508805071378371955     // double 2.7557391123490047E-7
.LCPI30_6:
	.xword	4523617194703709902     // double 2.7557236291192883E-6
.LCPI30_7:
	.xword	4537941361629890462     // double 2.4801587159235473E-5
.LCPI30_8:
	.xword	4551452160574227445     // double 1.9841269896050921E-4
.LCPI30_9:
	.xword	4564047942369020832     // double 0.0013888888888977449
.LCPI30_10:
	.xword	4575957461383572281     // double 0.0083333333333165272
.LCPI30_11:
	.xword	4586165620538955070     // double 0.041666666666666505
.LCPI30_12:
	.xword	4595172819793696092     // double 0.16666666666666685
.LCPI30_13:
	.xword	4649447645771726848     // double 709
.LCPI30_14:
	.xword	9218868437227405312     // double +Inf
.LCPI30_15:
	.xword	-9223372036854775808    // double -0
.LCPI30_16:
	.xword	-1                      // double NaN
	.text
	.globl	xsinh_u35
	.p2align	2
	.type	xsinh_u35,@function
xsinh_u35:                              // @xsinh_u35
	.cfi_startproc
// BB#0:
	addvl	sp, sp, #-5
	str	z8, [sp, #4, mul vl]
	str	z9, [sp, #3, mul vl]
	str	z10, [sp, #2, mul vl]
	str	z11, [sp, #1, mul vl]
	str	z12, [sp]
.Lcfi256:                               // cfa = SP + 0 + VG * 40
	.cfi_escape 0x0f, 0x0d, 0x11, 0x28, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi257:                               // cfi(Z8) = SP + 0 + VG * 32
	.cfi_escape 0x10, 0x68, 0x0d, 0x11, 0x20, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi258:                               // cfi(Z9) = SP + 0 + VG * 24
	.cfi_escape 0x10, 0x69, 0x0d, 0x11, 0x18, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi259:                               // cfi(Z10) = SP + 0 + VG * 16
	.cfi_escape 0x10, 0x6a, 0x0d, 0x11, 0x10, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi260:                               // cfi(Z11) = SP + 0 + VG * 8
	.cfi_escape 0x10, 0x6b, 0x0d, 0x11, 0x08, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi261:                               // cfi(Z12) = SP + 0 + VG * 0
	.cfi_escape 0x10, 0x6c, 0x06, 0x11, 0x00, 0x92, 0x1f, 0x00, 0x22
	adrp	x8, .LCPI30_0
	ldr	d1, [x8, :lo12:.LCPI30_0]
	adrp	x8, .LCPI30_1
	ldr	d2, [x8, :lo12:.LCPI30_1]
	adrp	x8, .LCPI30_2
	ldr	d3, [x8, :lo12:.LCPI30_2]
	adrp	x8, .LCPI30_3
	mov	z4.d, d1
	ldr	d1, [x8, :lo12:.LCPI30_3]
	adrp	x8, .LCPI30_4
	mov	z5.d, d2
	ldr	d2, [x8, :lo12:.LCPI30_4]
	adrp	x8, .LCPI30_5
	ldr	d6, [x8, :lo12:.LCPI30_5]
	adrp	x8, .LCPI30_6
	mov	z3.d, d3
	mov	z7.d, d1
	ldr	d1, [x8, :lo12:.LCPI30_6]
	ptrue	p0.b
	mov	z2.d, d2
	mov	z6.d, d6
	mov	z9.d, d1
	fabs	z1.d, p0/m, z0.d
	mov	z11.d, z1.d
	fmul	z11.d, p0/m, z11.d, z4.d
	frinta	z4.d, p0/m, z11.d
	adrp	x8, .LCPI30_7
	mov	z12.d, z4.d
	ldr	d8, [x8, :lo12:.LCPI30_7]
	adrp	x8, .LCPI30_8
	fmad	z12.d, p0/m, z5.d, z1.d
	ldr	d10, [x8, :lo12:.LCPI30_8]
	adrp	x8, .LCPI30_9
	frinta	z5.d, p0/m, z4.d
	fmad	z4.d, p0/m, z3.d, z12.d
	ldr	d11, [x8, :lo12:.LCPI30_9]
	fmad	z2.d, p0/m, z4.d, z7.d
	adrp	x8, .LCPI30_10
	fmad	z2.d, p0/m, z4.d, z6.d
	mov	z8.d, d8
	ldr	d3, [x8, :lo12:.LCPI30_10]
	fmad	z2.d, p0/m, z4.d, z9.d
	adrp	x8, .LCPI30_11
	mov	z10.d, d10
	fmad	z2.d, p0/m, z4.d, z8.d
	ldr	d8, [x8, :lo12:.LCPI30_11]
	mov	z7.d, d11
	adrp	x8, .LCPI30_12
	fmad	z2.d, p0/m, z4.d, z10.d
	fmad	z2.d, p0/m, z4.d, z7.d
	ldr	d7, [x8, :lo12:.LCPI30_12]
	mov	z6.d, d3
	orr	w8, wzr, #0x3ff
	mov	z8.d, d8
	fmad	z2.d, p0/m, z4.d, z6.d
	mov	z6.s, w8
	adrp	x8, .LCPI30_13
	fmad	z2.d, p0/m, z4.d, z8.d
	ldr	d8, [x8, :lo12:.LCPI30_13]
	mov	z7.d, d7
	fmov	z3.d, #0.50000000
	fmad	z2.d, p0/m, z4.d, z7.d
	mov	z7.d, z4.d
	fmul	z7.d, p0/m, z7.d, z7.d
	fmad	z2.d, p0/m, z4.d, z3.d
	fcvtzs	z5.s, p0/m, z5.d
	fmad	z7.d, p0/m, z2.d, z4.d
	mov	z4.d, d8
	mov	z8.d, z5.d
	mov	z2.d, z6.d
	asr	z8.s, p0/m, z8.s, #1
	cmpeq	p1.s, p0/z, z5.s, #0
	add	z2.s, p0/m, z2.s, z8.s
	sub	z5.s, p0/m, z5.s, z8.s
	lsl	z2.d, p0/m, z2.d, #32
	add	z6.s, p0/m, z6.s, z5.s
	mov	z5.d, z7.d
	lsl	z2.s, p0/m, z2.s, #20
	fadd	z5.d, p0/m, z5.d, #1.0
	lsl	z6.d, p0/m, z6.d, #32
	fmul	z5.d, p0/m, z5.d, z2.d
	lsl	z6.s, p0/m, z6.s, #20
	fmul	z5.d, p0/m, z5.d, z6.d
	fsub	z5.d, p0/m, z5.d, #1.0
	adrp	x8, .LCPI30_14
	mov	z5.d, p1/m, z7.d
	ldr	d8, [x8, :lo12:.LCPI30_14]
	fmov	z2.d, #2.00000000
	adrp	x8, .LCPI30_15
	fcmgt	p1.d, p0/z, z1.d, z4.d
	mov	z1.d, z5.d
	ldr	d6, [x8, :lo12:.LCPI30_15]
	fmul	z3.d, p0/m, z3.d, z5.d
	fadd	z5.d, p0/m, z5.d, #1.0
	fadd	z1.d, p0/m, z1.d, z2.d
	adrp	x8, .LCPI30_16
	fdiv	z1.d, p0/m, z1.d, z5.d
	fmul	z1.d, p0/m, z1.d, z3.d
	ldr	d3, [x8, :lo12:.LCPI30_16]
	fcmne	p2.d, p0/z, z1.d, z1.d
	mov	z8.d, d8
	orr	p1.b, p0/z, p1.b, p2.b
	mov	z2.d, d6
	fcmne	p2.d, p0/z, z0.d, z0.d
	and	z0.s, p0/m, z0.s, z2.s
	mov	z1.d, p1/m, z8.d
	eor	z1.s, p0/m, z1.s, z0.s
	mov	z0.d, d3
	ldr	z8, [sp, #4, mul vl]
	ldr	z9, [sp, #3, mul vl]
	ldr	z10, [sp, #2, mul vl]
	ldr	z11, [sp, #1, mul vl]
	ldr	z12, [sp]
	sel	z0.d, p2, z0.d, z1.d
	addvl	sp, sp, #5
	ret
.Lfunc_end30:
	.size	xsinh_u35, .Lfunc_end30-xsinh_u35
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3               // -- Begin function xcosh_u35
.LCPI31_0:
	.xword	4609176140021203710     // double 1.4426950408889634
.LCPI31_1:
	.xword	-4618953502541336576    // double -0.69314718055966296
.LCPI31_2:
	.xword	-4804251826558276378    // double -2.8235290563031577E-13
.LCPI31_3:
	.xword	4493174897504515084     // double 2.511210703042288E-8
.LCPI31_4:
	.xword	4477106647481712390     // double 2.0812763782371645E-9
.LCPI31_5:
	.xword	4508805115798500948     // double 2.7557626281694912E-7
.LCPI31_6:
	.xword	4523617194167499591     // double 2.7557234020253882E-6
.LCPI31_7:
	.xword	4537941361545939002     // double 2.4801586874796863E-5
.LCPI31_8:
	.xword	4551452160575152637     // double 1.9841269898558658E-4
.LCPI31_9:
	.xword	4564047942369098091     // double 0.0013888888889144978
.LCPI31_10:
	.xword	4575957461383571365     // double 0.0083333333333149382
.LCPI31_11:
	.xword	4586165620538955001     // double 0.041666666666666026
.LCPI31_12:
	.xword	4595172819793696094     // double 0.16666666666666691
.LCPI31_13:
	.xword	4649454530571807875     // double 709.78271114955749
.LCPI31_14:
	.xword	-4571364728013586432    // double -1000
.LCPI31_15:
	.xword	9218868437227405312     // double +Inf
.LCPI31_16:
	.xword	4649447645771726848     // double 709
.LCPI31_17:
	.xword	-1                      // double NaN
	.text
	.globl	xcosh_u35
	.p2align	2
	.type	xcosh_u35,@function
xcosh_u35:                              // @xcosh_u35
	.cfi_startproc
// BB#0:
	addvl	sp, sp, #-5
	str	z8, [sp, #4, mul vl]
	str	z9, [sp, #3, mul vl]
	str	z10, [sp, #2, mul vl]
	str	z11, [sp, #1, mul vl]
	str	z12, [sp]
.Lcfi262:                               // cfa = SP + 0 + VG * 40
	.cfi_escape 0x0f, 0x0d, 0x11, 0x28, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi263:                               // cfi(Z8) = SP + 0 + VG * 32
	.cfi_escape 0x10, 0x68, 0x0d, 0x11, 0x20, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi264:                               // cfi(Z9) = SP + 0 + VG * 24
	.cfi_escape 0x10, 0x69, 0x0d, 0x11, 0x18, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi265:                               // cfi(Z10) = SP + 0 + VG * 16
	.cfi_escape 0x10, 0x6a, 0x0d, 0x11, 0x10, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi266:                               // cfi(Z11) = SP + 0 + VG * 8
	.cfi_escape 0x10, 0x6b, 0x0d, 0x11, 0x08, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi267:                               // cfi(Z12) = SP + 0 + VG * 0
	.cfi_escape 0x10, 0x6c, 0x06, 0x11, 0x00, 0x92, 0x1f, 0x00, 0x22
	adrp	x8, .LCPI31_0
	ldr	d1, [x8, :lo12:.LCPI31_0]
	adrp	x8, .LCPI31_1
	ldr	d2, [x8, :lo12:.LCPI31_1]
	adrp	x8, .LCPI31_2
	ldr	d3, [x8, :lo12:.LCPI31_2]
	adrp	x8, .LCPI31_3
	mov	z4.d, d1
	ldr	d1, [x8, :lo12:.LCPI31_3]
	adrp	x8, .LCPI31_4
	mov	z5.d, d2
	ldr	d2, [x8, :lo12:.LCPI31_4]
	adrp	x8, .LCPI31_5
	ldr	d6, [x8, :lo12:.LCPI31_5]
	adrp	x8, .LCPI31_6
	ldr	d8, [x8, :lo12:.LCPI31_6]
	adrp	x8, .LCPI31_7
	mov	z3.d, d3
	mov	z7.d, d1
	mov	z1.d, d2
	ldr	d2, [x8, :lo12:.LCPI31_7]
	ptrue	p0.b
	mov	z6.d, d6
	mov	z8.d, d8
	mov	z9.d, d2
	fabs	z2.d, p0/m, z0.d
	mov	z11.d, z2.d
	fmul	z11.d, p0/m, z11.d, z4.d
	frinta	z4.d, p0/m, z11.d
	adrp	x8, .LCPI31_8
	mov	z12.d, z4.d
	ldr	d10, [x8, :lo12:.LCPI31_8]
	adrp	x8, .LCPI31_9
	fmad	z12.d, p0/m, z5.d, z2.d
	ldr	d11, [x8, :lo12:.LCPI31_9]
	frinta	z5.d, p0/m, z4.d
	fmad	z4.d, p0/m, z3.d, z12.d
	adrp	x8, .LCPI31_10
	fmad	z1.d, p0/m, z4.d, z7.d
	ldr	d7, [x8, :lo12:.LCPI31_10]
	fmad	z1.d, p0/m, z4.d, z6.d
	fmad	z1.d, p0/m, z4.d, z8.d
	mov	z10.d, d10
	adrp	x8, .LCPI31_11
	fmad	z1.d, p0/m, z4.d, z9.d
	mov	z3.d, d11
	mov	z6.d, d7
	ldr	d7, [x8, :lo12:.LCPI31_11]
	fmad	z1.d, p0/m, z4.d, z10.d
	adrp	x8, .LCPI31_12
	fmad	z1.d, p0/m, z4.d, z3.d
	ldr	d3, [x8, :lo12:.LCPI31_12]
	mov	z7.d, d7
	fmad	z1.d, p0/m, z4.d, z6.d
	fmad	z1.d, p0/m, z4.d, z7.d
	mov	z3.d, d3
	fmov	z6.d, #0.50000000
	fmad	z1.d, p0/m, z4.d, z3.d
	adrp	x8, .LCPI31_13
	fmov	z3.d, #1.00000000
	fmad	z1.d, p0/m, z4.d, z6.d
	ldr	d7, [x8, :lo12:.LCPI31_13]
	adrp	x8, .LCPI31_14
	fmad	z1.d, p0/m, z4.d, z3.d
	fmad	z1.d, p0/m, z4.d, z3.d
	ldr	d3, [x8, :lo12:.LCPI31_14]
	mov	z7.d, d7
	orr	w8, wzr, #0x3ff
	fcvtzs	z5.s, p0/m, z5.d
	mov	z3.d, d3
	mov	z4.s, w8
	fcmgt	p2.d, p0/z, z3.d, z2.d
	mov	z3.d, z5.d
	fcmgt	p1.d, p0/z, z2.d, z7.d
	mov	z7.d, z4.d
	asr	z3.s, p0/m, z3.s, #1
	add	z7.s, p0/m, z7.s, z3.s
	adrp	x8, .LCPI31_15
	lsl	z7.d, p0/m, z7.d, #32
	sub	z5.s, p0/m, z5.s, z3.s
	ldr	d3, [x8, :lo12:.LCPI31_15]
	adrp	x8, .LCPI31_16
	lsl	z7.s, p0/m, z7.s, #20
	fmul	z1.d, p0/m, z1.d, z7.d
	ldr	d7, [x8, :lo12:.LCPI31_16]
	add	z4.s, p0/m, z4.s, z5.s
	lsl	z4.d, p0/m, z4.d, #32
	lsl	z4.s, p0/m, z4.s, #20
	mov	z3.d, d3
	adrp	x8, .LCPI31_17
	fmul	z1.d, p0/m, z1.d, z4.d
	mov	z7.d, d7
	mov	z5.d, #0                // =0x0
	mov	z1.d, p1/m, z3.d
	fcmgt	p1.d, p0/z, z2.d, z7.d
	ldr	d2, [x8, :lo12:.LCPI31_17]
	mov	z4.d, z6.d
	mov	z1.d, p2/m, z5.d
	fdiv	z4.d, p0/m, z4.d, z1.d
	fmad	z6.d, p0/m, z1.d, z4.d
	fcmne	p2.d, p0/z, z6.d, z6.d
	mov	z1.d, d2
	ldr	z8, [sp, #4, mul vl]
	ldr	z9, [sp, #3, mul vl]
	ldr	z10, [sp, #2, mul vl]
	ldr	z11, [sp, #1, mul vl]
	ldr	z12, [sp]
	orr	p1.b, p0/z, p1.b, p2.b
	fcmne	p0.d, p0/z, z0.d, z0.d
	sel	z0.d, p1, z3.d, z6.d
	mov	z0.d, p0/m, z1.d
	addvl	sp, sp, #5
	ret
.Lfunc_end31:
	.size	xcosh_u35, .Lfunc_end31-xcosh_u35
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3               // -- Begin function xtanh_u35
.LCPI32_0:
	.xword	4609176140021203710     // double 1.4426950408889634
.LCPI32_1:
	.xword	-4618953502541336576    // double -0.69314718055966296
.LCPI32_2:
	.xword	-4804251826558276378    // double -2.8235290563031577E-13
.LCPI32_3:
	.xword	4493174651505901578     // double 2.5111293089287652E-8
.LCPI32_4:
	.xword	4477124369930049397     // double 2.0886062110728369E-9
.LCPI32_5:
	.xword	4508805071378371955     // double 2.7557391123490047E-7
.LCPI32_6:
	.xword	4523617194703709902     // double 2.7557236291192883E-6
.LCPI32_7:
	.xword	4537941361629890462     // double 2.4801587159235473E-5
.LCPI32_8:
	.xword	4551452160574227445     // double 1.9841269896050921E-4
.LCPI32_9:
	.xword	4564047942369020832     // double 0.0013888888888977449
.LCPI32_10:
	.xword	4575957461383572281     // double 0.0083333333333165272
.LCPI32_11:
	.xword	4586165620538955070     // double 0.041666666666666505
.LCPI32_12:
	.xword	4595172819793696092     // double 0.16666666666666685
.LCPI32_13:
	.xword	4625961014517735056     // double 18.714973874999998
.LCPI32_14:
	.xword	-9223372036854775808    // double -0
.LCPI32_15:
	.xword	-1                      // double NaN
	.text
	.globl	xtanh_u35
	.p2align	2
	.type	xtanh_u35,@function
xtanh_u35:                              // @xtanh_u35
	.cfi_startproc
// BB#0:
	addvl	sp, sp, #-4
	str	z8, [sp, #3, mul vl]
	str	z9, [sp, #2, mul vl]
	str	z10, [sp, #1, mul vl]
	str	z11, [sp]
.Lcfi268:                               // cfa = SP + 0 + VG * 32
	.cfi_escape 0x0f, 0x0d, 0x11, 0x20, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi269:                               // cfi(Z8) = SP + 0 + VG * 24
	.cfi_escape 0x10, 0x68, 0x0d, 0x11, 0x18, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi270:                               // cfi(Z9) = SP + 0 + VG * 16
	.cfi_escape 0x10, 0x69, 0x0d, 0x11, 0x10, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi271:                               // cfi(Z10) = SP + 0 + VG * 8
	.cfi_escape 0x10, 0x6a, 0x0d, 0x11, 0x08, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi272:                               // cfi(Z11) = SP + 0 + VG * 0
	.cfi_escape 0x10, 0x6b, 0x06, 0x11, 0x00, 0x92, 0x1f, 0x00, 0x22
	adrp	x8, .LCPI32_0
	ldr	d1, [x8, :lo12:.LCPI32_0]
	adrp	x8, .LCPI32_1
	ldr	d3, [x8, :lo12:.LCPI32_1]
	adrp	x8, .LCPI32_2
	ldr	d4, [x8, :lo12:.LCPI32_2]
	adrp	x8, .LCPI32_3
	mov	z2.d, d1
	ldr	d1, [x8, :lo12:.LCPI32_3]
	adrp	x8, .LCPI32_4
	ldr	d7, [x8, :lo12:.LCPI32_4]
	adrp	x8, .LCPI32_5
	ldr	d6, [x8, :lo12:.LCPI32_5]
	adrp	x8, .LCPI32_13
	mov	z3.d, d3
	mov	z5.d, d4
	mov	z4.d, d1
	mov	z1.d, d7
	ldr	d7, [x8, :lo12:.LCPI32_13]
	adrp	x8, .LCPI32_6
	ldr	d9, [x8, :lo12:.LCPI32_6]
	ptrue	p0.b
	fmov	z8.d, #2.00000000
	fabs	z10.d, p0/m, z0.d
	mov	z11.d, z8.d
	mov	z6.d, d6
	mov	z7.d, d7
	adrp	x8, .LCPI32_7
	fmul	z11.d, p0/m, z11.d, z10.d
	fcmgt	p1.d, p0/z, z10.d, z7.d
	mov	z7.d, d9
	ldr	d9, [x8, :lo12:.LCPI32_7]
	mov	z10.d, z11.d
	fmul	z10.d, p0/m, z10.d, z2.d
	frinta	z2.d, p0/m, z10.d
	adrp	x8, .LCPI32_8
	mov	z10.d, z2.d
	fmad	z10.d, p0/m, z3.d, z11.d
	mov	z3.d, d9
	ldr	d9, [x8, :lo12:.LCPI32_8]
	adrp	x8, .LCPI32_9
	frinta	z11.d, p0/m, z2.d
	fmad	z2.d, p0/m, z5.d, z10.d
	mov	z5.d, d9
	ldr	d9, [x8, :lo12:.LCPI32_9]
	orr	w8, wzr, #0x3ff
	fmad	z1.d, p0/m, z2.d, z4.d
	fcvtzs	z11.s, p0/m, z11.d
	mov	z10.s, w8
	fmad	z1.d, p0/m, z2.d, z6.d
	mov	z6.d, z11.d
	adrp	x8, .LCPI32_10
	mov	z4.d, z10.d
	asr	z6.s, p0/m, z6.s, #1
	fmad	z1.d, p0/m, z2.d, z7.d
	cmpeq	p2.s, p0/z, z11.s, #0
	add	z4.s, p0/m, z4.s, z6.s
	sub	z11.s, p0/m, z11.s, z6.s
	mov	z6.d, d9
	ldr	d9, [x8, :lo12:.LCPI32_10]
	adrp	x8, .LCPI32_11
	fmad	z1.d, p0/m, z2.d, z3.d
	ldr	d3, [x8, :lo12:.LCPI32_11]
	adrp	x8, .LCPI32_12
	fmad	z1.d, p0/m, z2.d, z5.d
	fmad	z1.d, p0/m, z2.d, z6.d
	ldr	d6, [x8, :lo12:.LCPI32_12]
	mov	z7.d, d9
	mov	z3.d, d3
	fmad	z1.d, p0/m, z2.d, z7.d
	mov	z6.d, d6
	fmad	z1.d, p0/m, z2.d, z3.d
	fmov	z5.d, #0.50000000
	fmad	z1.d, p0/m, z2.d, z6.d
	mov	z6.d, z2.d
	fmul	z6.d, p0/m, z6.d, z6.d
	fmad	z1.d, p0/m, z2.d, z5.d
	fmad	z6.d, p0/m, z1.d, z2.d
	add	z10.s, p0/m, z10.s, z11.s
	lsl	z4.d, p0/m, z4.d, #32
	mov	z1.d, z6.d
	lsl	z4.s, p0/m, z4.s, #20
	lsl	z10.d, p0/m, z10.d, #32
	fadd	z1.d, p0/m, z1.d, #1.0
	adrp	x8, .LCPI32_14
	lsl	z10.s, p0/m, z10.s, #20
	fmul	z1.d, p0/m, z1.d, z4.d
	ldr	d3, [x8, :lo12:.LCPI32_14]
	fmul	z1.d, p0/m, z1.d, z10.d
	fsub	z1.d, p0/m, z1.d, #1.0
	mov	z1.d, p2/m, z6.d
	adrp	x8, .LCPI32_15
	fadd	z8.d, p0/m, z8.d, z1.d
	fdiv	z1.d, p0/m, z1.d, z8.d
	mov	z2.d, d3
	ldr	d3, [x8, :lo12:.LCPI32_15]
	fcmne	p2.d, p0/z, z1.d, z1.d
	fmov	z7.d, #1.00000000
	orr	p1.b, p0/z, p1.b, p2.b
	fcmne	p2.d, p0/z, z0.d, z0.d
	and	z0.s, p0/m, z0.s, z2.s
	mov	z1.d, p1/m, z7.d
	eor	z1.s, p0/m, z1.s, z0.s
	mov	z0.d, d3
	ldr	z8, [sp, #3, mul vl]
	ldr	z9, [sp, #2, mul vl]
	ldr	z10, [sp, #1, mul vl]
	ldr	z11, [sp]
	sel	z0.d, p2, z0.d, z1.d
	addvl	sp, sp, #4
	ret
.Lfunc_end32:
	.size	xtanh_u35, .Lfunc_end32-xtanh_u35
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3               // -- Begin function xasinh
.LCPI33_0:
	.xword	4608683618675807573     // double 1.3333333333333333
.LCPI33_1:
	.xword	3256102530588868608     // double 4.9090934652977266E-91
.LCPI33_2:
	.xword	5958262307011166208     // double 2.0370359763344861E+90
.LCPI33_3:
	.xword	4593913007051590251     // double 0.13169983884161537
.LCPI33_4:
	.xword	4594161768783599456     // double 0.13860436390467168
.LCPI33_5:
	.xword	4594713362620225905     // double 0.15391416834627195
.LCPI33_6:
	.xword	4595718650926319658     // double 0.18181652394156461
.LCPI33_7:
	.xword	4597174420496535440     // double 0.22222224632662035
.LCPI33_8:
	.xword	4598818590916955404     // double 0.28571428551113409
.LCPI33_9:
	.xword	4600877379321715179     // double 0.40000000000091401
.LCPI33_10:
	.xword	4604180019048437061     // double 0.66666666666666485
.LCPI33_11:
	.xword	4604418534313441775     // double 0.69314718055994529
.LCPI33_12:
	.xword	4358002977218854975     // double 2.3190468138462996E-17
.LCPI33_13:
	.xword	6913025428013711359     // double 1.3407807929942596E+154
.LCPI33_14:
	.xword	-9223372036854775808    // double -0
.LCPI33_15:
	.xword	9218868437227405312     // double +Inf
.LCPI33_16:
	.xword	-1                      // double NaN
	.text
	.globl	xasinh
	.p2align	2
	.type	xasinh,@function
xasinh:                                 // @xasinh
	.cfi_startproc
// BB#0:
	addvl	sp, sp, #-11
	str	z8, [sp, #10, mul vl]
	str	z9, [sp, #9, mul vl]
	str	z10, [sp, #8, mul vl]
	str	z11, [sp, #7, mul vl]
	str	z12, [sp, #6, mul vl]
	str	z13, [sp, #5, mul vl]
	str	z14, [sp, #4, mul vl]
	str	z15, [sp, #3, mul vl]
	str	z16, [sp, #2, mul vl]
	str	z17, [sp, #1, mul vl]
	str	z18, [sp]
	addvl	sp, sp, #-1
	str	p4, [sp, #7, mul vl]
.Lcfi273:                               // cfa = SP + 0 + VG * 96
	.cfi_escape 0x0f, 0x0e, 0x11, 0xe0, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi274:                               // cfi(Z8) = SP + 0 + VG * 88
	.cfi_escape 0x10, 0x68, 0x0e, 0x11, 0xd8, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi275:                               // cfi(Z9) = SP + 0 + VG * 80
	.cfi_escape 0x10, 0x69, 0x0e, 0x11, 0xd0, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi276:                               // cfi(Z10) = SP + 0 + VG * 72
	.cfi_escape 0x10, 0x6a, 0x0e, 0x11, 0xc8, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi277:                               // cfi(Z11) = SP + 0 + VG * 64
	.cfi_escape 0x10, 0x6b, 0x0e, 0x11, 0xc0, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi278:                               // cfi(Z12) = SP + 0 + VG * 56
	.cfi_escape 0x10, 0x6c, 0x0d, 0x11, 0x38, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi279:                               // cfi(Z13) = SP + 0 + VG * 48
	.cfi_escape 0x10, 0x6d, 0x0d, 0x11, 0x30, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi280:                               // cfi(Z14) = SP + 0 + VG * 40
	.cfi_escape 0x10, 0x6e, 0x0d, 0x11, 0x28, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi281:                               // cfi(Z15) = SP + 0 + VG * 32
	.cfi_escape 0x10, 0x6f, 0x0d, 0x11, 0x20, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi282:                               // cfi(Z16) = SP + 0 + VG * 24
	.cfi_escape 0x10, 0x70, 0x0d, 0x11, 0x18, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi283:                               // cfi(Z17) = SP + 0 + VG * 16
	.cfi_escape 0x10, 0x71, 0x0d, 0x11, 0x10, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi284:                               // cfi(Z18) = SP + 0 + VG * 8
	.cfi_escape 0x10, 0x72, 0x0d, 0x11, 0x08, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi285:                               // cfi(P4) = SP + 0 + VG * 7
	.cfi_escape 0x10, 0x34, 0x0d, 0x11, 0x07, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
	adrp	x8, .LCPI33_0
	ldr	d1, [x8, :lo12:.LCPI33_0]
	adrp	x8, .LCPI33_1
	ldr	d4, [x8, :lo12:.LCPI33_1]
	adrp	x8, .LCPI33_2
	ldr	d3, [x8, :lo12:.LCPI33_2]
	ptrue	p0.b
	mov	z2.d, d1
	mov	z1.d, d4
	mov	z4.d, d3
	fmov	z3.d, #1.00000000
	mov	z7.d, z0.d
	fabs	z14.d, p0/m, z0.d
	mov	z8.d, z0.d
	fdivr	z7.d, p0/m, z7.d, z3.d
	fcmgt	p4.d, p0/z, z14.d, z3.d
	fmsb	z8.d, p0/m, z7.d, z3.d
	sel	z16.d, p4, z7.d, z14.d
	fmul	z7.d, p0/m, z7.d, z8.d
	mov	z8.d, z16.d
	mov	z9.d, #0                // =0x0
	fmul	z8.d, p0/m, z8.d, z8.d
	sel	z7.d, p4, z7.d, z9.d
	mov	z9.d, z16.d
	mov	z17.d, z8.d
	fadd	z9.d, p0/m, z9.d, z9.d
	fnmsb	z16.d, p0/m, z16.d, z8.d
	fadd	z17.d, p0/m, z17.d, #1.0
	adrp	x8, .LCPI33_3
	fmad	z9.d, p0/m, z7.d, z16.d
	mov	z7.d, z17.d
	ldr	d5, [x8, :lo12:.LCPI33_3]
	adrp	x8, .LCPI33_11
	mov	z16.d, z17.d
	fsub	z7.d, p0/m, z7.d, z8.d
	ldr	d10, [x8, :lo12:.LCPI33_11]
	orr	w8, wzr, #0xfff00000
	mov	z15.d, z3.d
	fsub	z16.d, p0/m, z16.d, z7.d
	mov	z6.s, w8
	adrp	x8, .LCPI33_13
	fsub	z15.d, p0/m, z15.d, z7.d
	fsub	z8.d, p0/m, z8.d, z16.d
	ldr	d12, [x8, :lo12:.LCPI33_13]
	fadd	z8.d, p0/m, z8.d, z15.d
	mov	z7.d, z17.d
	fadd	z8.d, p0/m, z8.d, z9.d
	fadd	z7.d, p0/m, z7.d, z8.d
	fsqrt	z9.d, p0/m, z7.d
	mov	z5.d, d5
	mov	z11.d, d10
	mov	z12.d, d12
	mov	z7.d, z9.d
	fcmgt	p1.d, p0/z, z14.d, z12.d
	mov	z12.d, z17.d
	fmul	z7.d, p0/m, z7.d, z7.d
	mov	z15.d, z9.d
	fadd	z12.d, p0/m, z12.d, z7.d
	fnmsb	z15.d, p0/m, z15.d, z7.d
	mov	z16.d, z12.d
	fadd	z8.d, p0/m, z8.d, z15.d
	mov	z15.d, z12.d
	fsub	z16.d, p0/m, z16.d, z17.d
	fsub	z15.d, p0/m, z15.d, z16.d
	fsub	z7.d, p0/m, z7.d, z16.d
	mov	z16.d, z9.d
	fdivr	z16.d, p0/m, z16.d, z3.d
	fsub	z17.d, p0/m, z17.d, z15.d
	mov	z15.d, z12.d
	fadd	z17.d, p0/m, z17.d, z7.d
	mov	z7.d, z12.d
	fmul	z15.d, p0/m, z15.d, z16.d
	fnmsb	z7.d, p0/m, z16.d, z15.d
	fmul	z15.d, p0/m, z15.d, #0.5
	fadd	z17.d, p0/m, z17.d, z8.d
	mov	z8.d, z15.d
	fmsb	z9.d, p0/m, z16.d, z3.d
	orr	w8, wzr, #0x3ff
	fmul	z8.d, p0/m, z8.d, z14.d
	fmad	z17.d, p0/m, z16.d, z7.d
	fmul	z16.d, p0/m, z16.d, z9.d
	mov	z10.s, w8
	adrp	x8, .LCPI33_14
	sel	z18.d, p4, z8.d, z15.d
	fmad	z12.d, p0/m, z16.d, z17.d
	ldr	d13, [x8, :lo12:.LCPI33_14]
	mov	z9.d, z18.d
	fmul	z12.d, p0/m, z12.d, #0.5
	fnmsb	z15.d, p0/m, z14.d, z8.d
	fadd	z9.d, p0/m, z9.d, z0.d
	mov	z16.d, z12.d
	fmad	z16.d, p0/m, z14.d, z15.d
	mov	z14.d, z9.d
	mov	z15.d, z9.d
	fsub	z14.d, p0/m, z14.d, z18.d
	mov	z7.d, d13
	fsub	z15.d, p0/m, z15.d, z14.d
	mov	z8.d, z0.d
	fcmne	p2.d, p0/z, z0.d, z0.d
	cmpeq	p3.d, p0/z, z0.d, z7.d
	fsub	z0.d, p0/m, z0.d, z14.d
	fsub	z18.d, p0/m, z18.d, z15.d
	mov	z12.d, p4/m, z16.d
	fadd	z18.d, p0/m, z18.d, z0.d
	fadd	z18.d, p0/m, z18.d, z12.d
	mov	z12.d, z9.d
	fadd	z12.d, p0/m, z12.d, z18.d
	mov	z17.d, z12.d
	fmul	z17.d, p0/m, z17.d, z2.d
	fcmgt	p4.d, p0/z, z1.d, z17.d
	fmul	z4.d, p0/m, z4.d, z17.d
	adrp	x8, .LCPI33_12
	sel	z1.d, p4, z4.d, z17.d
	ldr	d13, [x8, :lo12:.LCPI33_12]
	mov	w8, #1323
	lsr	z1.d, p0/m, z1.d, #32
	mov	z15.s, w8
	and	z1.s, p0/m, z1.s, z6.s
	sel	z4.s, p4, z15.s, z10.s
	lsr	z1.s, p0/m, z1.s, #20
	sub	z1.s, p0/m, z1.s, z4.s
	neg	z4.s, p0/m, z1.s
	mov	z6.d, z4.d
	mov	z0.d, z10.d
	asr	z6.s, p0/m, z6.s, #1
	add	z0.s, p0/m, z0.s, z6.s
	sub	z4.s, p0/m, z4.s, z6.s
	lsl	z0.d, p0/m, z0.d, #32
	add	z10.s, p0/m, z10.s, z4.s
	mov	z2.d, z11.d
	scvtf	z1.d, p0/m, z1.s
	lsl	z0.s, p0/m, z0.s, #20
	lsl	z10.d, p0/m, z10.d, #32
	fsub	z9.d, p0/m, z9.d, z12.d
	fmul	z2.d, p0/m, z2.d, z1.d
	fmul	z12.d, p0/m, z12.d, z0.d
	lsl	z10.s, p0/m, z10.s, #20
	mov	z13.d, d13
	fnmsb	z11.d, p0/m, z1.d, z2.d
	fmul	z12.d, p0/m, z12.d, z10.d
	adrp	x8, .LCPI33_4
	fadd	z9.d, p0/m, z9.d, z18.d
	fmad	z13.d, p0/m, z1.d, z11.d
	mov	z1.d, z12.d
	fmov	z14.d, #-1.00000000
	ldr	d16, [x8, :lo12:.LCPI33_4]
	fmul	z9.d, p0/m, z9.d, z0.d
	mov	z0.d, z12.d
	fadd	z1.d, p0/m, z1.d, #1.0
	fadd	z0.d, p0/m, z0.d, z14.d
	fmul	z9.d, p0/m, z9.d, z10.d
	mov	z10.d, z1.d
	mov	z15.d, z1.d
	mov	z11.d, z1.d
	mov	z17.d, z0.d
	fsub	z10.d, p0/m, z10.d, z12.d
	fdivr	z15.d, p0/m, z15.d, z3.d
	adrp	x8, .LCPI33_5
	fsub	z11.d, p0/m, z11.d, z10.d
	fmsb	z1.d, p0/m, z15.d, z3.d
	fmul	z17.d, p0/m, z17.d, z15.d
	fsub	z3.d, p0/m, z3.d, z10.d
	mov	z10.d, z15.d
	mov	z4.d, z12.d
	mov	z6.d, z0.d
	fnmsb	z10.d, p0/m, z0.d, z17.d
	fsub	z0.d, p0/m, z0.d, z12.d
	fsub	z12.d, p0/m, z12.d, z11.d
	mov	z11.d, d16
	ldr	d16, [x8, :lo12:.LCPI33_5]
	adrp	x8, .LCPI33_6
	fsub	z6.d, p0/m, z6.d, z0.d
	fadd	z12.d, p0/m, z12.d, z3.d
	ldr	d3, [x8, :lo12:.LCPI33_6]
	adrp	x8, .LCPI33_7
	fsub	z4.d, p0/m, z4.d, z6.d
	ldr	d6, [x8, :lo12:.LCPI33_7]
	fadd	z12.d, p0/m, z12.d, z9.d
	adrp	x8, .LCPI33_8
	fsub	z14.d, p0/m, z14.d, z0.d
	mov	z0.d, d16
	mov	z3.d, d3
	fmsb	z12.d, p0/m, z15.d, z1.d
	mov	z1.d, d6
	ldr	d6, [x8, :lo12:.LCPI33_8]
	fadd	z4.d, p0/m, z4.d, z14.d
	fadd	z4.d, p0/m, z4.d, z9.d
	fmad	z4.d, p0/m, z15.d, z10.d
	adrp	x8, .LCPI33_9
	mov	z9.d, z17.d
	fmad	z9.d, p0/m, z12.d, z4.d
	mov	z4.d, d6
	ldr	d6, [x8, :lo12:.LCPI33_9]
	mov	z10.d, z17.d
	fmul	z10.d, p0/m, z10.d, z10.d
	fmad	z11.d, p0/m, z10.d, z5.d
	adrp	x8, .LCPI33_10
	fmad	z11.d, p0/m, z10.d, z0.d
	mov	z5.d, d6
	ldr	d6, [x8, :lo12:.LCPI33_10]
	fmad	z11.d, p0/m, z10.d, z3.d
	fmad	z11.d, p0/m, z10.d, z1.d
	fmad	z11.d, p0/m, z10.d, z4.d
	mov	z3.d, z17.d
	mov	z4.d, z17.d
	fadd	z3.d, p0/m, z3.d, z3.d
	fnmsb	z4.d, p0/m, z4.d, z10.d
	mov	z0.d, d6
	fmad	z11.d, p0/m, z10.d, z5.d
	fmad	z3.d, p0/m, z9.d, z4.d
	mov	z4.d, z10.d
	fmad	z11.d, p0/m, z10.d, z0.d
	mov	z0.d, z10.d
	fmul	z4.d, p0/m, z4.d, z17.d
	fnmsb	z0.d, p0/m, z17.d, z4.d
	fmad	z3.d, p0/m, z17.d, z0.d
	fmad	z10.d, p0/m, z9.d, z3.d
	mov	z3.d, z4.d
	mov	z0.d, z2.d
	fmul	z3.d, p0/m, z3.d, z11.d
	fmul	z17.d, p0/m, z17.d, #2.0
	fnmsb	z4.d, p0/m, z11.d, z3.d
	fadd	z0.d, p0/m, z0.d, z17.d
	fmad	z10.d, p0/m, z11.d, z4.d
	fsub	z2.d, p0/m, z2.d, z0.d
	mov	z4.d, z0.d
	adrp	x8, .LCPI33_15
	fadd	z2.d, p0/m, z2.d, z17.d
	fadd	z4.d, p0/m, z4.d, z3.d
	ldr	d1, [x8, :lo12:.LCPI33_15]
	fmul	z9.d, p0/m, z9.d, #2.0
	fadd	z2.d, p0/m, z2.d, z13.d
	fsub	z0.d, p0/m, z0.d, z4.d
	fadd	z2.d, p0/m, z2.d, z9.d
	fadd	z0.d, p0/m, z0.d, z3.d
	fadd	z0.d, p0/m, z0.d, z2.d
	fadd	z0.d, p0/m, z0.d, z10.d
	adrp	x8, .LCPI33_16
	fadd	z4.d, p0/m, z4.d, z0.d
	mov	z0.d, d1
	ldr	d1, [x8, :lo12:.LCPI33_16]
	fcmne	p4.d, p0/z, z4.d, z4.d
	and	z8.s, p0/m, z8.s, z7.s
	orr	p1.b, p0/z, p1.b, p4.b
	eor	z0.s, p0/m, z0.s, z8.s
	mov	z1.d, d1
	ldr	p4, [sp, #7, mul vl]
	ldr	z8, [sp, #11, mul vl]
	ldr	z9, [sp, #10, mul vl]
	ldr	z10, [sp, #9, mul vl]
	ldr	z11, [sp, #8, mul vl]
	ldr	z12, [sp, #7, mul vl]
	ldr	z13, [sp, #6, mul vl]
	ldr	z14, [sp, #5, mul vl]
	ldr	z15, [sp, #4, mul vl]
	ldr	z16, [sp, #3, mul vl]
	ldr	z17, [sp, #2, mul vl]
	ldr	z18, [sp, #1, mul vl]
	sel	z0.d, p1, z0.d, z4.d
	mov	z0.d, p2/m, z1.d
	mov	z0.d, p3/m, z7.d
	addvl	sp, sp, #12
	ret
.Lfunc_end33:
	.size	xasinh, .Lfunc_end33-xasinh
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3               // -- Begin function xacosh
.LCPI34_0:
	.xword	4608683618675807573     // double 1.3333333333333333
.LCPI34_1:
	.xword	3256102530588868608     // double 4.9090934652977266E-91
.LCPI34_2:
	.xword	5958262307011166208     // double 2.0370359763344861E+90
.LCPI34_3:
	.xword	4593913007051590251     // double 0.13169983884161537
.LCPI34_4:
	.xword	4594161768783599456     // double 0.13860436390467168
.LCPI34_5:
	.xword	4594713362620225905     // double 0.15391416834627195
.LCPI34_6:
	.xword	4595718650926319658     // double 0.18181652394156461
.LCPI34_7:
	.xword	4597174420496535440     // double 0.22222224632662035
.LCPI34_8:
	.xword	4598818590916955404     // double 0.28571428551113409
.LCPI34_9:
	.xword	4600877379321715179     // double 0.40000000000091401
.LCPI34_10:
	.xword	4604180019048437061     // double 0.66666666666666485
.LCPI34_11:
	.xword	4604418534313441775     // double 0.69314718055994529
.LCPI34_12:
	.xword	4358002977218854975     // double 2.3190468138462996E-17
.LCPI34_13:
	.xword	6913025428013711359     // double 1.3407807929942596E+154
.LCPI34_14:
	.xword	9218868437227405312     // double +Inf
.LCPI34_15:
	.xword	-1                      // double NaN
	.text
	.globl	xacosh
	.p2align	2
	.type	xacosh,@function
xacosh:                                 // @xacosh
	.cfi_startproc
// BB#0:
	addvl	sp, sp, #-11
	str	z8, [sp, #10, mul vl]
	str	z9, [sp, #9, mul vl]
	str	z10, [sp, #8, mul vl]
	str	z11, [sp, #7, mul vl]
	str	z12, [sp, #6, mul vl]
	str	z13, [sp, #5, mul vl]
	str	z14, [sp, #4, mul vl]
	str	z15, [sp, #3, mul vl]
	str	z16, [sp, #2, mul vl]
	str	z17, [sp, #1, mul vl]
	str	z18, [sp]
	addvl	sp, sp, #-1
	str	p4, [sp, #7, mul vl]
.Lcfi286:                               // cfa = SP + 0 + VG * 96
	.cfi_escape 0x0f, 0x0e, 0x11, 0xe0, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi287:                               // cfi(Z8) = SP + 0 + VG * 88
	.cfi_escape 0x10, 0x68, 0x0e, 0x11, 0xd8, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi288:                               // cfi(Z9) = SP + 0 + VG * 80
	.cfi_escape 0x10, 0x69, 0x0e, 0x11, 0xd0, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi289:                               // cfi(Z10) = SP + 0 + VG * 72
	.cfi_escape 0x10, 0x6a, 0x0e, 0x11, 0xc8, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi290:                               // cfi(Z11) = SP + 0 + VG * 64
	.cfi_escape 0x10, 0x6b, 0x0e, 0x11, 0xc0, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi291:                               // cfi(Z12) = SP + 0 + VG * 56
	.cfi_escape 0x10, 0x6c, 0x0d, 0x11, 0x38, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi292:                               // cfi(Z13) = SP + 0 + VG * 48
	.cfi_escape 0x10, 0x6d, 0x0d, 0x11, 0x30, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi293:                               // cfi(Z14) = SP + 0 + VG * 40
	.cfi_escape 0x10, 0x6e, 0x0d, 0x11, 0x28, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi294:                               // cfi(Z15) = SP + 0 + VG * 32
	.cfi_escape 0x10, 0x6f, 0x0d, 0x11, 0x20, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi295:                               // cfi(Z16) = SP + 0 + VG * 24
	.cfi_escape 0x10, 0x70, 0x0d, 0x11, 0x18, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi296:                               // cfi(Z17) = SP + 0 + VG * 16
	.cfi_escape 0x10, 0x71, 0x0d, 0x11, 0x10, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi297:                               // cfi(Z18) = SP + 0 + VG * 8
	.cfi_escape 0x10, 0x72, 0x0d, 0x11, 0x08, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi298:                               // cfi(P4) = SP + 0 + VG * 7
	.cfi_escape 0x10, 0x34, 0x0d, 0x11, 0x07, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
	adrp	x8, .LCPI34_0
	ldr	d1, [x8, :lo12:.LCPI34_0]
	adrp	x8, .LCPI34_1
	ldr	d3, [x8, :lo12:.LCPI34_1]
	ptrue	p0.b
	mov	z9.d, z0.d
	adrp	x8, .LCPI34_2
	mov	z4.d, d1
	fmov	z1.d, #-1.00000000
	mov	z7.d, z0.d
	ldr	d11, [x8, :lo12:.LCPI34_2]
	orr	w8, wzr, #0xfff00000
	fadd	z9.d, p0/m, z9.d, #1.0
	fmov	z2.d, #1.00000000
	mov	z6.s, w8
	orr	w8, wzr, #0x3ff
	fadd	z7.d, p0/m, z7.d, z1.d
	mov	z15.d, z9.d
	mov	z5.d, d3
	mov	z3.s, w8
	adrp	x8, .LCPI34_13
	mov	z13.d, z2.d
	mov	z16.d, z9.d
	mov	z17.d, z7.d
	fsub	z15.d, p0/m, z15.d, z0.d
	mov	z10.d, z0.d
	ldr	d12, [x8, :lo12:.LCPI34_13]
	fsub	z16.d, p0/m, z16.d, z15.d
	fsub	z13.d, p0/m, z13.d, z15.d
	mov	z15.d, z7.d
	fsub	z17.d, p0/m, z17.d, z0.d
	mov	z8.d, z0.d
	fsub	z15.d, p0/m, z15.d, z17.d
	fsub	z10.d, p0/m, z10.d, z16.d
	mov	z14.d, z1.d
	fsub	z8.d, p0/m, z8.d, z15.d
	mov	z15.d, z9.d
	fadd	z10.d, p0/m, z10.d, z13.d
	fsub	z14.d, p0/m, z14.d, z17.d
	fadd	z15.d, p0/m, z15.d, z10.d
	mov	z11.d, d11
	mov	z12.d, d12
	fabs	z16.d, p0/m, z0.d
	fadd	z8.d, p0/m, z8.d, z14.d
	fsqrt	z14.d, p0/m, z15.d
	fcmgt	p1.d, p0/z, z16.d, z12.d
	mov	z12.d, z14.d
	mov	z13.d, z9.d
	fmul	z12.d, p0/m, z12.d, z12.d
	mov	z15.d, z14.d
	fadd	z13.d, p0/m, z13.d, z12.d
	fnmsb	z15.d, p0/m, z15.d, z12.d
	mov	z16.d, z13.d
	fadd	z10.d, p0/m, z10.d, z15.d
	mov	z15.d, z13.d
	fsub	z16.d, p0/m, z16.d, z9.d
	fsub	z15.d, p0/m, z15.d, z16.d
	fsub	z12.d, p0/m, z12.d, z16.d
	fsub	z9.d, p0/m, z9.d, z15.d
	mov	z15.d, z14.d
	mov	z16.d, z7.d
	fdivr	z15.d, p0/m, z15.d, z2.d
	fadd	z9.d, p0/m, z9.d, z12.d
	mov	z12.d, z13.d
	fadd	z9.d, p0/m, z9.d, z10.d
	mov	z10.d, z13.d
	fmul	z12.d, p0/m, z12.d, z15.d
	fadd	z16.d, p0/m, z16.d, z8.d
	fnmsb	z10.d, p0/m, z15.d, z12.d
	fsqrt	z16.d, p0/m, z16.d
	fmsb	z14.d, p0/m, z15.d, z2.d
	fmad	z9.d, p0/m, z15.d, z10.d
	fmul	z15.d, p0/m, z15.d, z14.d
	mov	z14.d, z16.d
	adrp	x8, .LCPI34_3
	mov	z10.d, z7.d
	fmul	z14.d, p0/m, z14.d, z14.d
	ldr	d17, [x8, :lo12:.LCPI34_3]
	fadd	z10.d, p0/m, z10.d, z14.d
	fmad	z13.d, p0/m, z15.d, z9.d
	mov	z15.d, z10.d
	mov	z9.d, z16.d
	mov	z18.d, z10.d
	fsub	z15.d, p0/m, z15.d, z7.d
	fnmsb	z9.d, p0/m, z9.d, z14.d
	fsub	z18.d, p0/m, z18.d, z15.d
	fadd	z8.d, p0/m, z8.d, z9.d
	fsub	z14.d, p0/m, z14.d, z15.d
	mov	z9.d, d17
	fsub	z7.d, p0/m, z7.d, z18.d
	mov	z17.d, z16.d
	fdivr	z17.d, p0/m, z17.d, z2.d
	fadd	z7.d, p0/m, z7.d, z14.d
	mov	z14.d, z10.d
	fadd	z7.d, p0/m, z7.d, z8.d
	mov	z8.d, z10.d
	fmul	z14.d, p0/m, z14.d, z17.d
	fnmsb	z8.d, p0/m, z17.d, z14.d
	fmsb	z16.d, p0/m, z17.d, z2.d
	adrp	x8, .LCPI34_4
	fmad	z7.d, p0/m, z17.d, z8.d
	fmul	z17.d, p0/m, z17.d, z16.d
	fmul	z12.d, p0/m, z12.d, #0.5
	ldr	d15, [x8, :lo12:.LCPI34_4]
	fmul	z14.d, p0/m, z14.d, #0.5
	fmad	z10.d, p0/m, z17.d, z7.d
	mov	z7.d, z12.d
	mov	z17.d, z12.d
	fmul	z7.d, p0/m, z7.d, z14.d
	fnmsb	z17.d, p0/m, z14.d, z7.d
	fmul	z13.d, p0/m, z13.d, #0.5
	adrp	x8, .LCPI34_5
	fmad	z13.d, p0/m, z14.d, z17.d
	mov	z17.d, z7.d
	mov	z8.d, d15
	ldr	d15, [x8, :lo12:.LCPI34_5]
	adrp	x8, .LCPI34_11
	fadd	z17.d, p0/m, z17.d, z0.d
	fmul	z10.d, p0/m, z10.d, #0.5
	ldr	d16, [x8, :lo12:.LCPI34_11]
	fmad	z12.d, p0/m, z10.d, z13.d
	mov	z13.d, z17.d
	ptrue	p2.d
	fcmgt	p3.d, p0/z, z2.d, z0.d
	fcmne	p4.d, p0/z, z0.d, z0.d
	fmul	z13.d, p0/m, z13.d, z4.d
	orr	p2.b, p2/z, p4.b, p3.b
	fcmgt	p4.d, p0/z, z5.d, z13.d
	fmul	z11.d, p0/m, z11.d, z13.d
	adrp	x8, .LCPI34_12
	mov	z10.d, z17.d
	sel	z11.d, p4, z11.d, z13.d
	mov	z15.d, d15
	mov	z14.d, d16
	ldr	d16, [x8, :lo12:.LCPI34_12]
	mov	w8, #1323
	mov	z4.d, z17.d
	fsub	z10.d, p0/m, z10.d, z7.d
	lsr	z11.d, p0/m, z11.d, #32
	fcmeq	p3.d, p0/z, z0.d, z2.d
	fsub	z4.d, p0/m, z4.d, z10.d
	fsub	z0.d, p0/m, z0.d, z10.d
	mov	z10.s, w8
	and	z11.s, p0/m, z11.s, z6.s
	sel	z10.s, p4, z10.s, z3.s
	lsr	z11.s, p0/m, z11.s, #20
	fsub	z7.d, p0/m, z7.d, z4.d
	sub	z11.s, p0/m, z11.s, z10.s
	fadd	z7.d, p0/m, z7.d, z0.d
	neg	z0.s, p0/m, z11.s
	mov	z10.d, z0.d
	mov	z4.d, z3.d
	asr	z10.s, p0/m, z10.s, #1
	add	z4.s, p0/m, z4.s, z10.s
	sub	z0.s, p0/m, z0.s, z10.s
	lsl	z4.d, p0/m, z4.d, #32
	add	z3.s, p0/m, z3.s, z0.s
	lsl	z4.s, p0/m, z4.s, #20
	lsl	z3.d, p0/m, z3.d, #32
	fmul	z17.d, p0/m, z17.d, z4.d
	lsl	z3.s, p0/m, z3.s, #20
	fadd	z7.d, p0/m, z7.d, z12.d
	fmul	z17.d, p0/m, z17.d, z3.d
	adrp	x8, .LCPI34_6
	mov	z13.d, z14.d
	scvtf	z6.d, p0/m, z11.s
	fmul	z7.d, p0/m, z7.d, z4.d
	mov	z4.d, z17.d
	mov	z5.d, d16
	ldr	d16, [x8, :lo12:.LCPI34_6]
	fmul	z13.d, p0/m, z13.d, z6.d
	mov	z0.d, z17.d
	fadd	z4.d, p0/m, z4.d, #1.0
	fnmsb	z14.d, p0/m, z6.d, z13.d
	fadd	z0.d, p0/m, z0.d, z1.d
	mov	z10.d, z4.d
	mov	z12.d, z4.d
	fmad	z5.d, p0/m, z6.d, z14.d
	mov	z11.d, z4.d
	mov	z14.d, z0.d
	fsub	z10.d, p0/m, z10.d, z17.d
	fdivr	z12.d, p0/m, z12.d, z2.d
	adrp	x8, .LCPI34_7
	fsub	z11.d, p0/m, z11.d, z10.d
	fmsb	z4.d, p0/m, z12.d, z2.d
	fmul	z14.d, p0/m, z14.d, z12.d
	fsub	z2.d, p0/m, z2.d, z10.d
	mov	z10.d, z12.d
	fmul	z7.d, p0/m, z7.d, z3.d
	mov	z3.d, z17.d
	mov	z6.d, z0.d
	fnmsb	z10.d, p0/m, z0.d, z14.d
	fsub	z0.d, p0/m, z0.d, z17.d
	fsub	z17.d, p0/m, z17.d, z11.d
	mov	z11.d, d16
	ldr	d16, [x8, :lo12:.LCPI34_7]
	adrp	x8, .LCPI34_8
	fadd	z17.d, p0/m, z17.d, z2.d
	ldr	d2, [x8, :lo12:.LCPI34_8]
	fsub	z6.d, p0/m, z6.d, z0.d
	fsub	z1.d, p0/m, z1.d, z0.d
	fsub	z3.d, p0/m, z3.d, z6.d
	adrp	x8, .LCPI34_9
	mov	z0.d, d16
	fadd	z3.d, p0/m, z3.d, z1.d
	mov	z1.d, d2
	ldr	d2, [x8, :lo12:.LCPI34_9]
	fadd	z17.d, p0/m, z17.d, z7.d
	adrp	x8, .LCPI34_10
	fmsb	z17.d, p0/m, z12.d, z4.d
	ldr	d4, [x8, :lo12:.LCPI34_10]
	fadd	z3.d, p0/m, z3.d, z7.d
	fmad	z3.d, p0/m, z12.d, z10.d
	mov	z6.d, z14.d
	mov	z2.d, d2
	fmad	z6.d, p0/m, z17.d, z3.d
	mov	z3.d, d4
	mov	z4.d, z14.d
	fmul	z4.d, p0/m, z4.d, z4.d
	fmad	z8.d, p0/m, z4.d, z9.d
	fmad	z8.d, p0/m, z4.d, z15.d
	fmad	z8.d, p0/m, z4.d, z11.d
	fmad	z8.d, p0/m, z4.d, z0.d
	fmad	z8.d, p0/m, z4.d, z1.d
	mov	z1.d, z14.d
	fmad	z8.d, p0/m, z4.d, z2.d
	mov	z2.d, z14.d
	fadd	z1.d, p0/m, z1.d, z1.d
	fnmsb	z2.d, p0/m, z2.d, z4.d
	fmad	z1.d, p0/m, z6.d, z2.d
	mov	z2.d, z4.d
	fmad	z8.d, p0/m, z4.d, z3.d
	mov	z3.d, z4.d
	fmul	z2.d, p0/m, z2.d, z14.d
	fnmsb	z3.d, p0/m, z14.d, z2.d
	mov	z0.d, z13.d
	fmad	z1.d, p0/m, z14.d, z3.d
	fmul	z14.d, p0/m, z14.d, #2.0
	mov	z3.d, z2.d
	fadd	z0.d, p0/m, z0.d, z14.d
	fmul	z3.d, p0/m, z3.d, z8.d
	fmad	z4.d, p0/m, z6.d, z1.d
	fsub	z13.d, p0/m, z13.d, z0.d
	mov	z1.d, z0.d
	fadd	z13.d, p0/m, z13.d, z14.d
	fadd	z1.d, p0/m, z1.d, z3.d
	fmul	z6.d, p0/m, z6.d, #2.0
	fadd	z13.d, p0/m, z13.d, z5.d
	fsub	z0.d, p0/m, z0.d, z1.d
	adrp	x8, .LCPI34_14
	fnmsb	z2.d, p0/m, z8.d, z3.d
	fadd	z13.d, p0/m, z13.d, z6.d
	fadd	z0.d, p0/m, z0.d, z3.d
	ldr	d7, [x8, :lo12:.LCPI34_14]
	fmad	z4.d, p0/m, z8.d, z2.d
	fadd	z0.d, p0/m, z0.d, z13.d
	adrp	x8, .LCPI34_15
	fadd	z0.d, p0/m, z0.d, z4.d
	ldr	d10, [x8, :lo12:.LCPI34_15]
	fadd	z1.d, p0/m, z1.d, z0.d
	fcmne	p4.d, p0/z, z1.d, z1.d
	mov	z7.d, d7
	orr	p0.b, p0/z, p1.b, p4.b
	mov	z9.d, #0                // =0x0
	sel	z0.d, p0, z7.d, z1.d
	mov	z0.d, p3/m, z9.d
	mov	z1.d, d10
	ldr	p4, [sp, #7, mul vl]
	ldr	z8, [sp, #11, mul vl]
	ldr	z9, [sp, #10, mul vl]
	ldr	z10, [sp, #9, mul vl]
	ldr	z11, [sp, #8, mul vl]
	ldr	z12, [sp, #7, mul vl]
	ldr	z13, [sp, #6, mul vl]
	ldr	z14, [sp, #5, mul vl]
	ldr	z15, [sp, #4, mul vl]
	ldr	z16, [sp, #3, mul vl]
	ldr	z17, [sp, #2, mul vl]
	ldr	z18, [sp, #1, mul vl]
	mov	z0.d, p2/m, z1.d
	addvl	sp, sp, #12
	ret
.Lfunc_end34:
	.size	xacosh, .Lfunc_end34-xacosh
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3               // -- Begin function xatanh
.LCPI35_0:
	.xword	4608683618675807573     // double 1.3333333333333333
.LCPI35_1:
	.xword	3256102530588868608     // double 4.9090934652977266E-91
.LCPI35_2:
	.xword	5958262307011166208     // double 2.0370359763344861E+90
.LCPI35_3:
	.xword	4593913007051590251     // double 0.13169983884161537
.LCPI35_4:
	.xword	4594161768783599456     // double 0.13860436390467168
.LCPI35_5:
	.xword	4594713362620225905     // double 0.15391416834627195
.LCPI35_6:
	.xword	4595718650926319658     // double 0.18181652394156461
.LCPI35_7:
	.xword	4597174420496535440     // double 0.22222224632662035
.LCPI35_8:
	.xword	4598818590916955404     // double 0.28571428551113409
.LCPI35_9:
	.xword	4600877379321715179     // double 0.40000000000091401
.LCPI35_10:
	.xword	4604180019048437061     // double 0.66666666666666485
.LCPI35_11:
	.xword	4604418534313441775     // double 0.69314718055994529
.LCPI35_12:
	.xword	4358002977218854975     // double 2.3190468138462996E-17
.LCPI35_13:
	.xword	9218868437227405312     // double +Inf
.LCPI35_14:
	.xword	-9223372036854775808    // double -0
.LCPI35_15:
	.xword	-1                      // double NaN
	.text
	.globl	xatanh
	.p2align	2
	.type	xatanh,@function
xatanh:                                 // @xatanh
	.cfi_startproc
// BB#0:
	addvl	sp, sp, #-12
	str	z8, [sp, #11, mul vl]
	str	z9, [sp, #10, mul vl]
	str	z10, [sp, #9, mul vl]
	str	z11, [sp, #8, mul vl]
	str	z12, [sp, #7, mul vl]
	str	z13, [sp, #6, mul vl]
	str	z14, [sp, #5, mul vl]
	str	z15, [sp, #4, mul vl]
	str	z16, [sp, #3, mul vl]
	str	z17, [sp, #2, mul vl]
	str	z18, [sp, #1, mul vl]
	str	z19, [sp]
.Lcfi299:                               // cfa = SP + 0 + VG * 96
	.cfi_escape 0x0f, 0x0e, 0x11, 0xe0, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi300:                               // cfi(Z8) = SP + 0 + VG * 88
	.cfi_escape 0x10, 0x68, 0x0e, 0x11, 0xd8, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi301:                               // cfi(Z9) = SP + 0 + VG * 80
	.cfi_escape 0x10, 0x69, 0x0e, 0x11, 0xd0, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi302:                               // cfi(Z10) = SP + 0 + VG * 72
	.cfi_escape 0x10, 0x6a, 0x0e, 0x11, 0xc8, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi303:                               // cfi(Z11) = SP + 0 + VG * 64
	.cfi_escape 0x10, 0x6b, 0x0e, 0x11, 0xc0, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi304:                               // cfi(Z12) = SP + 0 + VG * 56
	.cfi_escape 0x10, 0x6c, 0x0d, 0x11, 0x38, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi305:                               // cfi(Z13) = SP + 0 + VG * 48
	.cfi_escape 0x10, 0x6d, 0x0d, 0x11, 0x30, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi306:                               // cfi(Z14) = SP + 0 + VG * 40
	.cfi_escape 0x10, 0x6e, 0x0d, 0x11, 0x28, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi307:                               // cfi(Z15) = SP + 0 + VG * 32
	.cfi_escape 0x10, 0x6f, 0x0d, 0x11, 0x20, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi308:                               // cfi(Z16) = SP + 0 + VG * 24
	.cfi_escape 0x10, 0x70, 0x0d, 0x11, 0x18, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi309:                               // cfi(Z17) = SP + 0 + VG * 16
	.cfi_escape 0x10, 0x71, 0x0d, 0x11, 0x10, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi310:                               // cfi(Z18) = SP + 0 + VG * 8
	.cfi_escape 0x10, 0x72, 0x0d, 0x11, 0x08, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi311:                               // cfi(Z19) = SP + 0 + VG * 0
	.cfi_escape 0x10, 0x73, 0x06, 0x11, 0x00, 0x92, 0x1f, 0x00, 0x22
	adrp	x8, .LCPI35_0
	ptrue	p0.b
	ldr	d1, [x8, :lo12:.LCPI35_0]
	fmov	z2.d, #1.00000000
	fabs	z10.d, p0/m, z0.d
	mov	z8.d, z2.d
	fneg	z13.d, p0/m, z10.d
	fadd	z8.d, p0/m, z8.d, z13.d
	adrp	x8, .LCPI35_1
	mov	z17.d, z8.d
	mov	z4.d, d1
	ldr	d1, [x8, :lo12:.LCPI35_1]
	adrp	x8, .LCPI35_2
	mov	z9.d, z2.d
	mov	z18.d, z8.d
	fsub	z17.d, p0/m, z17.d, #1.0
	ldr	d6, [x8, :lo12:.LCPI35_2]
	fadd	z9.d, p0/m, z9.d, z10.d
	fsub	z18.d, p0/m, z18.d, z17.d
	fsub	z13.d, p0/m, z13.d, z17.d
	mov	z17.d, z8.d
	mov	z16.d, z9.d
	fdivr	z17.d, p0/m, z17.d, z2.d
	mov	z14.d, z2.d
	fmul	z16.d, p0/m, z16.d, z17.d
	fsub	z14.d, p0/m, z14.d, z18.d
	mov	z18.d, z16.d
	mov	z5.d, d1
	orr	w8, wzr, #0xfff00000
	mov	z12.d, d6
	fmul	z18.d, p0/m, z18.d, z4.d
	mov	z3.s, w8
	orr	w8, wzr, #0x3ff
	fcmgt	p3.d, p0/z, z5.d, z18.d
	fmul	z12.d, p0/m, z12.d, z18.d
	mov	z1.s, w8
	adrp	x8, .LCPI35_11
	sel	z12.d, p3, z12.d, z18.d
	ldr	d6, [x8, :lo12:.LCPI35_11]
	mov	w8, #1323
	lsr	z12.d, p0/m, z12.d, #32
	mov	z11.s, w8
	and	z12.s, p0/m, z12.s, z3.s
	sel	z11.s, p3, z11.s, z1.s
	lsr	z12.s, p0/m, z12.s, #20
	sub	z12.s, p0/m, z12.s, z11.s
	neg	z3.s, p0/m, z12.s
	mov	z11.d, z3.d
	adrp	x8, .LCPI35_12
	mov	z19.d, z1.d
	asr	z11.s, p0/m, z11.s, #1
	ldr	d7, [x8, :lo12:.LCPI35_12]
	adrp	x8, .LCPI35_13
	add	z19.s, p0/m, z19.s, z11.s
	sub	z3.s, p0/m, z3.s, z11.s
	ldr	d4, [x8, :lo12:.LCPI35_13]
	lsl	z19.d, p0/m, z19.d, #32
	add	z1.s, p0/m, z1.s, z3.s
	fadd	z14.d, p0/m, z14.d, z13.d
	mov	z13.d, z17.d
	fmsb	z8.d, p0/m, z17.d, z2.d
	lsl	z19.s, p0/m, z19.s, #20
	lsl	z1.d, p0/m, z1.d, #32
	fnmsb	z13.d, p0/m, z9.d, z16.d
	fmsb	z14.d, p0/m, z17.d, z8.d
	mov	z8.d, z16.d
	fmul	z16.d, p0/m, z16.d, z19.d
	lsl	z1.s, p0/m, z1.s, #20
	fmul	z16.d, p0/m, z16.d, z1.d
	mov	z6.d, d6
	mov	z7.d, d7
	mov	z18.d, z9.d
	mov	z4.d, d4
	fsub	z9.d, p0/m, z9.d, #1.0
	mov	z3.d, z16.d
	fcmgt	p1.d, p0/z, z10.d, z2.d
	fcmeq	p2.d, p0/z, z10.d, z2.d
	fcmeq	p3.d, p0/z, z10.d, z4.d
	fsub	z18.d, p0/m, z18.d, z9.d
	fsub	z10.d, p0/m, z10.d, z9.d
	mov	z5.d, z6.d
	scvtf	z9.d, p0/m, z12.s
	fadd	z3.d, p0/m, z3.d, #1.0
	fmul	z5.d, p0/m, z5.d, z9.d
	mov	z11.d, z3.d
	fnmsb	z6.d, p0/m, z9.d, z5.d
	fdivr	z11.d, p0/m, z11.d, z2.d
	mov	z15.d, z2.d
	fmad	z7.d, p0/m, z9.d, z6.d
	mov	z6.d, z3.d
	mov	z9.d, z3.d
	fmsb	z3.d, p0/m, z11.d, z2.d
	fsub	z2.d, p0/m, z2.d, z18.d
	fadd	z2.d, p0/m, z2.d, z10.d
	adrp	x8, .LCPI35_3
	fmov	z10.d, #-1.00000000
	ldr	d12, [x8, :lo12:.LCPI35_3]
	fmad	z2.d, p0/m, z17.d, z13.d
	mov	z13.d, z16.d
	fadd	z13.d, p0/m, z13.d, z10.d
	fmad	z8.d, p0/m, z14.d, z2.d
	mov	z14.d, z13.d
	fsub	z6.d, p0/m, z6.d, z16.d
	adrp	x8, .LCPI35_4
	fsub	z9.d, p0/m, z9.d, z6.d
	fsub	z15.d, p0/m, z15.d, z6.d
	fmul	z14.d, p0/m, z14.d, z11.d
	mov	z6.d, z11.d
	mov	z17.d, z16.d
	mov	z2.d, z13.d
	fnmsb	z6.d, p0/m, z13.d, z14.d
	fsub	z13.d, p0/m, z13.d, z16.d
	fsub	z16.d, p0/m, z16.d, z9.d
	mov	z9.d, d12
	ldr	d12, [x8, :lo12:.LCPI35_4]
	adrp	x8, .LCPI35_5
	fsub	z2.d, p0/m, z2.d, z13.d
	fsub	z10.d, p0/m, z10.d, z13.d
	ldr	d13, [x8, :lo12:.LCPI35_5]
	adrp	x8, .LCPI35_6
	mov	z12.d, d12
	fsub	z17.d, p0/m, z17.d, z2.d
	fmul	z8.d, p0/m, z8.d, z19.d
	mov	z2.d, d13
	ldr	d13, [x8, :lo12:.LCPI35_6]
	adrp	x8, .LCPI35_7
	fadd	z16.d, p0/m, z16.d, z15.d
	fadd	z17.d, p0/m, z17.d, z10.d
	fmul	z8.d, p0/m, z8.d, z1.d
	ldr	d10, [x8, :lo12:.LCPI35_7]
	fadd	z17.d, p0/m, z17.d, z8.d
	fadd	z16.d, p0/m, z16.d, z8.d
	adrp	x8, .LCPI35_8
	fmsb	z16.d, p0/m, z11.d, z3.d
	fmad	z17.d, p0/m, z11.d, z6.d
	mov	z11.d, z14.d
	ldr	d8, [x8, :lo12:.LCPI35_8]
	adrp	x8, .LCPI35_9
	fmul	z11.d, p0/m, z11.d, z11.d
	mov	z1.d, d13
	mov	z3.d, d10
	ldr	d10, [x8, :lo12:.LCPI35_9]
	fmad	z12.d, p0/m, z11.d, z9.d
	adrp	x8, .LCPI35_10
	fmad	z12.d, p0/m, z11.d, z2.d
	ldr	d2, [x8, :lo12:.LCPI35_10]
	fmad	z12.d, p0/m, z11.d, z1.d
	mov	z8.d, d8
	fmad	z12.d, p0/m, z11.d, z3.d
	mov	z9.d, d10
	fmad	z12.d, p0/m, z11.d, z8.d
	mov	z6.d, z14.d
	mov	z2.d, d2
	mov	z8.d, z14.d
	fmad	z12.d, p0/m, z11.d, z9.d
	mov	z9.d, z14.d
	fmad	z6.d, p0/m, z16.d, z17.d
	fadd	z8.d, p0/m, z8.d, z8.d
	fnmsb	z9.d, p0/m, z9.d, z11.d
	fmad	z12.d, p0/m, z11.d, z2.d
	mov	z2.d, z11.d
	fmad	z8.d, p0/m, z6.d, z9.d
	mov	z9.d, z11.d
	fmul	z2.d, p0/m, z2.d, z14.d
	fnmsb	z9.d, p0/m, z14.d, z2.d
	fmad	z8.d, p0/m, z14.d, z9.d
	fmad	z11.d, p0/m, z6.d, z8.d
	mov	z8.d, z2.d
	mov	z9.d, z5.d
	fmul	z8.d, p0/m, z8.d, z12.d
	fmul	z14.d, p0/m, z14.d, #2.0
	fnmsb	z2.d, p0/m, z12.d, z8.d
	fadd	z9.d, p0/m, z9.d, z14.d
	fmad	z11.d, p0/m, z12.d, z2.d
	fsub	z5.d, p0/m, z5.d, z9.d
	mov	z2.d, z9.d
	fadd	z5.d, p0/m, z5.d, z14.d
	fadd	z2.d, p0/m, z2.d, z8.d
	fmul	z6.d, p0/m, z6.d, #2.0
	fadd	z5.d, p0/m, z5.d, z7.d
	fsub	z9.d, p0/m, z9.d, z2.d
	fadd	z5.d, p0/m, z5.d, z6.d
	fadd	z9.d, p0/m, z9.d, z8.d
	adrp	x8, .LCPI35_14
	fadd	z9.d, p0/m, z9.d, z5.d
	ldr	d3, [x8, :lo12:.LCPI35_14]
	fadd	z9.d, p0/m, z9.d, z11.d
	fadd	z2.d, p0/m, z2.d, z9.d
	adrp	x8, .LCPI35_15
	fmul	z2.d, p0/m, z2.d, #0.5
	mov	z2.d, p2/m, z4.d
	ldr	d4, [x8, :lo12:.LCPI35_15]
	mov	z1.d, #-1               // =0xffffffffffffffff
	mov	z3.d, d3
	fcmne	p2.d, p0/z, z0.d, z0.d
	and	z0.s, p0/m, z0.s, z3.s
	sel	z1.d, p1, z1.d, z2.d
	eor	z1.s, p0/m, z1.s, z0.s
	fcmne	p1.d, p0/z, z1.d, z1.d
	mov	z0.d, d4
	ldr	z8, [sp, #11, mul vl]
	ldr	z9, [sp, #10, mul vl]
	ldr	z10, [sp, #9, mul vl]
	ldr	z11, [sp, #8, mul vl]
	ldr	z12, [sp, #7, mul vl]
	ldr	z13, [sp, #6, mul vl]
	ldr	z14, [sp, #5, mul vl]
	ldr	z15, [sp, #4, mul vl]
	ldr	z16, [sp, #3, mul vl]
	ldr	z17, [sp, #2, mul vl]
	ldr	z18, [sp, #1, mul vl]
	ldr	z19, [sp]
	orr	p0.b, p0/z, p3.b, p1.b
	ptrue	p1.d
	orr	p0.b, p1/z, p2.b, p0.b
	sel	z0.d, p0, z0.d, z1.d
	addvl	sp, sp, #12
	ret
.Lfunc_end35:
	.size	xatanh, .Lfunc_end35-xatanh
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3               // -- Begin function xcbrt
.LCPI36_0:
	.xword	3256102530588868608     // double 4.9090934652977266E-91
.LCPI36_1:
	.xword	5958262307011166208     // double 2.0370359763344861E+90
.LCPI36_2:
	.xword	4663477414142148608     // double 6144
.LCPI36_3:
	.xword	4599676419421066581     // double 0.33333333333333331
.LCPI36_4:
	.xword	4608352999143469707     // double 1.2599210498948732
.LCPI36_5:
	.xword	4609827837958778429     // double 1.5874010519681996
.LCPI36_6:
	.xword	-9223372036854775808    // double -0
.LCPI36_7:
	.xword	4613851238858042012     // double 2.9615510302003951
.LCPI36_8:
	.xword	-4619429994929853118    // double -0.64024589848069291
.LCPI36_9:
	.xword	-4605230636848577101    // double -5.7335306092294784
.LCPI36_10:
	.xword	4618486345429178641     // double 6.0399036898945875
.LCPI36_11:
	.xword	-4607501230069814645    // double -3.8584193551044499
.LCPI36_12:
	.xword	4612205570637016148     // double 2.230727530249661
.LCPI36_13:
	.xword	4604180019048437077     // double 0.66666666666666663
	.text
	.globl	xcbrt
	.p2align	2
	.type	xcbrt,@function
xcbrt:                                  // @xcbrt
	.cfi_startproc
// BB#0:
	addvl	sp, sp, #-5
	str	z8, [sp, #4, mul vl]
	str	z9, [sp, #3, mul vl]
	str	z10, [sp, #2, mul vl]
	str	z11, [sp, #1, mul vl]
	str	z12, [sp]
.Lcfi312:                               // cfa = SP + 0 + VG * 40
	.cfi_escape 0x0f, 0x0d, 0x11, 0x28, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi313:                               // cfi(Z8) = SP + 0 + VG * 32
	.cfi_escape 0x10, 0x68, 0x0d, 0x11, 0x20, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi314:                               // cfi(Z9) = SP + 0 + VG * 24
	.cfi_escape 0x10, 0x69, 0x0d, 0x11, 0x18, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi315:                               // cfi(Z10) = SP + 0 + VG * 16
	.cfi_escape 0x10, 0x6a, 0x0d, 0x11, 0x10, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi316:                               // cfi(Z11) = SP + 0 + VG * 8
	.cfi_escape 0x10, 0x6b, 0x0d, 0x11, 0x08, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi317:                               // cfi(Z12) = SP + 0 + VG * 0
	.cfi_escape 0x10, 0x6c, 0x06, 0x11, 0x00, 0x92, 0x1f, 0x00, 0x22
	adrp	x8, .LCPI36_0
	ldr	d1, [x8, :lo12:.LCPI36_0]
	adrp	x8, .LCPI36_1
	ldr	d2, [x8, :lo12:.LCPI36_1]
	orr	w8, wzr, #0xfff00000
	mov	z4.d, d1
	mov	z1.s, w8
	adrp	x8, .LCPI36_2
	ptrue	p0.b
	ldr	d3, [x8, :lo12:.LCPI36_2]
	mov	z5.d, d2
	fabs	z11.d, p0/m, z0.d
	orr	w8, wzr, #0x3ff
	fcmgt	p1.d, p0/z, z4.d, z11.d
	fmul	z5.d, p0/m, z5.d, z11.d
	mov	z2.s, w8
	adrp	x8, .LCPI36_3
	sel	z5.d, p1, z5.d, z11.d
	mov	z6.d, d3
	ldr	d3, [x8, :lo12:.LCPI36_3]
	mov	w8, #1323
	lsr	z5.d, p0/m, z5.d, #32
	mov	z9.s, w8
	and	z5.s, p0/m, z5.s, z1.s
	sel	z9.s, p1, z9.s, z2.s
	lsr	z5.s, p0/m, z5.s, #20
	mov	z7.s, #1                // =0x1
	sub	z5.s, p0/m, z5.s, z9.s
	add	z5.s, p0/m, z5.s, z7.s
	adrp	x8, .LCPI36_4
	neg	z7.s, p0/m, z5.s
	scvtf	z5.d, p0/m, z5.s
	ldr	d10, [x8, :lo12:.LCPI36_4]
	adrp	x8, .LCPI36_5
	fadd	z5.d, p0/m, z5.d, z6.d
	mov	z6.d, z7.d
	ldr	d11, [x8, :lo12:.LCPI36_5]
	mov	z1.d, z2.d
	asr	z6.s, p0/m, z6.s, #1
	mov	z3.d, d3
	add	z1.s, p0/m, z1.s, z6.s
	sub	z7.s, p0/m, z7.s, z6.s
	mov	z6.d, z5.d
	fmul	z6.d, p0/m, z6.d, z3.d
	mov	z4.s, #2048             // =0x800
	adrp	x8, .LCPI36_6
	mov	z9.d, z2.d
	fcvtzs	z6.s, p0/m, z6.d
	mov	z10.d, d10
	add	z9.s, p0/m, z9.s, z7.s
	scvtf	z7.d, p0/m, z6.s
	sub	z6.s, p0/m, z6.s, z4.s
	mov	z4.d, d11
	ldr	d11, [x8, :lo12:.LCPI36_6]
	fmov	z8.d, #3.00000000
	lsl	z1.d, p0/m, z1.d, #32
	adrp	x8, .LCPI36_7
	lsl	z1.s, p0/m, z1.s, #20
	fmul	z7.d, p0/m, z7.d, z8.d
	mov	z8.d, d11
	ldr	d11, [x8, :lo12:.LCPI36_7]
	lsl	z9.d, p0/m, z9.d, #32
	fmul	z0.d, p0/m, z0.d, z1.d
	lsl	z9.s, p0/m, z9.s, #20
	mov	z1.d, z6.d
	adrp	x8, .LCPI36_8
	fmul	z0.d, p0/m, z0.d, z9.d
	mov	z9.d, z2.d
	asr	z1.s, p0/m, z1.s, #1
	add	z9.s, p0/m, z9.s, z1.s
	sub	z6.s, p0/m, z6.s, z1.s
	fabs	z1.d, p0/m, z0.d
	and	z0.s, p0/m, z0.s, z8.s
	ldr	d8, [x8, :lo12:.LCPI36_8]
	adrp	x8, .LCPI36_9
	fsub	z5.d, p0/m, z5.d, z7.d
	mov	z7.d, d11
	ldr	d11, [x8, :lo12:.LCPI36_9]
	adrp	x8, .LCPI36_10
	add	z2.s, p0/m, z2.s, z6.s
	ldr	d6, [x8, :lo12:.LCPI36_10]
	fcvtzs	z5.s, p0/m, z5.d
	fmov	z12.d, #1.00000000
	cmpeq	p1.s, p0/z, z5.s, #1
	mov	z8.d, d8
	sel	z10.d, p1, z10.d, z12.d
	cmpeq	p1.s, p0/z, z5.s, #2
	mov	z5.d, d11
	fmad	z8.d, p0/m, z1.d, z7.d
	adrp	x8, .LCPI36_11
	fmad	z8.d, p0/m, z1.d, z5.d
	mov	z5.d, d6
	ldr	d6, [x8, :lo12:.LCPI36_11]
	adrp	x8, .LCPI36_12
	fmad	z8.d, p0/m, z1.d, z5.d
	lsl	z9.d, p0/m, z9.d, #32
	mov	z5.d, d6
	ldr	d6, [x8, :lo12:.LCPI36_12]
	sel	z4.d, p1, z4.d, z10.d
	lsl	z9.s, p0/m, z9.s, #20
	lsl	z2.d, p0/m, z2.d, #32
	fmul	z4.d, p0/m, z4.d, z9.d
	fmad	z8.d, p0/m, z1.d, z5.d
	mov	z5.d, d6
	lsl	z2.s, p0/m, z2.s, #20
	fmul	z4.d, p0/m, z4.d, z2.d
	fmad	z8.d, p0/m, z1.d, z5.d
	eor	z4.s, p0/m, z4.s, z0.s
	mov	z0.d, z8.d
	fmul	z0.d, p0/m, z0.d, z0.d
	mov	z5.d, z1.d
	fmul	z0.d, p0/m, z0.d, z0.d
	adrp	x8, .LCPI36_13
	fnmsb	z5.d, p0/m, z0.d, z8.d
	ldr	d6, [x8, :lo12:.LCPI36_13]
	fmul	z5.d, p0/m, z5.d, z3.d
	fsub	z8.d, p0/m, z8.d, z5.d
	fmul	z1.d, p0/m, z1.d, z8.d
	fmul	z1.d, p0/m, z1.d, z8.d
	mov	z2.d, d6
	fmov	z0.d, #-1.00000000
	mov	z3.d, z1.d
	fmul	z2.d, p0/m, z2.d, z1.d
	fmad	z3.d, p0/m, z8.d, z0.d
	fmul	z2.d, p0/m, z2.d, z3.d
	ldr	z8, [sp, #4, mul vl]
	ldr	z9, [sp, #3, mul vl]
	ldr	z10, [sp, #2, mul vl]
	ldr	z11, [sp, #1, mul vl]
	ldr	z12, [sp]
	fsub	z1.d, p0/m, z1.d, z2.d
	fmul	z1.d, p0/m, z1.d, z4.d
	mov	z0.d, z1.d
	addvl	sp, sp, #5
	ret
.Lfunc_end36:
	.size	xcbrt, .Lfunc_end36-xcbrt
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3               // -- Begin function xcbrt_u1
.LCPI37_0:
	.xword	3256102530588868608     // double 4.9090934652977266E-91
.LCPI37_1:
	.xword	5958262307011166208     // double 2.0370359763344861E+90
.LCPI37_2:
	.xword	4663477414142148608     // double 6144
.LCPI37_3:
	.xword	4599676419421066581     // double 0.33333333333333331
.LCPI37_4:
	.xword	4608352999143469707     // double 1.2599210498948732
.LCPI37_5:
	.xword	-4864489982484634594    // double -2.5899333753005069E-17
.LCPI37_6:
	.xword	4609827837958778429     // double 1.5874010519681996
.LCPI37_7:
	.xword	-4855069610512929015    // double -1.0869008194197823E-16
.LCPI37_8:
	.xword	-9223372036854775808    // double -0
.LCPI37_9:
	.xword	4613851238858042012     // double 2.9615510302003951
.LCPI37_10:
	.xword	-4619429994929853118    // double -0.64024589848069291
.LCPI37_11:
	.xword	-4605230636848577101    // double -5.7335306092294784
.LCPI37_12:
	.xword	4618486345429178641     // double 6.0399036898945875
.LCPI37_13:
	.xword	-4607501230069814645    // double -3.8584193551044499
.LCPI37_14:
	.xword	4612205570637016148     // double 2.230727530249661
.LCPI37_15:
	.xword	-4619192017806338731    // double -0.66666666666666663
.LCPI37_16:
	.xword	9218868437227405312     // double +Inf
	.text
	.globl	xcbrt_u1
	.p2align	2
	.type	xcbrt_u1,@function
xcbrt_u1:                               // @xcbrt_u1
	.cfi_startproc
// BB#0:
	addvl	sp, sp, #-10
	str	z8, [sp, #9, mul vl]
	str	z9, [sp, #8, mul vl]
	str	z10, [sp, #7, mul vl]
	str	z11, [sp, #6, mul vl]
	str	z12, [sp, #5, mul vl]
	str	z13, [sp, #4, mul vl]
	str	z14, [sp, #3, mul vl]
	str	z15, [sp, #2, mul vl]
	str	z16, [sp, #1, mul vl]
	str	z17, [sp]
.Lcfi318:                               // cfa = SP + 0 + VG * 80
	.cfi_escape 0x0f, 0x0e, 0x11, 0xd0, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi319:                               // cfi(Z8) = SP + 0 + VG * 72
	.cfi_escape 0x10, 0x68, 0x0e, 0x11, 0xc8, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi320:                               // cfi(Z9) = SP + 0 + VG * 64
	.cfi_escape 0x10, 0x69, 0x0e, 0x11, 0xc0, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi321:                               // cfi(Z10) = SP + 0 + VG * 56
	.cfi_escape 0x10, 0x6a, 0x0d, 0x11, 0x38, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi322:                               // cfi(Z11) = SP + 0 + VG * 48
	.cfi_escape 0x10, 0x6b, 0x0d, 0x11, 0x30, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi323:                               // cfi(Z12) = SP + 0 + VG * 40
	.cfi_escape 0x10, 0x6c, 0x0d, 0x11, 0x28, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi324:                               // cfi(Z13) = SP + 0 + VG * 32
	.cfi_escape 0x10, 0x6d, 0x0d, 0x11, 0x20, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi325:                               // cfi(Z14) = SP + 0 + VG * 24
	.cfi_escape 0x10, 0x6e, 0x0d, 0x11, 0x18, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi326:                               // cfi(Z15) = SP + 0 + VG * 16
	.cfi_escape 0x10, 0x6f, 0x0d, 0x11, 0x10, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi327:                               // cfi(Z16) = SP + 0 + VG * 8
	.cfi_escape 0x10, 0x70, 0x0d, 0x11, 0x08, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi328:                               // cfi(Z17) = SP + 0 + VG * 0
	.cfi_escape 0x10, 0x71, 0x06, 0x11, 0x00, 0x92, 0x1f, 0x00, 0x22
	adrp	x8, .LCPI37_0
	ldr	d1, [x8, :lo12:.LCPI37_0]
	adrp	x8, .LCPI37_1
	ldr	d2, [x8, :lo12:.LCPI37_1]
	adrp	x8, .LCPI37_2
	mov	z4.d, d1
	ldr	d1, [x8, :lo12:.LCPI37_2]
	adrp	x8, .LCPI37_3
	mov	z16.d, d2
	ldr	d2, [x8, :lo12:.LCPI37_3]
	adrp	x8, .LCPI37_4
	mov	z9.d, d1
	ldr	d1, [x8, :lo12:.LCPI37_4]
	adrp	x8, .LCPI37_5
	mov	z3.d, d2
	ldr	d2, [x8, :lo12:.LCPI37_5]
	adrp	x8, .LCPI37_6
	mov	z8.d, d1
	ldr	d1, [x8, :lo12:.LCPI37_6]
	adrp	x8, .LCPI37_7
	mov	z7.d, d2
	ptrue	p0.b
	mov	z5.d, d1
	ldr	d1, [x8, :lo12:.LCPI37_7]
	orr	w8, wzr, #0xfff00000
	mov	z11.s, w8
	adrp	x8, .LCPI37_8
	fabs	z17.d, p0/m, z0.d
	ldr	d2, [x8, :lo12:.LCPI37_8]
	orr	w8, wzr, #0x3ff
	fcmgt	p1.d, p0/z, z4.d, z17.d
	fmul	z16.d, p0/m, z16.d, z17.d
	mov	z6.d, d1
	mov	z1.s, w8
	adrp	x8, .LCPI37_9
	sel	z16.d, p1, z16.d, z17.d
	ldr	d10, [x8, :lo12:.LCPI37_9]
	mov	w8, #1323
	lsr	z16.d, p0/m, z16.d, #32
	mov	z15.s, w8
	and	z16.s, p0/m, z16.s, z11.s
	sel	z15.s, p1, z15.s, z1.s
	lsr	z16.s, p0/m, z16.s, #20
	mov	z13.s, #1               // =0x1
	sub	z16.s, p0/m, z16.s, z15.s
	add	z16.s, p0/m, z16.s, z13.s
	adrp	x8, .LCPI37_10
	neg	z13.s, p0/m, z16.s
	scvtf	z16.d, p0/m, z16.s
	ldr	d14, [x8, :lo12:.LCPI37_10]
	fadd	z16.d, p0/m, z16.d, z9.d
	mov	z9.d, z13.d
	mov	z11.d, z1.d
	asr	z9.s, p0/m, z9.s, #1
	add	z11.s, p0/m, z11.s, z9.s
	sub	z13.s, p0/m, z13.s, z9.s
	mov	z9.d, z16.d
	adrp	x8, .LCPI37_11
	fmul	z9.d, p0/m, z9.d, z3.d
	mov	z2.d, d2
	mov	z10.d, d10
	mov	z4.d, d14
	ldr	d14, [x8, :lo12:.LCPI37_11]
	adrp	x8, .LCPI37_12
	mov	z17.s, #2048            // =0x800
	mov	z15.d, z1.d
	fcvtzs	z9.s, p0/m, z9.d
	add	z15.s, p0/m, z15.s, z13.s
	scvtf	z13.d, p0/m, z9.s
	sub	z9.s, p0/m, z9.s, z17.s
	ldr	d17, [x8, :lo12:.LCPI37_12]
	fmov	z12.d, #3.00000000
	adrp	x8, .LCPI37_13
	fmul	z13.d, p0/m, z13.d, z12.d
	mov	z14.d, d14
	lsl	z11.d, p0/m, z11.d, #32
	mov	z12.d, d17
	ldr	d17, [x8, :lo12:.LCPI37_13]
	fsub	z16.d, p0/m, z16.d, z13.d
	lsl	z11.s, p0/m, z11.s, #20
	lsl	z15.d, p0/m, z15.d, #32
	fcvtzs	z16.s, p0/m, z16.d
	fmul	z0.d, p0/m, z0.d, z11.d
	fmov	z11.d, #1.00000000
	lsl	z15.s, p0/m, z15.s, #20
	mov	z13.d, z9.d
	cmpeq	p1.s, p0/z, z16.s, #1
	adrp	x8, .LCPI37_14
	fmul	z0.d, p0/m, z0.d, z15.d
	mov	z15.d, z1.d
	asr	z13.s, p0/m, z13.s, #1
	sel	z8.d, p1, z8.d, z11.d
	mov	z11.d, #0               // =0x0
	add	z15.s, p0/m, z15.s, z13.s
	sub	z9.s, p0/m, z9.s, z13.s
	mov	z13.d, d17
	ldr	d17, [x8, :lo12:.LCPI37_14]
	sel	z7.d, p1, z7.d, z11.d
	cmpeq	p1.s, p0/z, z16.s, #2
	fabs	z16.d, p0/m, z0.d
	fmad	z4.d, p0/m, z16.d, z10.d
	fmad	z4.d, p0/m, z16.d, z14.d
	fmad	z4.d, p0/m, z16.d, z12.d
	mov	z11.d, d17
	fmad	z4.d, p0/m, z16.d, z13.d
	fmad	z4.d, p0/m, z16.d, z11.d
	sel	z6.d, p1, z6.d, z7.d
	mov	z7.d, z4.d
	fmul	z7.d, p0/m, z7.d, z7.d
	add	z1.s, p0/m, z1.s, z9.s
	mov	z9.d, z16.d
	fmul	z7.d, p0/m, z7.d, z7.d
	fnmsb	z9.d, p0/m, z7.d, z4.d
	adrp	x8, .LCPI37_16
	fmul	z9.d, p0/m, z9.d, z3.d
	ldr	d17, [x8, :lo12:.LCPI37_16]
	fsub	z4.d, p0/m, z4.d, z9.d
	mov	z3.d, z4.d
	fmul	z3.d, p0/m, z3.d, z3.d
	mov	z9.d, z3.d
	mov	z10.d, d17
	fabs	z14.d, p0/m, z16.d
	mov	z7.d, z4.d
	fmul	z9.d, p0/m, z9.d, z9.d
	sel	z5.d, p1, z5.d, z8.d
	fcmeq	p1.d, p0/z, z14.d, z10.d
	fnmsb	z7.d, p0/m, z7.d, z3.d
	mov	z11.d, z3.d
	mov	z14.d, z9.d
	mov	z13.d, z7.d
	fnmsb	z11.d, p0/m, z11.d, z9.d
	fmul	z14.d, p0/m, z14.d, z16.d
	fneg	z8.d, p0/m, z4.d
	mov	z12.d, z3.d
	fmad	z13.d, p0/m, z3.d, z11.d
	mov	z11.d, z14.d
	fmad	z12.d, p0/m, z7.d, z13.d
	fnmsb	z9.d, p0/m, z16.d, z14.d
	fadd	z11.d, p0/m, z11.d, z8.d
	fmad	z12.d, p0/m, z16.d, z9.d
	mov	z9.d, z11.d
	adrp	x8, .LCPI37_15
	mov	z13.d, z11.d
	fsub	z9.d, p0/m, z9.d, z14.d
	ldr	d17, [x8, :lo12:.LCPI37_15]
	fsub	z13.d, p0/m, z13.d, z9.d
	fsub	z8.d, p0/m, z8.d, z9.d
	fsub	z14.d, p0/m, z14.d, z13.d
	fadd	z14.d, p0/m, z14.d, z8.d
	fadd	z14.d, p0/m, z14.d, z12.d
	mov	z8.d, d17
	fadd	z11.d, p0/m, z11.d, z14.d
	fmul	z8.d, p0/m, z8.d, z11.d
	mov	z9.d, z3.d
	fmul	z8.d, p0/m, z8.d, z4.d
	and	z0.s, p0/m, z0.s, z2.s
	fadd	z9.d, p0/m, z9.d, z8.d
	eor	z5.s, p0/m, z5.s, z0.s
	eor	z6.s, p0/m, z6.s, z0.s
	mov	z0.d, z9.d
	mov	z4.d, z9.d
	fsub	z0.d, p0/m, z0.d, z3.d
	mov	z11.d, z9.d
	fsub	z4.d, p0/m, z4.d, z0.d
	fmul	z11.d, p0/m, z11.d, z16.d
	fsub	z8.d, p0/m, z8.d, z0.d
	fsub	z3.d, p0/m, z3.d, z4.d
	mov	z0.d, z11.d
	fadd	z3.d, p0/m, z3.d, z8.d
	fnmsb	z9.d, p0/m, z16.d, z11.d
	mov	z12.d, z11.d
	fmul	z0.d, p0/m, z0.d, z5.d
	fadd	z3.d, p0/m, z3.d, z7.d
	fnmsb	z12.d, p0/m, z5.d, z0.d
	fmad	z3.d, p0/m, z16.d, z9.d
	fmad	z3.d, p0/m, z5.d, z12.d
	lsl	z15.d, p0/m, z15.d, #32
	fmad	z11.d, p0/m, z6.d, z3.d
	lsl	z15.s, p0/m, z15.s, #20
	lsl	z1.d, p0/m, z1.d, #32
	fadd	z0.d, p0/m, z0.d, z11.d
	lsl	z1.s, p0/m, z1.s, #20
	and	z5.s, p0/m, z5.s, z2.s
	fmul	z0.d, p0/m, z0.d, z15.d
	eor	z10.s, p0/m, z10.s, z5.s
	fmul	z0.d, p0/m, z0.d, z1.d
	mov	z0.d, p1/m, z10.d
	fcmeq	p0.d, p0/z, z16.d, #0.0
	ldr	z8, [sp, #9, mul vl]
	ldr	z9, [sp, #8, mul vl]
	ldr	z10, [sp, #7, mul vl]
	ldr	z11, [sp, #6, mul vl]
	ldr	z12, [sp, #5, mul vl]
	ldr	z13, [sp, #4, mul vl]
	ldr	z14, [sp, #3, mul vl]
	ldr	z15, [sp, #2, mul vl]
	ldr	z16, [sp, #1, mul vl]
	ldr	z17, [sp]
	mov	z0.d, p0/m, z5.d
	addvl	sp, sp, #10
	ret
.Lfunc_end37:
	.size	xcbrt_u1, .Lfunc_end37-xcbrt_u1
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3               // -- Begin function xexp2
.LCPI38_0:
	.xword	4485128960915282967     // double 7.0731645980857074E-9
.LCPI38_1:
	.xword	4467140928998859088     // double 4.4343590829265295E-10
.LCPI38_2:
	.xword	4502282853017188729     // double 1.0178192609217605E-7
.LCPI38_3:
	.xword	4518847641114426241     // double 1.3215438725113276E-6
.LCPI38_4:
	.xword	4535121250209680512     // double 1.5252733535175847E-5
.LCPI38_5:
	.xword	4549814923698058476     // double 1.5403530451011478E-4
.LCPI38_6:
	.xword	4563791841267046752     // double 0.0013333558146704991
.LCPI38_7:
	.xword	4576698095722170608     // double 0.0096181291075976005
.LCPI38_8:
	.xword	4588159806095007775     // double 0.055504108664820466
.LCPI38_9:
	.xword	4597823092348339617     // double 0.24022650695910122
.LCPI38_10:
	.xword	4604418534313441775     // double 0.69314718055994529
.LCPI38_11:
	.xword	4652218415073722368     // double 1024
.LCPI38_12:
	.xword	-4566861128386215936    // double -2000
.LCPI38_13:
	.xword	9218868437227405312     // double +Inf
	.text
	.globl	xexp2
	.p2align	2
	.type	xexp2,@function
xexp2:                                  // @xexp2
	.cfi_startproc
// BB#0:
	addvl	sp, sp, #-5
	str	z8, [sp, #4, mul vl]
	str	z9, [sp, #3, mul vl]
	str	z10, [sp, #2, mul vl]
	str	z11, [sp, #1, mul vl]
	str	z12, [sp]
.Lcfi329:                               // cfa = SP + 0 + VG * 40
	.cfi_escape 0x0f, 0x0d, 0x11, 0x28, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi330:                               // cfi(Z8) = SP + 0 + VG * 32
	.cfi_escape 0x10, 0x68, 0x0d, 0x11, 0x20, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi331:                               // cfi(Z9) = SP + 0 + VG * 24
	.cfi_escape 0x10, 0x69, 0x0d, 0x11, 0x18, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi332:                               // cfi(Z10) = SP + 0 + VG * 16
	.cfi_escape 0x10, 0x6a, 0x0d, 0x11, 0x10, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi333:                               // cfi(Z11) = SP + 0 + VG * 8
	.cfi_escape 0x10, 0x6b, 0x0d, 0x11, 0x08, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi334:                               // cfi(Z12) = SP + 0 + VG * 0
	.cfi_escape 0x10, 0x6c, 0x06, 0x11, 0x00, 0x92, 0x1f, 0x00, 0x22
	adrp	x8, .LCPI38_0
	ldr	d1, [x8, :lo12:.LCPI38_0]
	adrp	x8, .LCPI38_1
	ldr	d3, [x8, :lo12:.LCPI38_1]
	adrp	x8, .LCPI38_2
	ldr	d4, [x8, :lo12:.LCPI38_2]
	adrp	x8, .LCPI38_3
	ldr	d5, [x8, :lo12:.LCPI38_3]
	adrp	x8, .LCPI38_4
	mov	z2.d, d1
	mov	z1.d, d3
	mov	z3.d, d4
	mov	z4.d, d5
	ldr	d5, [x8, :lo12:.LCPI38_4]
	orr	w8, wzr, #0x3ff
	mov	z6.s, w8
	adrp	x8, .LCPI38_11
	ldr	d7, [x8, :lo12:.LCPI38_11]
	adrp	x8, .LCPI38_12
	ldr	d10, [x8, :lo12:.LCPI38_12]
	ptrue	p0.b
	mov	z5.d, d5
	mov	z7.d, d7
	adrp	x8, .LCPI38_5
	frinta	z8.d, p0/m, z0.d
	fcmge	p1.d, p0/z, z0.d, z7.d
	mov	z7.d, d10
	ldr	d10, [x8, :lo12:.LCPI38_5]
	adrp	x8, .LCPI38_6
	frinta	z9.d, p0/m, z8.d
	fcmgt	p2.d, p0/z, z7.d, z0.d
	fsub	z0.d, p0/m, z0.d, z8.d
	ldr	d8, [x8, :lo12:.LCPI38_6]
	adrp	x8, .LCPI38_7
	fmad	z1.d, p0/m, z0.d, z2.d
	mov	z7.d, d10
	mov	z2.d, d8
	ldr	d8, [x8, :lo12:.LCPI38_7]
	fmad	z1.d, p0/m, z0.d, z3.d
	fmad	z1.d, p0/m, z0.d, z4.d
	adrp	x8, .LCPI38_8
	fmad	z1.d, p0/m, z0.d, z5.d
	ldr	d4, [x8, :lo12:.LCPI38_8]
	adrp	x8, .LCPI38_9
	fmad	z1.d, p0/m, z0.d, z7.d
	mov	z3.d, d8
	ldr	d5, [x8, :lo12:.LCPI38_9]
	fmad	z1.d, p0/m, z0.d, z2.d
	adrp	x8, .LCPI38_10
	fmad	z1.d, p0/m, z0.d, z3.d
	ldr	d3, [x8, :lo12:.LCPI38_10]
	mov	z4.d, d4
	fcvtzs	z9.s, p0/m, z9.d
	mov	z2.d, d5
	fmad	z1.d, p0/m, z0.d, z4.d
	mov	z12.d, z9.d
	fmad	z1.d, p0/m, z0.d, z2.d
	adrp	x8, .LCPI38_13
	mov	z3.d, d3
	mov	z11.d, z6.d
	asr	z12.s, p0/m, z12.s, #1
	fmad	z1.d, p0/m, z0.d, z3.d
	ldr	d3, [x8, :lo12:.LCPI38_13]
	add	z11.s, p0/m, z11.s, z12.s
	sub	z9.s, p0/m, z9.s, z12.s
	add	z6.s, p0/m, z6.s, z9.s
	fmov	z2.d, #1.00000000
	lsl	z11.d, p0/m, z11.d, #32
	lsl	z11.s, p0/m, z11.s, #20
	lsl	z6.d, p0/m, z6.d, #32
	fmad	z1.d, p0/m, z0.d, z2.d
	lsl	z6.s, p0/m, z6.s, #20
	fmul	z1.d, p0/m, z1.d, z11.d
	mov	z0.d, d3
	ldr	z8, [sp, #4, mul vl]
	ldr	z9, [sp, #3, mul vl]
	ldr	z10, [sp, #2, mul vl]
	ldr	z11, [sp, #1, mul vl]
	ldr	z12, [sp]
	fmul	z1.d, p0/m, z1.d, z6.d
	sel	z0.d, p1, z0.d, z1.d
	mov	z1.d, #0                // =0x0
	mov	z0.d, p2/m, z1.d
	addvl	sp, sp, #5
	ret
.Lfunc_end38:
	.size	xexp2, .Lfunc_end38-xexp2
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3               // -- Begin function xexp10
.LCPI39_0:
	.xword	4614662735865160561     // double 3.3219280948873622
.LCPI39_1:
	.xword	-4624277542631673856    // double -0.30102999566383914
.LCPI39_2:
	.xword	-4808720812215216533    // double -1.4205023227266099E-13
.LCPI39_3:
	.xword	4562980796039890730     // double 0.0011574884152171874
.LCPI39_4:
	.xword	4553028754016203375     // double 2.4114634983342677E-4
.LCPI39_5:
	.xword	4572430742385149702     // double 0.0050139755467897337
.LCPI39_6:
	.xword	4581305851717116244     // double 0.019597623207205331
.LCPI39_7:
	.xword	4589570776412178999     // double 0.068089363994467841
.LCPI39_8:
	.xword	4596625831734939774     // double 0.20699584947226762
.LCPI39_9:
	.xword	4603033549063239394     // double 0.53938292920585362
.LCPI39_10:
	.xword	4607953683424827195     // double 1.1712551489085417
.LCPI39_11:
	.xword	4611764107675053123     // double 2.034678592293433
.LCPI39_12:
	.xword	4613151825388694136     // double 2.6509490552392059
.LCPI39_13:
	.xword	4612367379483415830     // double 2.3025850929940459
.LCPI39_14:
	.xword	4644130490496809470     // double 308.25471555991669
.LCPI39_15:
	.xword	-4578507155547619328    // double -350
.LCPI39_16:
	.xword	9218868437227405312     // double +Inf
	.text
	.globl	xexp10
	.p2align	2
	.type	xexp10,@function
xexp10:                                 // @xexp10
	.cfi_startproc
// BB#0:
	addvl	sp, sp, #-5
	str	z8, [sp, #4, mul vl]
	str	z9, [sp, #3, mul vl]
	str	z10, [sp, #2, mul vl]
	str	z11, [sp, #1, mul vl]
	str	z12, [sp]
.Lcfi335:                               // cfa = SP + 0 + VG * 40
	.cfi_escape 0x0f, 0x0d, 0x11, 0x28, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi336:                               // cfi(Z8) = SP + 0 + VG * 32
	.cfi_escape 0x10, 0x68, 0x0d, 0x11, 0x20, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi337:                               // cfi(Z9) = SP + 0 + VG * 24
	.cfi_escape 0x10, 0x69, 0x0d, 0x11, 0x18, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi338:                               // cfi(Z10) = SP + 0 + VG * 16
	.cfi_escape 0x10, 0x6a, 0x0d, 0x11, 0x10, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi339:                               // cfi(Z11) = SP + 0 + VG * 8
	.cfi_escape 0x10, 0x6b, 0x0d, 0x11, 0x08, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi340:                               // cfi(Z12) = SP + 0 + VG * 0
	.cfi_escape 0x10, 0x6c, 0x06, 0x11, 0x00, 0x92, 0x1f, 0x00, 0x22
	adrp	x8, .LCPI39_0
	ldr	d1, [x8, :lo12:.LCPI39_0]
	adrp	x8, .LCPI39_1
	ldr	d2, [x8, :lo12:.LCPI39_1]
	adrp	x8, .LCPI39_2
	mov	z3.d, d1
	ldr	d1, [x8, :lo12:.LCPI39_2]
	adrp	x8, .LCPI39_3
	ldr	d4, [x8, :lo12:.LCPI39_3]
	adrp	x8, .LCPI39_4
	mov	z2.d, d2
	mov	z5.d, d1
	ldr	d1, [x8, :lo12:.LCPI39_4]
	adrp	x8, .LCPI39_5
	ldr	d6, [x8, :lo12:.LCPI39_5]
	adrp	x8, .LCPI39_6
	ptrue	p0.b
	mov	z11.d, z0.d
	ldr	d7, [x8, :lo12:.LCPI39_6]
	adrp	x8, .LCPI39_7
	fmul	z11.d, p0/m, z11.d, z3.d
	ldr	d8, [x8, :lo12:.LCPI39_7]
	adrp	x8, .LCPI39_8
	frinta	z3.d, p0/m, z11.d
	ldr	d9, [x8, :lo12:.LCPI39_8]
	adrp	x8, .LCPI39_9
	mov	z12.d, z3.d
	ldr	d10, [x8, :lo12:.LCPI39_9]
	adrp	x8, .LCPI39_10
	fmad	z12.d, p0/m, z2.d, z0.d
	mov	z4.d, d4
	mov	z1.d, d1
	ldr	d11, [x8, :lo12:.LCPI39_10]
	frinta	z2.d, p0/m, z3.d
	fmad	z3.d, p0/m, z5.d, z12.d
	adrp	x8, .LCPI39_11
	mov	z6.d, d6
	fmad	z1.d, p0/m, z3.d, z4.d
	ldr	d5, [x8, :lo12:.LCPI39_11]
	adrp	x8, .LCPI39_12
	mov	z7.d, d7
	fmad	z1.d, p0/m, z3.d, z6.d
	ldr	d6, [x8, :lo12:.LCPI39_12]
	adrp	x8, .LCPI39_13
	mov	z8.d, d8
	fmad	z1.d, p0/m, z3.d, z7.d
	ldr	d7, [x8, :lo12:.LCPI39_13]
	mov	z9.d, d9
	fmad	z1.d, p0/m, z3.d, z8.d
	mov	z10.d, d10
	fmad	z1.d, p0/m, z3.d, z9.d
	mov	z4.d, d11
	fmad	z1.d, p0/m, z3.d, z10.d
	adrp	x8, .LCPI39_14
	mov	z5.d, d5
	mov	z6.d, d6
	fmad	z1.d, p0/m, z3.d, z4.d
	mov	z4.d, d7
	ldr	d7, [x8, :lo12:.LCPI39_14]
	fmad	z1.d, p0/m, z3.d, z5.d
	adrp	x8, .LCPI39_15
	fmad	z1.d, p0/m, z3.d, z6.d
	mov	z6.d, d7
	ldr	d7, [x8, :lo12:.LCPI39_15]
	orr	w8, wzr, #0x3ff
	fcvtzs	z2.s, p0/m, z2.d
	fmov	z5.d, #1.00000000
	fmad	z1.d, p0/m, z3.d, z4.d
	mov	z4.s, w8
	adrp	x8, .LCPI39_16
	fcmgt	p1.d, p0/z, z0.d, z6.d
	mov	z6.d, z2.d
	fmad	z1.d, p0/m, z3.d, z5.d
	mov	z3.d, d7
	ldr	d5, [x8, :lo12:.LCPI39_16]
	mov	z7.d, z4.d
	asr	z6.s, p0/m, z6.s, #1
	add	z7.s, p0/m, z7.s, z6.s
	sub	z2.s, p0/m, z2.s, z6.s
	add	z4.s, p0/m, z4.s, z2.s
	lsl	z7.d, p0/m, z7.d, #32
	lsl	z7.s, p0/m, z7.s, #20
	lsl	z4.d, p0/m, z4.d, #32
	mov	z2.d, d5
	lsl	z4.s, p0/m, z4.s, #20
	fmul	z1.d, p0/m, z1.d, z7.d
	ldr	z8, [sp, #4, mul vl]
	ldr	z9, [sp, #3, mul vl]
	ldr	z10, [sp, #2, mul vl]
	ldr	z11, [sp, #1, mul vl]
	ldr	z12, [sp]
	fmul	z1.d, p0/m, z1.d, z4.d
	fcmgt	p0.d, p0/z, z3.d, z0.d
	sel	z0.d, p1, z2.d, z1.d
	mov	z1.d, #0                // =0x0
	mov	z0.d, p0/m, z1.d
	addvl	sp, sp, #5
	ret
.Lfunc_end39:
	.size	xexp10, .Lfunc_end39-xexp10
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3               // -- Begin function xexpm1
.LCPI40_0:
	.xword	4609176140021203710     // double 1.4426950408889634
.LCPI40_1:
	.xword	-4618953502541336576    // double -0.69314718055966296
.LCPI40_2:
	.xword	-4804251826558276378    // double -2.8235290563031577E-13
.LCPI40_3:
	.xword	4477133192604166620     // double 2.092255183563157E-9
.LCPI40_4:
	.xword	4460259295602612556     // double 1.6024722197099321E-10
.LCPI40_5:
	.xword	4493156822010575542     // double 2.5052300237826445E-8
.LCPI40_6:
	.xword	4508805044344813148     // double 2.7557248009021353E-7
.LCPI40_7:
	.xword	4523617214214796886     // double 2.7557318923860444E-6
.LCPI40_8:
	.xword	4537941361687982263     // double 2.4801587356058151E-5
.LCPI40_9:
	.xword	4551452160554094594     // double 1.9841269841480719E-4
.LCPI40_10:
	.xword	4564047942368970188     // double 0.0013888888888867633
.LCPI40_11:
	.xword	4575957461383581977     // double 0.008333333333333347
.LCPI40_12:
	.xword	4586165620538955098     // double 0.041666666666666699
.LCPI40_13:
	.xword	4595172819793696085     // double 0.16666666666666666
.LCPI40_14:
	.xword	-4571364728013586432    // double -1000
.LCPI40_15:
	.xword	4649454530587146735     // double 709.78271289338397
.LCPI40_16:
	.xword	9218868437227405312     // double +Inf
.LCPI40_17:
	.xword	-4593004974502889478    // double -36.736800569677101
.LCPI40_18:
	.xword	-9223372036854775808    // double -0
	.text
	.globl	xexpm1
	.p2align	2
	.type	xexpm1,@function
xexpm1:                                 // @xexpm1
	.cfi_startproc
// BB#0:
	addvl	sp, sp, #-9
	str	z8, [sp, #8, mul vl]
	str	z9, [sp, #7, mul vl]
	str	z10, [sp, #6, mul vl]
	str	z11, [sp, #5, mul vl]
	str	z12, [sp, #4, mul vl]
	str	z13, [sp, #3, mul vl]
	str	z14, [sp, #2, mul vl]
	str	z15, [sp, #1, mul vl]
	str	z16, [sp]
	addvl	sp, sp, #-1
	str	p4, [sp, #7, mul vl]
.Lcfi341:                               // cfa = SP + 0 + VG * 80
	.cfi_escape 0x0f, 0x0e, 0x11, 0xd0, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi342:                               // cfi(Z8) = SP + 0 + VG * 72
	.cfi_escape 0x10, 0x68, 0x0e, 0x11, 0xc8, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi343:                               // cfi(Z9) = SP + 0 + VG * 64
	.cfi_escape 0x10, 0x69, 0x0e, 0x11, 0xc0, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi344:                               // cfi(Z10) = SP + 0 + VG * 56
	.cfi_escape 0x10, 0x6a, 0x0d, 0x11, 0x38, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi345:                               // cfi(Z11) = SP + 0 + VG * 48
	.cfi_escape 0x10, 0x6b, 0x0d, 0x11, 0x30, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi346:                               // cfi(Z12) = SP + 0 + VG * 40
	.cfi_escape 0x10, 0x6c, 0x0d, 0x11, 0x28, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi347:                               // cfi(Z13) = SP + 0 + VG * 32
	.cfi_escape 0x10, 0x6d, 0x0d, 0x11, 0x20, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi348:                               // cfi(Z14) = SP + 0 + VG * 24
	.cfi_escape 0x10, 0x6e, 0x0d, 0x11, 0x18, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi349:                               // cfi(Z15) = SP + 0 + VG * 16
	.cfi_escape 0x10, 0x6f, 0x0d, 0x11, 0x10, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi350:                               // cfi(Z16) = SP + 0 + VG * 8
	.cfi_escape 0x10, 0x70, 0x0d, 0x11, 0x08, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi351:                               // cfi(P4) = SP + 0 + VG * 7
	.cfi_escape 0x10, 0x34, 0x0d, 0x11, 0x07, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
	adrp	x8, .LCPI40_0
	ldr	d1, [x8, :lo12:.LCPI40_0]
	adrp	x8, .LCPI40_1
	ldr	d3, [x8, :lo12:.LCPI40_1]
	adrp	x8, .LCPI40_2
	mov	z2.d, d1
	ldr	d1, [x8, :lo12:.LCPI40_2]
	adrp	x8, .LCPI40_3
	ldr	d5, [x8, :lo12:.LCPI40_3]
	adrp	x8, .LCPI40_4
	mov	z3.d, d3
	mov	z4.d, d1
	ldr	d1, [x8, :lo12:.LCPI40_4]
	adrp	x8, .LCPI40_5
	ldr	d6, [x8, :lo12:.LCPI40_5]
	adrp	x8, .LCPI40_6
	ldr	d7, [x8, :lo12:.LCPI40_6]
	adrp	x8, .LCPI40_7
	ldr	d8, [x8, :lo12:.LCPI40_7]
	adrp	x8, .LCPI40_8
	ldr	d9, [x8, :lo12:.LCPI40_8]
	adrp	x8, .LCPI40_9
	ldr	d10, [x8, :lo12:.LCPI40_9]
	adrp	x8, .LCPI40_14
	mov	z5.d, d5
	mov	z1.d, d1
	mov	z6.d, d6
	mov	z7.d, d7
	mov	z8.d, d8
	mov	z11.d, d9
	ldr	d9, [x8, :lo12:.LCPI40_14]
	adrp	x8, .LCPI40_15
	ldr	d13, [x8, :lo12:.LCPI40_15]
	adrp	x8, .LCPI40_17
	ldr	d15, [x8, :lo12:.LCPI40_17]
	mov	z10.d, d10
	ptrue	p0.b
	mov	z12.d, d9
	mov	z9.d, #0                // =0x0
	mov	z14.d, z0.d
	fadd	z14.d, p0/m, z14.d, z9.d
	mov	z13.d, d13
	fmul	z14.d, p0/m, z14.d, z2.d
	fcmgt	p3.d, p0/z, z12.d, z0.d
	mov	z12.d, d15
	fcmgt	p2.d, p0/z, z12.d, z0.d
	frinta	z12.d, p0/m, z14.d
	mov	z14.d, z12.d
	mov	z2.d, z0.d
	fmul	z14.d, p0/m, z14.d, z3.d
	adrp	x8, .LCPI40_18
	fadd	z2.d, p0/m, z2.d, z14.d
	ldr	d15, [x8, :lo12:.LCPI40_18]
	fcmgt	p1.d, p0/z, z0.d, z13.d
	frinta	z13.d, p0/m, z12.d
	fmul	z12.d, p0/m, z12.d, z4.d
	mov	z16.d, z2.d
	adrp	x8, .LCPI40_10
	fadd	z16.d, p0/m, z16.d, z12.d
	mov	z3.d, z2.d
	fmad	z1.d, p0/m, z16.d, z5.d
	ldr	d5, [x8, :lo12:.LCPI40_10]
	mov	z4.d, z2.d
	fsub	z3.d, p0/m, z3.d, z0.d
	fsub	z4.d, p0/m, z4.d, z3.d
	fsub	z14.d, p0/m, z14.d, z3.d
	mov	z3.d, d15
	adrp	x8, .LCPI40_11
	cmpeq	p4.d, p0/z, z0.d, z3.d
	fsub	z0.d, p0/m, z0.d, z4.d
	fmad	z1.d, p0/m, z16.d, z6.d
	mov	z6.d, z16.d
	mov	z4.d, d5
	ldr	d5, [x8, :lo12:.LCPI40_11]
	fadd	z0.d, p0/m, z0.d, z14.d
	mov	z14.d, z16.d
	fsub	z6.d, p0/m, z6.d, z2.d
	adrp	x8, .LCPI40_12
	fmad	z1.d, p0/m, z16.d, z7.d
	fsub	z14.d, p0/m, z14.d, z6.d
	fsub	z12.d, p0/m, z12.d, z6.d
	ldr	d6, [x8, :lo12:.LCPI40_12]
	fmad	z1.d, p0/m, z16.d, z8.d
	fmad	z1.d, p0/m, z16.d, z11.d
	fmad	z1.d, p0/m, z16.d, z10.d
	mov	z5.d, d5
	fsub	z2.d, p0/m, z2.d, z14.d
	adrp	x8, .LCPI40_13
	fmad	z1.d, p0/m, z16.d, z4.d
	mov	z6.d, d6
	ldr	d7, [x8, :lo12:.LCPI40_13]
	fadd	z2.d, p0/m, z2.d, z12.d
	fadd	z0.d, p0/m, z0.d, z9.d
	fmad	z1.d, p0/m, z16.d, z5.d
	fadd	z2.d, p0/m, z2.d, z0.d
	mov	z0.d, z16.d
	fmad	z1.d, p0/m, z16.d, z6.d
	mov	z10.d, z16.d
	fmul	z0.d, p0/m, z0.d, z1.d
	mov	z6.d, z2.d
	fnmsb	z10.d, p0/m, z1.d, z0.d
	mov	z7.d, d7
	fmad	z6.d, p0/m, z1.d, z10.d
	mov	z10.d, z0.d
	mov	z4.d, z16.d
	fadd	z10.d, p0/m, z10.d, z7.d
	mov	z5.d, z16.d
	fmul	z4.d, p0/m, z4.d, z10.d
	mov	z1.d, z2.d
	fnmsb	z5.d, p0/m, z10.d, z4.d
	fmad	z1.d, p0/m, z10.d, z5.d
	mov	z5.d, z10.d
	fsub	z10.d, p0/m, z10.d, z0.d
	fsub	z5.d, p0/m, z5.d, z10.d
	fsub	z7.d, p0/m, z7.d, z10.d
	fsub	z0.d, p0/m, z0.d, z5.d
	mov	z5.d, z16.d
	fadd	z0.d, p0/m, z0.d, z7.d
	mov	z7.d, z16.d
	fadd	z0.d, p0/m, z0.d, z6.d
	mov	z6.d, z16.d
	fmul	z5.d, p0/m, z5.d, z5.d
	fadd	z7.d, p0/m, z7.d, z7.d
	fnmsb	z6.d, p0/m, z6.d, z5.d
	mov	z10.d, z16.d
	fmad	z7.d, p0/m, z2.d, z6.d
	mov	z6.d, z4.d
	fmad	z10.d, p0/m, z0.d, z1.d
	mov	z0.d, z5.d
	fadd	z6.d, p0/m, z6.d, #0.5
	mov	z1.d, z5.d
	fmul	z0.d, p0/m, z0.d, z6.d
	fnmsb	z1.d, p0/m, z6.d, z0.d
	fmad	z7.d, p0/m, z6.d, z1.d
	mov	z1.d, z6.d
	fsub	z6.d, p0/m, z6.d, z4.d
	fmov	z8.d, #0.50000000
	fsub	z1.d, p0/m, z1.d, z6.d
	fsub	z8.d, p0/m, z8.d, z6.d
	fsub	z4.d, p0/m, z4.d, z1.d
	fadd	z4.d, p0/m, z4.d, z8.d
	orr	w8, wzr, #0x3ff
	fadd	z4.d, p0/m, z4.d, z10.d
	fcvtzs	z10.s, p0/m, z13.d
	mov	z8.s, w8
	fmad	z5.d, p0/m, z4.d, z7.d
	mov	z7.d, z10.d
	mov	z4.d, z8.d
	asr	z7.s, p0/m, z7.s, #1
	fmov	z1.d, #1.00000000
	add	z4.s, p0/m, z4.s, z7.s
	sub	z10.s, p0/m, z10.s, z7.s
	mov	z7.d, z16.d
	mov	z6.d, z1.d
	fadd	z7.d, p0/m, z7.d, z0.d
	fadd	z6.d, p0/m, z6.d, z7.d
	fsub	z1.d, p0/m, z1.d, z6.d
	add	z8.s, p0/m, z8.s, z10.s
	mov	z10.d, z7.d
	fadd	z1.d, p0/m, z1.d, z7.d
	fsub	z7.d, p0/m, z7.d, z16.d
	fsub	z10.d, p0/m, z10.d, z7.d
	fsub	z0.d, p0/m, z0.d, z7.d
	fsub	z16.d, p0/m, z16.d, z10.d
	lsl	z4.d, p0/m, z4.d, #32
	fadd	z16.d, p0/m, z16.d, z0.d
	fadd	z2.d, p0/m, z2.d, z5.d
	lsl	z4.s, p0/m, z4.s, #20
	lsl	z8.d, p0/m, z8.d, #32
	fadd	z16.d, p0/m, z16.d, z2.d
	lsl	z8.s, p0/m, z8.s, #20
	fmul	z6.d, p0/m, z6.d, z4.d
	fadd	z1.d, p0/m, z1.d, z16.d
	fmul	z6.d, p0/m, z6.d, z8.d
	fmul	z1.d, p0/m, z1.d, z4.d
	mov	z6.d, p3/m, z9.d
	fmul	z1.d, p0/m, z1.d, z8.d
	sel	z0.d, p3, z9.d, z1.d
	fmov	z1.d, #-1.00000000
	mov	z4.d, z6.d
	fadd	z4.d, p0/m, z4.d, z1.d
	mov	z7.d, z4.d
	adrp	x8, .LCPI40_16
	mov	z8.d, z4.d
	fsub	z7.d, p0/m, z7.d, z6.d
	mov	z2.d, z1.d
	ldr	d5, [x8, :lo12:.LCPI40_16]
	fsub	z8.d, p0/m, z8.d, z7.d
	fsub	z2.d, p0/m, z2.d, z7.d
	fsub	z6.d, p0/m, z6.d, z8.d
	fadd	z6.d, p0/m, z6.d, z2.d
	fadd	z6.d, p0/m, z6.d, z0.d
	fadd	z4.d, p0/m, z4.d, z6.d
	mov	z0.d, d5
	sel	z0.d, p1, z0.d, z4.d
	mov	z0.d, p2/m, z1.d
	mov	z0.d, p4/m, z3.d
	ldr	p4, [sp, #7, mul vl]
	ldr	z8, [sp, #9, mul vl]
	ldr	z9, [sp, #8, mul vl]
	ldr	z10, [sp, #7, mul vl]
	ldr	z11, [sp, #6, mul vl]
	ldr	z12, [sp, #5, mul vl]
	ldr	z13, [sp, #4, mul vl]
	ldr	z14, [sp, #3, mul vl]
	ldr	z15, [sp, #2, mul vl]
	ldr	z16, [sp, #1, mul vl]
	addvl	sp, sp, #10
	ret
.Lfunc_end40:
	.size	xexpm1, .Lfunc_end40-xexpm1
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3               // -- Begin function xlog10
.LCPI41_0:
	.xword	4503599627370496        // double 2.2250738585072014E-308
.LCPI41_1:
	.xword	4895412794951729152     // double 1.8446744073709552E+19
.LCPI41_2:
	.xword	4608683618675807573     // double 1.3333333333333333
.LCPI41_3:
	.xword	4589438757088088466     // double 0.066257227828208337
.LCPI41_4:
	.xword	4589458935402632342     // double 0.066537258195767585
.LCPI41_5:
	.xword	4590355605255183688     // double 0.078981052143139441
.LCPI41_6:
	.xword	4591618666663583604     // double 0.096509550357152751
.LCPI41_7:
	.xword	4593605625319880737     // double 0.1240841409721445
.LCPI41_8:
	.xword	4595426863383944072     // double 0.17371779274546051
.LCPI41_9:
	.xword	4598887322496222576     // double 0.28952965460219726
.LCPI41_10:
	.xword	4599094494223104511     // double 0.3010299956639812
.LCPI41_11:
	.xword	-4879126701321945823    // double -2.8037281277851704E-18
.LCPI41_12:
	.xword	4605998773412750606     // double 0.86858896380650363
.LCPI41_13:
	.xword	4353392173292843919     // double 1.1430059694096389E-17
.LCPI41_14:
	.xword	9218868437227405312     // double +Inf
.LCPI41_15:
	.xword	9221120237041090560     // double NaN
.LCPI41_16:
	.xword	-4503599627370496       // double -Inf
	.text
	.globl	xlog10
	.p2align	2
	.type	xlog10,@function
xlog10:                                 // @xlog10
	.cfi_startproc
// BB#0:
	addvl	sp, sp, #-4
	str	z8, [sp, #3, mul vl]
	str	z9, [sp, #2, mul vl]
	str	z10, [sp, #1, mul vl]
	str	z11, [sp]
	addvl	sp, sp, #-1
	str	p4, [sp, #7, mul vl]
.Lcfi352:                               // cfa = SP + 0 + VG * 40
	.cfi_escape 0x0f, 0x0d, 0x11, 0x28, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi353:                               // cfi(Z8) = SP + 0 + VG * 32
	.cfi_escape 0x10, 0x68, 0x0d, 0x11, 0x20, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi354:                               // cfi(Z9) = SP + 0 + VG * 24
	.cfi_escape 0x10, 0x69, 0x0d, 0x11, 0x18, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi355:                               // cfi(Z10) = SP + 0 + VG * 16
	.cfi_escape 0x10, 0x6a, 0x0d, 0x11, 0x10, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi356:                               // cfi(Z11) = SP + 0 + VG * 8
	.cfi_escape 0x10, 0x6b, 0x0d, 0x11, 0x08, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi357:                               // cfi(P4) = SP + 0 + VG * 7
	.cfi_escape 0x10, 0x34, 0x0d, 0x11, 0x07, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
	adrp	x8, .LCPI41_0
	ldr	d1, [x8, :lo12:.LCPI41_0]
	adrp	x8, .LCPI41_1
	ldr	d9, [x8, :lo12:.LCPI41_1]
	adrp	x8, .LCPI41_2
	ldr	d5, [x8, :lo12:.LCPI41_2]
	orr	w8, wzr, #0x7ff
	mov	z3.s, w8
	orr	w8, wzr, #0x3ff
	mov	z8.s, w8
	adrp	x8, .LCPI41_10
	mov	z4.d, d1
	mov	z10.d, d9
	ldr	d9, [x8, :lo12:.LCPI41_10]
	adrp	x8, .LCPI41_14
	ldr	d11, [x8, :lo12:.LCPI41_14]
	ptrue	p0.b
	mov	z2.d, z0.d
	fcmgt	p4.d, p0/z, z4.d, z0.d
	fmul	z2.d, p0/m, z2.d, z10.d
	sel	z2.d, p4, z2.d, z0.d
	mov	z5.d, d5
	mov	z0.d, d11
	fcmlt	p2.d, p0/z, z2.d, #0.0
	fcmne	p3.d, p0/z, z2.d, z2.d
	mov	z4.d, z2.d
	fcmeq	p1.d, p0/z, z2.d, z0.d
	orr	p2.b, p0/z, p2.b, p3.b
	fcmeq	p3.d, p0/z, z2.d, #0.0
	fmul	z2.d, p0/m, z2.d, z5.d
	lsr	z2.d, p0/m, z2.d, #32
	lsr	z2.s, p0/m, z2.s, #20
	and	z2.s, p0/m, z2.s, z3.s
	sub	z2.s, p0/m, z2.s, z8.s
	mov	z6.s, #64               // =0x40
	mov	z5.d, z2.d
	sub	z5.s, p0/m, z5.s, z6.s
	adrp	x8, .LCPI41_11
	sel	z5.s, p4, z5.s, z2.s
	neg	z2.s, p0/m, z2.s
	ldr	d3, [x8, :lo12:.LCPI41_11]
	lsl	z2.d, p0/m, z2.d, #32
	mov	z9.d, d9
	lsl	z2.s, p0/m, z2.s, #20
	fmov	z7.d, #1.00000000
	mov	z10.d, z9.d
	add	z4.s, p0/m, z4.s, z2.s
	scvtf	z2.d, p0/m, z5.s
	mov	z8.d, z7.d
	fmul	z10.d, p0/m, z10.d, z2.d
	mov	z3.d, d3
	fadd	z8.d, p0/m, z8.d, z4.d
	fnmsb	z9.d, p0/m, z2.d, z10.d
	fmov	z1.d, #-1.00000000
	fmad	z3.d, p0/m, z2.d, z9.d
	mov	z2.d, z8.d
	mov	z6.d, z1.d
	mov	z9.d, z8.d
	fsub	z2.d, p0/m, z2.d, #1.0
	fadd	z6.d, p0/m, z6.d, z4.d
	mov	z5.d, z4.d
	fsub	z9.d, p0/m, z9.d, z2.d
	fsub	z4.d, p0/m, z4.d, z2.d
	mov	z2.d, z8.d
	fdivr	z2.d, p0/m, z2.d, z7.d
	fmsb	z8.d, p0/m, z2.d, z7.d
	fsub	z7.d, p0/m, z7.d, z9.d
	mov	z9.d, z6.d
	fmul	z9.d, p0/m, z9.d, z2.d
	fadd	z7.d, p0/m, z7.d, z4.d
	mov	z4.d, z2.d
	mov	z11.d, z6.d
	fnmsb	z4.d, p0/m, z6.d, z9.d
	fsub	z6.d, p0/m, z6.d, z1.d
	adrp	x8, .LCPI41_3
	fsub	z11.d, p0/m, z11.d, z6.d
	fsub	z5.d, p0/m, z5.d, z6.d
	ldr	d6, [x8, :lo12:.LCPI41_3]
	adrp	x8, .LCPI41_12
	fmsb	z7.d, p0/m, z2.d, z8.d
	ldr	d8, [x8, :lo12:.LCPI41_12]
	fsub	z1.d, p0/m, z1.d, z11.d
	adrp	x8, .LCPI41_4
	fadd	z1.d, p0/m, z1.d, z5.d
	mov	z5.d, d6
	ldr	d6, [x8, :lo12:.LCPI41_4]
	fmad	z1.d, p0/m, z2.d, z4.d
	mov	z2.d, d8
	mov	z8.d, z9.d
	fmad	z8.d, p0/m, z7.d, z1.d
	mov	z1.d, z9.d
	adrp	x8, .LCPI41_5
	mov	z7.d, z9.d
	fmul	z1.d, p0/m, z1.d, z2.d
	ldr	d4, [x8, :lo12:.LCPI41_5]
	adrp	x8, .LCPI41_6
	fnmsb	z7.d, p0/m, z2.d, z1.d
	fmad	z8.d, p0/m, z2.d, z7.d
	mov	z2.d, d6
	ldr	d6, [x8, :lo12:.LCPI41_6]
	mov	z7.d, z9.d
	fmul	z7.d, p0/m, z7.d, z7.d
	adrp	x8, .LCPI41_7
	fmad	z2.d, p0/m, z7.d, z5.d
	mov	z4.d, d4
	ldr	d5, [x8, :lo12:.LCPI41_7]
	fmad	z2.d, p0/m, z7.d, z4.d
	mov	z4.d, d6
	adrp	x8, .LCPI41_8
	fmad	z2.d, p0/m, z7.d, z4.d
	mov	z4.d, z10.d
	ldr	d6, [x8, :lo12:.LCPI41_8]
	fadd	z4.d, p0/m, z4.d, z1.d
	adrp	x8, .LCPI41_9
	fsub	z10.d, p0/m, z10.d, z4.d
	fadd	z10.d, p0/m, z10.d, z1.d
	mov	z1.d, d5
	ldr	d5, [x8, :lo12:.LCPI41_9]
	adrp	x8, .LCPI41_13
	fmad	z2.d, p0/m, z7.d, z1.d
	mov	z1.d, d6
	ldr	d6, [x8, :lo12:.LCPI41_13]
	fadd	z10.d, p0/m, z10.d, z3.d
	mov	z3.d, d5
	fmad	z2.d, p0/m, z7.d, z1.d
	adrp	x8, .LCPI41_15
	fmad	z2.d, p0/m, z7.d, z3.d
	fmul	z7.d, p0/m, z7.d, z9.d
	ldr	d5, [x8, :lo12:.LCPI41_15]
	mov	z1.d, d6
	mov	z3.d, z4.d
	fmul	z7.d, p0/m, z7.d, z2.d
	adrp	x8, .LCPI41_16
	fmad	z9.d, p0/m, z1.d, z8.d
	fadd	z3.d, p0/m, z3.d, z7.d
	ldr	d1, [x8, :lo12:.LCPI41_16]
	fsub	z4.d, p0/m, z4.d, z3.d
	fadd	z10.d, p0/m, z10.d, z9.d
	fadd	z4.d, p0/m, z4.d, z7.d
	fadd	z4.d, p0/m, z4.d, z10.d
	fadd	z3.d, p0/m, z3.d, z4.d
	mov	z2.d, d5
	mov	z1.d, d1
	ldr	p4, [sp, #7, mul vl]
	ldr	z8, [sp, #4, mul vl]
	ldr	z9, [sp, #3, mul vl]
	ldr	z10, [sp, #2, mul vl]
	ldr	z11, [sp, #1, mul vl]
	sel	z0.d, p1, z0.d, z3.d
	mov	z0.d, p2/m, z2.d
	mov	z0.d, p3/m, z1.d
	addvl	sp, sp, #5
	ret
.Lfunc_end41:
	.size	xlog10, .Lfunc_end41-xlog10
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3               // -- Begin function xlog2
.LCPI42_0:
	.xword	4503599627370496        // double 2.2250738585072014E-308
.LCPI42_1:
	.xword	4895412794951729152     // double 1.8446744073709552E+19
.LCPI42_2:
	.xword	4608683618675807573     // double 1.3333333333333333
.LCPI42_3:
	.xword	4597097125143662825     // double 0.22007686931522777
.LCPI42_4:
	.xword	4597137380325030825     // double 0.22119417504560815
.LCPI42_5:
	.xword	4598398072169919617     // double 0.26237080574885147
.LCPI42_6:
	.xword	4599446995507917533     // double 0.32059774779444955
.LCPI42_7:
	.xword	4601097129665151572     // double 0.41219859454853247
.LCPI42_8:
	.xword	4603373076223618537     // double 0.5770780162997059
.LCPI42_9:
	.xword	4606838314010019762     // double 0.96179669392608091
.LCPI42_10:
	.xword	4613679739648574206     // double 2.8853900817779268
.LCPI42_11:
	.xword	4349331386569309361     // double 6.0561604995516738E-18
.LCPI42_12:
	.xword	9218868437227405312     // double +Inf
.LCPI42_13:
	.xword	9221120237041090560     // double NaN
.LCPI42_14:
	.xword	-4503599627370496       // double -Inf
	.text
	.globl	xlog2
	.p2align	2
	.type	xlog2,@function
xlog2:                                  // @xlog2
	.cfi_startproc
// BB#0:
	addvl	sp, sp, #-4
	str	z8, [sp, #3, mul vl]
	str	z9, [sp, #2, mul vl]
	str	z10, [sp, #1, mul vl]
	str	z11, [sp]
	addvl	sp, sp, #-1
	str	p4, [sp, #7, mul vl]
.Lcfi358:                               // cfa = SP + 0 + VG * 40
	.cfi_escape 0x0f, 0x0d, 0x11, 0x28, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi359:                               // cfi(Z8) = SP + 0 + VG * 32
	.cfi_escape 0x10, 0x68, 0x0d, 0x11, 0x20, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi360:                               // cfi(Z9) = SP + 0 + VG * 24
	.cfi_escape 0x10, 0x69, 0x0d, 0x11, 0x18, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi361:                               // cfi(Z10) = SP + 0 + VG * 16
	.cfi_escape 0x10, 0x6a, 0x0d, 0x11, 0x10, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi362:                               // cfi(Z11) = SP + 0 + VG * 8
	.cfi_escape 0x10, 0x6b, 0x0d, 0x11, 0x08, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi363:                               // cfi(P4) = SP + 0 + VG * 7
	.cfi_escape 0x10, 0x34, 0x0d, 0x11, 0x07, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
	adrp	x8, .LCPI42_0
	ldr	d1, [x8, :lo12:.LCPI42_0]
	adrp	x8, .LCPI42_1
	ldr	d4, [x8, :lo12:.LCPI42_1]
	adrp	x8, .LCPI42_2
	ldr	d5, [x8, :lo12:.LCPI42_2]
	orr	w8, wzr, #0x7ff
	mov	z3.s, w8
	orr	w8, wzr, #0x3ff
	ptrue	p0.b
	mov	z6.d, d1
	mov	z9.s, w8
	adrp	x8, .LCPI42_12
	fcmgt	p4.d, p0/z, z6.d, z0.d
	ldr	d6, [x8, :lo12:.LCPI42_12]
	mov	z2.d, z0.d
	mov	z4.d, d4
	fmul	z2.d, p0/m, z2.d, z4.d
	mov	z0.d, p4/m, z2.d
	mov	z4.d, d5
	mov	z2.d, d6
	fcmlt	p2.d, p0/z, z0.d, #0.0
	fcmne	p3.d, p0/z, z0.d, z0.d
	mov	z5.d, z0.d
	fcmeq	p1.d, p0/z, z0.d, z2.d
	orr	p2.b, p0/z, p2.b, p3.b
	fcmeq	p3.d, p0/z, z0.d, #0.0
	fmul	z0.d, p0/m, z0.d, z4.d
	lsr	z0.d, p0/m, z0.d, #32
	lsr	z0.s, p0/m, z0.s, #20
	and	z0.s, p0/m, z0.s, z3.s
	sub	z0.s, p0/m, z0.s, z9.s
	neg	z3.s, p0/m, z0.s
	lsl	z3.d, p0/m, z3.d, #32
	fmov	z8.d, #1.00000000
	lsl	z3.s, p0/m, z3.s, #20
	mov	z11.d, z8.d
	add	z5.s, p0/m, z5.s, z3.s
	fadd	z11.d, p0/m, z11.d, z5.d
	mov	z7.s, #64               // =0x40
	fmov	z1.d, #-1.00000000
	mov	z4.d, z0.d
	mov	z6.d, z11.d
	mov	z10.d, z1.d
	sub	z4.s, p0/m, z4.s, z7.s
	mov	z7.d, z11.d
	fsub	z6.d, p0/m, z6.d, #1.0
	fadd	z10.d, p0/m, z10.d, z5.d
	mov	z3.d, z5.d
	fsub	z7.d, p0/m, z7.d, z6.d
	fsub	z5.d, p0/m, z5.d, z6.d
	mov	z6.d, z11.d
	fdivr	z6.d, p0/m, z6.d, z8.d
	fmsb	z11.d, p0/m, z6.d, z8.d
	fsub	z8.d, p0/m, z8.d, z7.d
	mov	z7.d, z10.d
	fmul	z7.d, p0/m, z7.d, z6.d
	fadd	z8.d, p0/m, z8.d, z5.d
	mov	z5.d, z6.d
	adrp	x8, .LCPI42_3
	mov	z0.s, p4/m, z4.s
	mov	z4.d, z10.d
	fnmsb	z5.d, p0/m, z10.d, z7.d
	fsub	z10.d, p0/m, z10.d, z1.d
	ldr	d9, [x8, :lo12:.LCPI42_3]
	adrp	x8, .LCPI42_4
	fsub	z4.d, p0/m, z4.d, z10.d
	fsub	z3.d, p0/m, z3.d, z10.d
	ldr	d10, [x8, :lo12:.LCPI42_4]
	adrp	x8, .LCPI42_5
	fsub	z1.d, p0/m, z1.d, z4.d
	ldr	d4, [x8, :lo12:.LCPI42_5]
	adrp	x8, .LCPI42_10
	fadd	z1.d, p0/m, z1.d, z3.d
	ldr	d3, [x8, :lo12:.LCPI42_10]
	fmsb	z8.d, p0/m, z6.d, z11.d
	fmad	z1.d, p0/m, z6.d, z5.d
	mov	z6.d, z7.d
	mov	z9.d, d9
	mov	z10.d, d10
	mov	z4.d, d4
	mov	z3.d, d3
	fmad	z6.d, p0/m, z8.d, z1.d
	mov	z1.d, z7.d
	mov	z8.d, z7.d
	fmul	z1.d, p0/m, z1.d, z3.d
	adrp	x8, .LCPI42_6
	fnmsb	z8.d, p0/m, z3.d, z1.d
	ldr	d5, [x8, :lo12:.LCPI42_6]
	adrp	x8, .LCPI42_7
	fmad	z6.d, p0/m, z3.d, z8.d
	mov	z8.d, z7.d
	ldr	d3, [x8, :lo12:.LCPI42_7]
	fmul	z8.d, p0/m, z8.d, z8.d
	adrp	x8, .LCPI42_8
	fmad	z10.d, p0/m, z8.d, z9.d
	scvtf	z0.d, p0/m, z0.s
	ldr	d9, [x8, :lo12:.LCPI42_8]
	fmad	z10.d, p0/m, z8.d, z4.d
	mov	z4.d, z0.d
	mov	z5.d, d5
	fadd	z4.d, p0/m, z4.d, z1.d
	mov	z3.d, d3
	fmad	z10.d, p0/m, z8.d, z5.d
	mov	z5.d, z4.d
	fmad	z10.d, p0/m, z8.d, z3.d
	mov	z3.d, z4.d
	fsub	z5.d, p0/m, z5.d, z0.d
	fsub	z3.d, p0/m, z3.d, z5.d
	fsub	z1.d, p0/m, z1.d, z5.d
	adrp	x8, .LCPI42_9
	mov	z5.d, d9
	fmad	z10.d, p0/m, z8.d, z5.d
	ldr	d5, [x8, :lo12:.LCPI42_9]
	adrp	x8, .LCPI42_11
	ldr	d9, [x8, :lo12:.LCPI42_11]
	fsub	z0.d, p0/m, z0.d, z3.d
	mov	z3.d, d5
	fmad	z10.d, p0/m, z8.d, z3.d
	fmul	z8.d, p0/m, z8.d, z7.d
	fadd	z0.d, p0/m, z0.d, z1.d
	mov	z1.d, z4.d
	fmul	z8.d, p0/m, z8.d, z10.d
	mov	z3.d, d9
	fadd	z1.d, p0/m, z1.d, z8.d
	fmad	z7.d, p0/m, z3.d, z6.d
	mov	z3.d, z1.d
	mov	z6.d, z1.d
	fsub	z3.d, p0/m, z3.d, z4.d
	fsub	z6.d, p0/m, z6.d, z3.d
	adrp	x8, .LCPI42_13
	fsub	z8.d, p0/m, z8.d, z3.d
	fsub	z4.d, p0/m, z4.d, z6.d
	ldr	d5, [x8, :lo12:.LCPI42_13]
	fadd	z0.d, p0/m, z0.d, z7.d
	fadd	z4.d, p0/m, z4.d, z8.d
	adrp	x8, .LCPI42_14
	fadd	z4.d, p0/m, z4.d, z0.d
	ldr	d0, [x8, :lo12:.LCPI42_14]
	fadd	z1.d, p0/m, z1.d, z4.d
	mov	z3.d, d5
	mov	z1.d, p1/m, z2.d
	mov	z0.d, d0
	ldr	p4, [sp, #7, mul vl]
	ldr	z8, [sp, #4, mul vl]
	ldr	z9, [sp, #3, mul vl]
	ldr	z10, [sp, #2, mul vl]
	ldr	z11, [sp, #1, mul vl]
	mov	z1.d, p2/m, z3.d
	sel	z0.d, p3, z0.d, z1.d
	addvl	sp, sp, #5
	ret
.Lfunc_end42:
	.size	xlog2, .Lfunc_end42-xlog2
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3               // -- Begin function xlog1p
.LCPI43_0:
	.xword	4503599627370496        // double 2.2250738585072014E-308
.LCPI43_1:
	.xword	4895412794951729152     // double 1.8446744073709552E+19
.LCPI43_2:
	.xword	4608683618675807573     // double 1.3333333333333333
.LCPI43_3:
	.xword	4604418534313441775     // double 0.69314718055994529
.LCPI43_4:
	.xword	4358002977218854975     // double 2.3190468138462996E-17
.LCPI43_5:
	.xword	4594664678231019140     // double 0.15256290510034287
.LCPI43_6:
	.xword	4594687909374154366     // double 0.15320769885027014
.LCPI43_7:
	.xword	4595720238692065333     // double 0.1818605932937786
.LCPI43_8:
	.xword	4597174391877324174     // double 0.222221451983938
.LCPI43_9:
	.xword	4598818591056896581     // double 0.28571429327942993
.LCPI43_10:
	.xword	4600877379321041642     // double 0.3999999999635252
.LCPI43_11:
	.xword	4604180019048437678     // double 0.66666666666673335
.LCPI43_12:
	.xword	9199863512903218227     // double 9.9999999999999999E+306
.LCPI43_13:
	.xword	9218868437227405312     // double +Inf
.LCPI43_14:
	.xword	9221120237041090560     // double NaN
.LCPI43_15:
	.xword	-4503599627370496       // double -Inf
.LCPI43_16:
	.xword	-9223372036854775808    // double -0
	.text
	.globl	xlog1p
	.p2align	2
	.type	xlog1p,@function
xlog1p:                                 // @xlog1p
	.cfi_startproc
// BB#0:
	addvl	sp, sp, #-4
	str	z8, [sp, #3, mul vl]
	str	z9, [sp, #2, mul vl]
	str	z10, [sp, #1, mul vl]
	str	z11, [sp]
	addvl	sp, sp, #-1
	str	p4, [sp, #7, mul vl]
	str	p5, [sp, #6, mul vl]
.Lcfi364:                               // cfa = SP + 0 + VG * 40
	.cfi_escape 0x0f, 0x0d, 0x11, 0x28, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi365:                               // cfi(Z8) = SP + 0 + VG * 32
	.cfi_escape 0x10, 0x68, 0x0d, 0x11, 0x20, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi366:                               // cfi(Z9) = SP + 0 + VG * 24
	.cfi_escape 0x10, 0x69, 0x0d, 0x11, 0x18, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi367:                               // cfi(Z10) = SP + 0 + VG * 16
	.cfi_escape 0x10, 0x6a, 0x0d, 0x11, 0x10, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi368:                               // cfi(Z11) = SP + 0 + VG * 8
	.cfi_escape 0x10, 0x6b, 0x0d, 0x11, 0x08, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi369:                               // cfi(P4) = SP + 0 + VG * 7
	.cfi_escape 0x10, 0x34, 0x0d, 0x11, 0x07, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi370:                               // cfi(P5) = SP + 0 + VG * 6
	.cfi_escape 0x10, 0x35, 0x0d, 0x11, 0x06, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
	adrp	x8, .LCPI43_0
	ldr	d1, [x8, :lo12:.LCPI43_0]
	adrp	x8, .LCPI43_1
	ldr	d5, [x8, :lo12:.LCPI43_1]
	adrp	x8, .LCPI43_2
	ldr	d3, [x8, :lo12:.LCPI43_2]
	orr	w8, wzr, #0x7ff
	mov	z4.s, w8
	orr	w8, wzr, #0x3ff
	mov	z6.s, w8
	adrp	x8, .LCPI43_12
	ldr	d8, [x8, :lo12:.LCPI43_12]
	adrp	x8, .LCPI43_16
	ldr	d9, [x8, :lo12:.LCPI43_16]
	ptrue	p0.b
	fmov	z7.d, #-1.00000000
	mov	z1.d, d1
	mov	z5.d, d5
	fcmgt	p2.d, p0/z, z7.d, z0.d
	fcmne	p3.d, p0/z, z0.d, z0.d
	mov	z3.d, d3
	fcmeq	p1.d, p0/z, z0.d, z7.d
	mov	z7.d, d8
	mov	z8.d, d9
	mov	z2.d, z0.d
	orr	p2.b, p0/z, p2.b, p3.b
	fcmgt	p4.d, p0/z, z0.d, z7.d
	cmpeq	p3.d, p0/z, z0.d, z8.d
	fadd	z0.d, p0/m, z0.d, #1.0
	fcmgt	p5.d, p0/z, z1.d, z0.d
	mov	z1.d, z0.d
	fmul	z1.d, p0/m, z1.d, z5.d
	mov	z0.d, p5/m, z1.d
	fmul	z0.d, p0/m, z0.d, z3.d
	lsr	z0.d, p0/m, z0.d, #32
	lsr	z0.s, p0/m, z0.s, #20
	and	z0.s, p0/m, z0.s, z4.s
	sub	z0.s, p0/m, z0.s, z6.s
	mov	z1.s, #64               // =0x40
	mov	z3.d, z0.d
	sub	z3.s, p0/m, z3.s, z1.s
	sel	z1.s, p5, z3.s, z0.s
	adrp	x8, .LCPI43_3
	neg	z0.s, p0/m, z0.s
	fmov	z3.d, #1.00000000
	ldr	d4, [x8, :lo12:.LCPI43_3]
	lsl	z0.d, p0/m, z0.d, #32
	mov	z10.d, z3.d
	lsl	z0.s, p0/m, z0.s, #20
	adrp	x8, .LCPI43_4
	add	z10.s, p0/m, z10.s, z0.s
	ldr	d7, [x8, :lo12:.LCPI43_4]
	mov	z0.d, z10.d
	mov	z4.d, d4
	fsub	z0.d, p0/m, z0.d, #1.0
	fmov	z5.d, #2.00000000
	fmad	z2.d, p0/m, z10.d, z0.d
	mov	z10.d, z4.d
	scvtf	z1.d, p0/m, z1.s
	adrp	x8, .LCPI43_5
	mov	z0.d, z5.d
	fmul	z10.d, p0/m, z10.d, z1.d
	ldr	d9, [x8, :lo12:.LCPI43_5]
	adrp	x8, .LCPI43_6
	mov	z7.d, d7
	fnmsb	z4.d, p0/m, z1.d, z10.d
	fadd	z0.d, p0/m, z0.d, z2.d
	ldr	d11, [x8, :lo12:.LCPI43_6]
	fmad	z7.d, p0/m, z1.d, z4.d
	mov	z4.d, z0.d
	mov	z1.d, z2.d
	fdivr	z4.d, p0/m, z4.d, z3.d
	adrp	x8, .LCPI43_7
	fsub	z5.d, p0/m, z5.d, z0.d
	fmul	z1.d, p0/m, z1.d, z4.d
	fmsb	z0.d, p0/m, z4.d, z3.d
	mov	z3.d, z4.d
	fadd	z5.d, p0/m, z5.d, z2.d
	fnmsb	z3.d, p0/m, z2.d, z1.d
	mov	z2.d, d9
	ldr	d9, [x8, :lo12:.LCPI43_7]
	adrp	x8, .LCPI43_8
	fmsb	z5.d, p0/m, z4.d, z0.d
	mov	z0.d, d11
	ldr	d11, [x8, :lo12:.LCPI43_8]
	mov	z6.d, #0                // =0x0
	adrp	x8, .LCPI43_9
	fmad	z6.d, p0/m, z4.d, z3.d
	ldr	d4, [x8, :lo12:.LCPI43_9]
	mov	z3.d, d9
	mov	z9.d, z1.d
	adrp	x8, .LCPI43_10
	fmad	z9.d, p0/m, z5.d, z6.d
	mov	z5.d, d11
	mov	z11.d, z1.d
	ldr	d6, [x8, :lo12:.LCPI43_10]
	adrp	x8, .LCPI43_11
	fmul	z11.d, p0/m, z11.d, z11.d
	fmad	z0.d, p0/m, z11.d, z2.d
	mov	z2.d, d4
	ldr	d4, [x8, :lo12:.LCPI43_11]
	fmad	z0.d, p0/m, z11.d, z3.d
	fmad	z0.d, p0/m, z11.d, z5.d
	mov	z3.d, d6
	fmad	z0.d, p0/m, z11.d, z2.d
	mov	z4.d, d4
	fmad	z0.d, p0/m, z11.d, z3.d
	mov	z2.d, z10.d
	fmad	z0.d, p0/m, z11.d, z4.d
	fmul	z11.d, p0/m, z11.d, z1.d
	fmul	z1.d, p0/m, z1.d, #2.0
	fadd	z2.d, p0/m, z2.d, z1.d
	fmul	z11.d, p0/m, z11.d, z0.d
	fsub	z10.d, p0/m, z10.d, z2.d
	mov	z0.d, z2.d
	fadd	z10.d, p0/m, z10.d, z1.d
	fadd	z0.d, p0/m, z0.d, z11.d
	fmul	z9.d, p0/m, z9.d, #2.0
	fadd	z10.d, p0/m, z10.d, z7.d
	fsub	z2.d, p0/m, z2.d, z0.d
	fadd	z10.d, p0/m, z10.d, z9.d
	fadd	z2.d, p0/m, z2.d, z11.d
	adrp	x8, .LCPI43_13
	fadd	z2.d, p0/m, z2.d, z10.d
	ldr	d1, [x8, :lo12:.LCPI43_13]
	adrp	x8, .LCPI43_14
	fadd	z0.d, p0/m, z0.d, z2.d
	ldr	d2, [x8, :lo12:.LCPI43_14]
	adrp	x8, .LCPI43_15
	ldr	d3, [x8, :lo12:.LCPI43_15]
	mov	z1.d, d1
	mov	z0.d, p4/m, z1.d
	mov	z1.d, d2
	mov	z0.d, p2/m, z1.d
	mov	z1.d, d3
	mov	z0.d, p1/m, z1.d
	mov	z0.d, p3/m, z8.d
	ldr	p4, [sp, #7, mul vl]
	ldr	p5, [sp, #6, mul vl]
	ldr	z8, [sp, #4, mul vl]
	ldr	z9, [sp, #3, mul vl]
	ldr	z10, [sp, #2, mul vl]
	ldr	z11, [sp, #1, mul vl]
	addvl	sp, sp, #5
	ret
.Lfunc_end43:
	.size	xlog1p, .Lfunc_end43-xlog1p
	.cfi_endproc
                                        // -- End function
	.globl	xfabs                   // -- Begin function xfabs
	.p2align	2
	.type	xfabs,@function
xfabs:                                  // @xfabs
	.cfi_startproc
// BB#0:
.Lcfi371:
	.cfi_def_cfa_offset 0
	ptrue	p0.b
	fabs	z0.d, p0/m, z0.d
	ret
.Lfunc_end44:
	.size	xfabs, .Lfunc_end44-xfabs
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3               // -- Begin function xcopysign
.LCPI45_0:
	.xword	-9223372036854775808    // double -0
	.text
	.globl	xcopysign
	.p2align	2
	.type	xcopysign,@function
xcopysign:                              // @xcopysign
	.cfi_startproc
// BB#0:
.Lcfi372:
	.cfi_def_cfa_offset 0
	adrp	x8, .LCPI45_0
	ldr	d2, [x8, :lo12:.LCPI45_0]
	ptrue	p0.b
	mov	z2.d, d2
	bic	z0.s, p0/m, z0.s, z2.s
	and	z2.s, p0/m, z2.s, z1.s
	eor	z0.s, p0/m, z0.s, z2.s
	ret
.Lfunc_end45:
	.size	xcopysign, .Lfunc_end45-xcopysign
	.cfi_endproc
                                        // -- End function
	.globl	xfmax                   // -- Begin function xfmax
	.p2align	2
	.type	xfmax,@function
xfmax:                                  // @xfmax
	.cfi_startproc
// BB#0:
.Lcfi373:
	.cfi_def_cfa_offset 0
	ptrue	p0.b
	fcmne	p1.d, p0/z, z1.d, z1.d
	fcmgt	p0.d, p0/z, z0.d, z1.d
	ptrue	p2.d
	orr	p0.b, p2/z, p1.b, p0.b
	sel	z0.d, p0, z0.d, z1.d
	ret
.Lfunc_end46:
	.size	xfmax, .Lfunc_end46-xfmax
	.cfi_endproc
                                        // -- End function
	.globl	xfmin                   // -- Begin function xfmin
	.p2align	2
	.type	xfmin,@function
xfmin:                                  // @xfmin
	.cfi_startproc
// BB#0:
.Lcfi374:
	.cfi_def_cfa_offset 0
	ptrue	p0.b
	fcmne	p1.d, p0/z, z1.d, z1.d
	fcmgt	p0.d, p0/z, z1.d, z0.d
	ptrue	p2.d
	orr	p0.b, p2/z, p1.b, p0.b
	sel	z0.d, p0, z0.d, z1.d
	ret
.Lfunc_end47:
	.size	xfmin, .Lfunc_end47-xfmin
	.cfi_endproc
                                        // -- End function
	.globl	xfdim                   // -- Begin function xfdim
	.p2align	2
	.type	xfdim,@function
xfdim:                                  // @xfdim
	.cfi_startproc
// BB#0:
.Lcfi375:
	.cfi_def_cfa_offset 0
	ptrue	p0.b
	fcmeq	p1.d, p0/z, z0.d, z1.d
	fsub	z0.d, p0/m, z0.d, z1.d
	fcmlt	p2.d, p0/z, z0.d, #0.0
	mov	z1.d, #0                // =0x0
	orr	p0.b, p0/z, p2.b, p1.b
	mov	z0.d, p0/m, z1.d
	ret
.Lfunc_end48:
	.size	xfdim, .Lfunc_end48-xfdim
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3               // -- Begin function xtrunc
.LCPI49_0:
	.xword	4467570830351532032     // double 4.6566128730773926E-10
.LCPI49_1:
	.xword	4746794007248502784     // double 2147483648
.LCPI49_2:
	.xword	9218868437227405312     // double +Inf
.LCPI49_3:
	.xword	4841369599423283200     // double 4503599627370496
.LCPI49_4:
	.xword	-9223372036854775808    // double -0
	.text
	.globl	xtrunc
	.p2align	2
	.type	xtrunc,@function
xtrunc:                                 // @xtrunc
	.cfi_startproc
// BB#0:
.Lcfi376:
	.cfi_def_cfa_offset 0
	adrp	x8, .LCPI49_0
	ldr	d1, [x8, :lo12:.LCPI49_0]
	adrp	x8, .LCPI49_2
	ldr	d2, [x8, :lo12:.LCPI49_2]
	adrp	x8, .LCPI49_3
	ldr	d3, [x8, :lo12:.LCPI49_3]
	ptrue	p0.b
	mov	z1.d, d1
	mov	z2.d, d2
	adrp	x8, .LCPI49_1
	fabs	z4.d, p0/m, z0.d
	fcmeq	p1.d, p0/z, z4.d, z2.d
	mov	z2.d, d3
	ldr	d3, [x8, :lo12:.LCPI49_1]
	fcmge	p2.d, p0/z, z4.d, z2.d
	mov	z2.d, z0.d
	fmul	z2.d, p0/m, z2.d, z1.d
	fcvtzs	z2.s, p0/m, z2.d
	mov	z3.d, d3
	scvtf	z2.d, p0/m, z2.s
	mov	z1.d, z0.d
	adrp	x8, .LCPI49_4
	fmul	z3.d, p0/m, z3.d, z2.d
	ldr	d2, [x8, :lo12:.LCPI49_4]
	fsub	z1.d, p0/m, z1.d, z3.d
	fcvtzs	z3.s, p0/m, z1.d
	scvtf	z3.d, p0/m, z3.s
	fsub	z1.d, p0/m, z1.d, z3.d
	mov	z3.d, z0.d
	mov	z2.d, d2
	fsub	z3.d, p0/m, z3.d, z1.d
	bic	z3.s, p0/m, z3.s, z2.s
	and	z2.s, p0/m, z2.s, z0.s
	orr	p1.b, p0/z, p1.b, p2.b
	eor	z3.s, p0/m, z3.s, z2.s
	sel	z0.d, p1, z0.d, z3.d
	ret
.Lfunc_end49:
	.size	xtrunc, .Lfunc_end49-xtrunc
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3               // -- Begin function xfloor
.LCPI50_0:
	.xword	4467570830351532032     // double 4.6566128730773926E-10
.LCPI50_1:
	.xword	4746794007248502784     // double 2147483648
.LCPI50_2:
	.xword	9218868437227405312     // double +Inf
.LCPI50_3:
	.xword	4841369599423283200     // double 4503599627370496
.LCPI50_4:
	.xword	-9223372036854775808    // double -0
	.text
	.globl	xfloor
	.p2align	2
	.type	xfloor,@function
xfloor:                                 // @xfloor
	.cfi_startproc
// BB#0:
.Lcfi377:
	.cfi_def_cfa_offset 0
	adrp	x8, .LCPI50_0
	ldr	d1, [x8, :lo12:.LCPI50_0]
	adrp	x8, .LCPI50_2
	ldr	d2, [x8, :lo12:.LCPI50_2]
	adrp	x8, .LCPI50_1
	ldr	d5, [x8, :lo12:.LCPI50_1]
	mov	z1.d, d1
	ptrue	p0.b
	mov	z3.d, z0.d
	fmul	z3.d, p0/m, z3.d, z1.d
	mov	z2.d, d2
	fabs	z1.d, p0/m, z0.d
	fcvtzs	z3.s, p0/m, z3.d
	adrp	x8, .LCPI50_3
	fcmeq	p1.d, p0/z, z1.d, z2.d
	mov	z2.d, d5
	scvtf	z3.d, p0/m, z3.s
	mov	z4.d, z0.d
	ldr	d5, [x8, :lo12:.LCPI50_3]
	fmul	z2.d, p0/m, z2.d, z3.d
	fsub	z4.d, p0/m, z4.d, z2.d
	fcvtzs	z2.s, p0/m, z4.d
	adrp	x8, .LCPI50_4
	scvtf	z2.d, p0/m, z2.s
	mov	z3.d, d5
	ldr	d5, [x8, :lo12:.LCPI50_4]
	fsub	z4.d, p0/m, z4.d, z2.d
	mov	z2.d, z4.d
	fcmlt	p2.d, p0/z, z4.d, #0.0
	fadd	z2.d, p0/m, z2.d, #1.0
	sel	z2.d, p2, z2.d, z4.d
	fcmge	p2.d, p0/z, z1.d, z3.d
	mov	z1.d, z0.d
	mov	z3.d, d5
	fsub	z1.d, p0/m, z1.d, z2.d
	bic	z1.s, p0/m, z1.s, z3.s
	and	z3.s, p0/m, z3.s, z0.s
	orr	p1.b, p0/z, p1.b, p2.b
	eor	z1.s, p0/m, z1.s, z3.s
	sel	z0.d, p1, z0.d, z1.d
	ret
.Lfunc_end50:
	.size	xfloor, .Lfunc_end50-xfloor
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3               // -- Begin function xceil
.LCPI51_0:
	.xword	4467570830351532032     // double 4.6566128730773926E-10
.LCPI51_1:
	.xword	4746794007248502784     // double 2147483648
.LCPI51_2:
	.xword	9218868437227405312     // double +Inf
.LCPI51_3:
	.xword	4841369599423283200     // double 4503599627370496
.LCPI51_4:
	.xword	-9223372036854775808    // double -0
	.text
	.globl	xceil
	.p2align	2
	.type	xceil,@function
xceil:                                  // @xceil
	.cfi_startproc
// BB#0:
.Lcfi378:
	.cfi_def_cfa_offset 0
	adrp	x8, .LCPI51_0
	ldr	d1, [x8, :lo12:.LCPI51_0]
	adrp	x8, .LCPI51_2
	ldr	d2, [x8, :lo12:.LCPI51_2]
	adrp	x8, .LCPI51_1
	ldr	d5, [x8, :lo12:.LCPI51_1]
	mov	z1.d, d1
	ptrue	p0.b
	mov	z3.d, z0.d
	fmul	z3.d, p0/m, z3.d, z1.d
	mov	z2.d, d2
	fabs	z1.d, p0/m, z0.d
	fcvtzs	z3.s, p0/m, z3.d
	adrp	x8, .LCPI51_3
	fcmeq	p1.d, p0/z, z1.d, z2.d
	mov	z2.d, d5
	scvtf	z3.d, p0/m, z3.s
	mov	z4.d, z0.d
	ldr	d5, [x8, :lo12:.LCPI51_3]
	fmul	z2.d, p0/m, z2.d, z3.d
	fsub	z4.d, p0/m, z4.d, z2.d
	fcvtzs	z2.s, p0/m, z4.d
	adrp	x8, .LCPI51_4
	scvtf	z2.d, p0/m, z2.s
	mov	z3.d, d5
	ldr	d5, [x8, :lo12:.LCPI51_4]
	fsub	z4.d, p0/m, z4.d, z2.d
	mov	z2.d, z4.d
	fcmle	p2.d, p0/z, z4.d, #0.0
	fsub	z2.d, p0/m, z2.d, #1.0
	mov	z2.d, p2/m, z4.d
	fcmge	p2.d, p0/z, z1.d, z3.d
	mov	z1.d, z0.d
	mov	z3.d, d5
	fsub	z1.d, p0/m, z1.d, z2.d
	bic	z1.s, p0/m, z1.s, z3.s
	and	z3.s, p0/m, z3.s, z0.s
	orr	p1.b, p0/z, p1.b, p2.b
	eor	z1.s, p0/m, z1.s, z3.s
	sel	z0.d, p1, z0.d, z1.d
	ret
.Lfunc_end51:
	.size	xceil, .Lfunc_end51-xceil
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3               // -- Begin function xround
.LCPI52_0:
	.xword	4467570830351532032     // double 4.6566128730773926E-10
.LCPI52_1:
	.xword	4746794007248502784     // double 2147483648
.LCPI52_2:
	.xword	4602678819172646911     // double 0.49999999999999994
.LCPI52_3:
	.xword	9218868437227405312     // double +Inf
.LCPI52_4:
	.xword	4841369599423283200     // double 4503599627370496
.LCPI52_5:
	.xword	-9223372036854775808    // double -0
	.text
	.globl	xround
	.p2align	2
	.type	xround,@function
xround:                                 // @xround
	.cfi_startproc
// BB#0:
.Lcfi379:
	.cfi_def_cfa_offset 0
	adrp	x8, .LCPI52_0
	ldr	d1, [x8, :lo12:.LCPI52_0]
	adrp	x8, .LCPI52_1
	ptrue	p0.b
	mov	z4.d, z0.d
	ldr	d2, [x8, :lo12:.LCPI52_1]
	fadd	z4.d, p0/m, z4.d, #0.5
	mov	z1.d, d1
	mov	z6.d, z4.d
	fmul	z6.d, p0/m, z6.d, z1.d
	fcvtzs	z6.s, p0/m, z6.d
	mov	z2.d, d2
	scvtf	z6.d, p0/m, z6.s
	adrp	x8, .LCPI52_3
	fmul	z2.d, p0/m, z2.d, z6.d
	mov	z6.d, z4.d
	ldr	d3, [x8, :lo12:.LCPI52_3]
	fsub	z6.d, p0/m, z6.d, z2.d
	adrp	x8, .LCPI52_4
	fcvtzs	z2.s, p0/m, z6.d
	ldr	d5, [x8, :lo12:.LCPI52_4]
	scvtf	z2.d, p0/m, z2.s
	fsub	z6.d, p0/m, z6.d, z2.d
	mov	z3.d, d3
	fabs	z2.d, p0/m, z0.d
	fcmle	p1.d, p0/z, z4.d, #0.0
	fcmeq	p2.d, p0/z, z6.d, #0.0
	adrp	x8, .LCPI52_2
	and	p1.b, p0/z, p1.b, p2.b
	fcmeq	p2.d, p0/z, z2.d, z3.d
	mov	z3.d, z4.d
	mov	z1.d, d5
	ldr	d5, [x8, :lo12:.LCPI52_2]
	fsub	z3.d, p0/m, z3.d, #1.0
	sel	z3.d, p1, z3.d, z4.d
	mov	z4.d, z6.d
	fcmlt	p1.d, p0/z, z6.d, #0.0
	fadd	z4.d, p0/m, z4.d, #1.0
	adrp	x8, .LCPI52_5
	sel	z4.d, p1, z4.d, z6.d
	fcmge	p1.d, p0/z, z2.d, z1.d
	ldr	d2, [x8, :lo12:.LCPI52_5]
	mov	z1.d, d5
	orr	p1.b, p0/z, p2.b, p1.b
	fcmeq	p2.d, p0/z, z0.d, z1.d
	mov	z1.d, #0                // =0x0
	sel	z1.d, p2, z1.d, z3.d
	mov	z2.d, d2
	fsub	z1.d, p0/m, z1.d, z4.d
	bic	z1.s, p0/m, z1.s, z2.s
	and	z2.s, p0/m, z2.s, z0.s
	eor	z1.s, p0/m, z1.s, z2.s
	sel	z0.d, p1, z0.d, z1.d
	ret
.Lfunc_end52:
	.size	xround, .Lfunc_end52-xround
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3               // -- Begin function xrint
.LCPI53_0:
	.xword	4467570830351532032     // double 4.6566128730773926E-10
.LCPI53_1:
	.xword	4746794007248502784     // double 2147483648
.LCPI53_2:
	.xword	4602678819172646913     // double 0.50000000000000011
.LCPI53_3:
	.xword	9218868437227405312     // double +Inf
.LCPI53_4:
	.xword	4841369599423283200     // double 4503599627370496
.LCPI53_5:
	.xword	-9223372036854775808    // double -0
	.text
	.globl	xrint
	.p2align	2
	.type	xrint,@function
xrint:                                  // @xrint
	.cfi_startproc
// BB#0:
.Lcfi380:
	.cfi_def_cfa_offset 0
	adrp	x8, .LCPI53_0
	ldr	d1, [x8, :lo12:.LCPI53_0]
	adrp	x8, .LCPI53_3
	ldr	d2, [x8, :lo12:.LCPI53_3]
	adrp	x8, .LCPI53_4
	ldr	d4, [x8, :lo12:.LCPI53_4]
	ptrue	p0.b
	mov	z1.d, d1
	mov	z2.d, d2
	adrp	x8, .LCPI53_2
	fabs	z5.d, p0/m, z0.d
	fcmeq	p1.d, p0/z, z5.d, z2.d
	mov	z2.d, d4
	ldr	d4, [x8, :lo12:.LCPI53_2]
	adrp	x8, .LCPI53_1
	mov	z3.d, z0.d
	fcmge	p2.d, p0/z, z5.d, z2.d
	mov	z4.d, d4
	ldr	d5, [x8, :lo12:.LCPI53_1]
	mov	z2.d, #0                // =0x0
	fadd	z3.d, p0/m, z3.d, #0.5
	fcmeq	p3.d, p0/z, z0.d, z4.d
	mov	z4.d, z3.d
	sel	z2.d, p3, z2.d, z3.d
	fmul	z3.d, p0/m, z3.d, z1.d
	fcvtzs	z3.s, p0/m, z3.d
	mov	z1.d, d5
	scvtf	z3.d, p0/m, z3.s
	fmul	z1.d, p0/m, z1.d, z3.d
	fsub	z4.d, p0/m, z4.d, z1.d
	mov	z3.s, #1                // =0x1
	fcvtzs	z1.s, p0/m, z4.d
	and	z3.s, p0/m, z3.s, z1.s
	scvtf	z1.d, p0/m, z1.s
	adrp	x8, .LCPI53_5
	fsub	z4.d, p0/m, z4.d, z1.d
	ldr	d5, [x8, :lo12:.LCPI53_5]
	cmpeq	p3.s, p0/z, z3.s, #1
	orr	p1.b, p0/z, p1.b, p2.b
	fcmeq	p2.d, p0/z, z4.d, #0.0
	and	p2.b, p0/z, p2.b, p3.b
	fcmlt	p3.d, p0/z, z4.d, #0.0
	mov	z1.d, z4.d
	fadd	z1.d, p0/m, z1.d, #1.0
	orr	p2.b, p0/z, p3.b, p2.b
	sel	z1.d, p2, z1.d, z4.d
	mov	z3.d, d5
	fsub	z2.d, p0/m, z2.d, z1.d
	bic	z2.s, p0/m, z2.s, z3.s
	and	z3.s, p0/m, z3.s, z0.s
	eor	z2.s, p0/m, z2.s, z3.s
	sel	z0.d, p1, z0.d, z2.d
	ret
.Lfunc_end53:
	.size	xrint, .Lfunc_end53-xrint
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3               // -- Begin function xnextafter
.LCPI54_0:
	.xword	-9223372036854775808    // double -0
.LCPI54_1:
	.xword	9221120237041090560     // double NaN
	.text
	.globl	xnextafter
	.p2align	2
	.type	xnextafter,@function
xnextafter:                             // @xnextafter
	.cfi_startproc
// BB#0:
	addvl	sp, sp, #-2
	str	z8, [sp, #1, mul vl]
	str	z9, [sp]
	addvl	sp, sp, #-1
	str	p4, [sp, #7, mul vl]
.Lcfi381:                               // cfa = SP + 0 + VG * 24
	.cfi_escape 0x0f, 0x0d, 0x11, 0x18, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi382:                               // cfi(Z8) = SP + 0 + VG * 16
	.cfi_escape 0x10, 0x68, 0x0d, 0x11, 0x10, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi383:                               // cfi(Z9) = SP + 0 + VG * 8
	.cfi_escape 0x10, 0x69, 0x0d, 0x11, 0x08, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi384:                               // cfi(P4) = SP + 0 + VG * 7
	.cfi_escape 0x10, 0x34, 0x0d, 0x11, 0x07, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
	adrp	x8, .LCPI54_0
	ldr	d4, [x8, :lo12:.LCPI54_0]
	ptrue	p0.b
	mov	z3.d, z1.d
	mov	z2.s, #0                // =0x0
	mov	z4.d, d4
	mov	z7.d, z2.d
	and	z3.s, p0/m, z3.s, z4.s
	fcmeq	p1.d, p0/z, z0.d, #0.0
	eor	z7.s, p0/m, z7.s, z3.s
	mov	z0.d, p1/m, z7.d
	mov	z5.d, #0x7fffffffffffffff
	mov	z9.d, z0.d
	mov	z6.d, #1                // =0x1
	eor	z9.s, p0/m, z9.s, z5.s
	mov	z3.d, #0xffffffff00000000
	mov	z8.d, z0.d
	add	z9.s, p0/m, z9.s, z6.s
	and	z8.s, p0/m, z8.s, z4.s
	cmpeq	p2.s, p0/z, z9.s, z3.s
	mov	z7.d, z6.d
	cmpeq	p1.d, p0/z, z8.d, z4.d
	mov	z4.s, p2/z, #-1         // =0xffffffffffffffff
	and	z7.s, p0/m, z7.s, z4.s
	fcmeq	p2.d, p0/z, z1.d, #0.0
	fcmge	p3.d, p0/z, z1.d, z0.d
	fcmeq	p4.d, p0/z, z0.d, #0.0
	revw	z7.d, p0/m, z7.d
	and	p2.b, p0/z, p4.b, p2.b
	fcmne	p4.d, p0/z, z0.d, z1.d
	add	z9.s, p0/m, z9.s, z7.s
	eor	p1.b, p0/z, p1.b, p3.b
	movprfx	z7.d, p4/z, z6.d
	and	z7.d, p4/m, z7.d, z6.d
	sel	z9.d, p1, z9.d, z0.d
	mov	z4.d, #0xffffffff
	sub	z9.s, p0/m, z9.s, z7.s
	cmpeq	p3.s, p0/z, z9.s, z4.s
	mov	z7.s, p3/z, #-1         // =0xffffffffffffffff
	and	z4.s, p0/m, z4.s, z7.s
	mov	z7.d, z9.d
	revw	z4.d, p0/m, z4.d
	add	z7.s, p0/m, z7.s, z4.s
	sel	z4.d, p4, z7.d, z9.d
	mov	z7.d, z4.d
	eor	z7.s, p0/m, z7.s, z5.s
	fcmne	p3.d, p0/z, z1.d, z1.d
	fcmne	p4.d, p0/z, z0.d, z0.d
	add	z7.s, p0/m, z7.s, z6.s
	orr	p3.b, p0/z, p4.b, p3.b
	cmpeq	p4.s, p0/z, z7.s, z3.s
	mov	z3.s, p4/z, #-1         // =0xffffffffffffffff
	and	z6.s, p0/m, z6.s, z3.s
	fcmne	p4.d, p0/z, z0.d, #0.0
	revw	z0.d, p0/m, z6.d
	add	z7.s, p0/m, z7.s, z0.s
	adrp	x8, .LCPI54_1
	sel	z0.d, p1, z7.d, z4.d
	ldr	d3, [x8, :lo12:.LCPI54_1]
	fcmeq	p1.d, p0/z, z0.d, #0.0
	and	p1.b, p0/z, p1.b, p4.b
	eor	z2.s, p0/m, z2.s, z8.s
	mov	z0.d, p1/m, z2.d
	mov	z0.d, p2/m, z1.d
	mov	z1.d, d3
	ldr	p4, [sp, #7, mul vl]
	ldr	z8, [sp, #2, mul vl]
	ldr	z9, [sp, #1, mul vl]
	mov	z0.d, p3/m, z1.d
	addvl	sp, sp, #3
	ret
.Lfunc_end54:
	.size	xnextafter, .Lfunc_end54-xnextafter
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3               // -- Begin function xfrfrexp
.LCPI55_0:
	.xword	4503599627370496        // double 2.2250738585072014E-308
.LCPI55_1:
	.xword	4890909195324358656     // double 9.2233720368547758E+18
.LCPI55_2:
	.xword	9218868437227405312     // double +Inf
.LCPI55_3:
	.xword	-9223372036854775808    // double -0
	.text
	.globl	xfrfrexp
	.p2align	2
	.type	xfrfrexp,@function
xfrfrexp:                               // @xfrfrexp
	.cfi_startproc
// BB#0:
.Lcfi385:
	.cfi_def_cfa_offset 0
	adrp	x8, .LCPI55_0
	ldr	d1, [x8, :lo12:.LCPI55_0]
	adrp	x8, .LCPI55_1
	ldr	d2, [x8, :lo12:.LCPI55_1]
	ptrue	p0.b
	adrp	x8, .LCPI55_2
	mov	z1.d, d1
	ldr	d3, [x8, :lo12:.LCPI55_2]
	fabs	z4.d, p0/m, z0.d
	adrp	x8, .LCPI55_3
	fcmgt	p1.d, p0/z, z1.d, z4.d
	ldr	d4, [x8, :lo12:.LCPI55_3]
	mov	z2.d, d2
	mov	z1.d, z0.d
	fmul	z1.d, p0/m, z1.d, z2.d
	mov	z0.d, p1/m, z1.d
	mov	z3.d, d3
	mov	z2.d, #0x800fffffffffffff
	mov	z1.d, d4
	mov	z4.d, z0.d
	and	z4.s, p0/m, z4.s, z2.s
	fabs	z2.d, p0/m, z0.d
	fcmeq	p1.d, p0/z, z2.d, z3.d
	mov	z2.d, z0.d
	and	z2.s, p0/m, z2.s, z1.s
	mov	z1.d, #0x3fe0000000000000
	orr	z4.s, p0/m, z4.s, z1.s
	eor	z3.s, p0/m, z3.s, z2.s
	sel	z1.d, p1, z3.d, z4.d
	fcmeq	p0.d, p0/z, z0.d, #0.0
	sel	z0.d, p0, z0.d, z1.d
	ret
.Lfunc_end55:
	.size	xfrfrexp, .Lfunc_end55-xfrfrexp
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3               // -- Begin function xexpfrexp
.LCPI56_0:
	.xword	4503599627370496        // double 2.2250738585072014E-308
.LCPI56_1:
	.xword	4890909195324358656     // double 9.2233720368547758E+18
.LCPI56_2:
	.xword	9218868437227405312     // double +Inf
	.text
	.globl	xexpfrexp
	.p2align	2
	.type	xexpfrexp,@function
xexpfrexp:                              // @xexpfrexp
	.cfi_startproc
// BB#0:
.Lcfi386:
	.cfi_def_cfa_offset 0
	adrp	x8, .LCPI56_0
	ldr	d1, [x8, :lo12:.LCPI56_0]
	adrp	x8, .LCPI56_1
	ldr	d2, [x8, :lo12:.LCPI56_1]
	ptrue	p0.b
	mov	z1.d, d1
	fabs	z3.d, p0/m, z0.d
	adrp	x8, .LCPI56_2
	fcmgt	p1.d, p0/z, z1.d, z3.d
	ldr	d3, [x8, :lo12:.LCPI56_2]
	mov	z1.d, z0.d
	mov	z2.d, d2
	fmul	z1.d, p0/m, z1.d, z2.d
	mov	z0.d, p1/m, z1.d
	orr	w8, wzr, #0x7ff
	mov	z3.d, d3
	fcmeq	p1.d, p0/z, z0.d, #0.0
	fcmne	p2.d, p0/z, z0.d, z0.d
	fabs	z1.d, p0/m, z0.d
	lsr	z0.d, p0/m, z0.d, #32
	orr	p1.b, p0/z, p1.b, p2.b
	fcmeq	p2.d, p0/z, z1.d, z3.d
	mov	z1.s, w8
	orr	w8, wzr, #0x3fe
	lsr	z0.s, p0/m, z0.s, #20
	mov	z3.s, w8
	and	z0.s, p0/m, z0.s, z1.s
	mov	z2.s, #0                // =0x0
	sub	z0.s, p0/m, z0.s, z3.s
	orr	p0.b, p0/z, p1.b, p2.b
	mov	z0.s, p0/m, z2.s
	ret
.Lfunc_end56:
	.size	xexpfrexp, .Lfunc_end56-xexpfrexp
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3               // -- Begin function xfma
.LCPI57_0:
	.xword	118622047889322841      // double 1.0E-300
.LCPI57_1:
	.xword	5093571178556030976     // double 3.2451855365842673E+32
.LCPI57_2:
	.xword	5579959938312044544     // double 1.0531229166855719E+65
.LCPI57_3:
	.xword	3634404899287990272     // double 9.4955677457597987E-66
.LCPI57_4:
	.xword	9094988921128908188     // double 1.0000000000000001E+300
.LCPI57_5:
	.xword	4120793659044003840     // double 3.0814879110195774E-33
.LCPI57_6:
	.xword	9218868437227405312     // double +Inf
	.text
	.globl	xfma
	.p2align	2
	.type	xfma,@function
xfma:                                   // @xfma
	.cfi_startproc
// BB#0:
	addvl	sp, sp, #-3
	str	z8, [sp, #2, mul vl]
	str	z9, [sp, #1, mul vl]
	str	z10, [sp]
.Lcfi387:                               // cfa = SP + 0 + VG * 24
	.cfi_escape 0x0f, 0x0d, 0x11, 0x18, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi388:                               // cfi(Z8) = SP + 0 + VG * 16
	.cfi_escape 0x10, 0x68, 0x0d, 0x11, 0x10, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi389:                               // cfi(Z9) = SP + 0 + VG * 8
	.cfi_escape 0x10, 0x69, 0x0d, 0x11, 0x08, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi390:                               // cfi(Z10) = SP + 0 + VG * 0
	.cfi_escape 0x10, 0x6a, 0x06, 0x11, 0x00, 0x92, 0x1f, 0x00, 0x22
	adrp	x8, .LCPI57_0
	ldr	d4, [x8, :lo12:.LCPI57_0]
	adrp	x8, .LCPI57_1
	ldr	d7, [x8, :lo12:.LCPI57_1]
	adrp	x8, .LCPI57_4
	ptrue	p0.b
	mov	z3.d, z0.d
	ldr	d8, [x8, :lo12:.LCPI57_4]
	fmul	z3.d, p0/m, z3.d, z1.d
	fadd	z3.d, p0/m, z3.d, z2.d
	adrp	x8, .LCPI57_2
	fabs	z10.d, p0/m, z3.d
	mov	z4.d, d4
	fcmgt	p2.d, p0/z, z4.d, z10.d
	ldr	d4, [x8, :lo12:.LCPI57_2]
	adrp	x8, .LCPI57_3
	mov	z8.d, d8
	mov	z5.d, z0.d
	mov	z6.d, z1.d
	fcmgt	p1.d, p0/z, z10.d, z8.d
	ldr	d10, [x8, :lo12:.LCPI57_3]
	adrp	x8, .LCPI57_5
	mov	z7.d, d7
	fmul	z5.d, p0/m, z5.d, z7.d
	fmul	z6.d, p0/m, z6.d, z7.d
	ldr	d7, [x8, :lo12:.LCPI57_5]
	mov	z9.d, z2.d
	fmov	z8.d, #1.00000000
	mov	z4.d, d4
	mov	z10.d, d10
	adrp	x8, .LCPI57_6
	mov	z0.d, p2/m, z5.d
	mov	z1.d, p2/m, z6.d
	mov	z6.d, d7
	fmul	z9.d, p0/m, z9.d, z4.d
	sel	z7.d, p2, z10.d, z8.d
	ldr	d5, [x8, :lo12:.LCPI57_6]
	mov	z2.d, p2/m, z9.d
	mov	z8.d, z0.d
	sel	z4.d, p1, z4.d, z7.d
	mov	z7.d, z1.d
	fmul	z8.d, p0/m, z8.d, z6.d
	fmul	z7.d, p0/m, z7.d, z6.d
	mov	z6.d, z2.d
	fmul	z6.d, p0/m, z6.d, z10.d
	mov	z0.d, p1/m, z8.d
	mov	z1.d, p1/m, z7.d
	mov	z2.d, p1/m, z6.d
	mov	z5.d, d5
	fcmeq	p1.d, p0/z, z0.d, #0.0
	fcmeq	p2.d, p0/z, z1.d, #0.0
	fabs	z7.d, p0/m, z2.d
	fabs	z8.d, p0/m, z0.d
	orr	p1.b, p0/z, p1.b, p2.b
	fcmeq	p2.d, p0/z, z7.d, z5.d
	fcmeq	p3.d, p0/z, z8.d, z5.d
	mov	z6.d, z0.d
	bic	p2.b, p0/z, p2.b, p3.b
	fcmne	p3.d, p0/z, z0.d, z0.d
	fmul	z0.d, p0/m, z0.d, z1.d
	fabs	z7.d, p0/m, z1.d
	mov	z8.d, z0.d
	bic	p2.b, p0/z, p2.b, p3.b
	fcmeq	p3.d, p0/z, z7.d, z5.d
	fadd	z8.d, p0/m, z8.d, z2.d
	bic	p2.b, p0/z, p2.b, p3.b
	fcmne	p3.d, p0/z, z1.d, z1.d
	fnmsb	z6.d, p0/m, z1.d, z0.d
	mov	z1.d, z8.d
	mov	z9.d, z8.d
	fsub	z1.d, p0/m, z1.d, z0.d
	mov	z7.d, z2.d
	fsub	z9.d, p0/m, z9.d, z1.d
	fsub	z7.d, p0/m, z7.d, z1.d
	fsub	z0.d, p0/m, z0.d, z9.d
	fadd	z0.d, p0/m, z0.d, z7.d
	bic	p2.b, p0/z, p2.b, p3.b
	fadd	z0.d, p0/m, z0.d, z6.d
	sel	z1.d, p2, z2.d, z3.d
	fadd	z8.d, p0/m, z8.d, z0.d
	fabs	z3.d, p0/m, z1.d
	sel	z0.d, p1, z2.d, z8.d
	ldr	z8, [sp, #2, mul vl]
	ldr	z9, [sp, #1, mul vl]
	ldr	z10, [sp]
	fcmne	p2.d, p0/z, z1.d, z1.d
	fcmeq	p1.d, p0/z, z3.d, z5.d
	orr	p1.b, p0/z, p1.b, p2.b
	fmul	z0.d, p0/m, z0.d, z4.d
	mov	z0.d, p1/m, z1.d
	addvl	sp, sp, #3
	ret
.Lfunc_end57:
	.size	xfma, .Lfunc_end57-xfma
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3               // -- Begin function xsqrt_u05
.LCPI58_0:
	.xword	9221120237041090560     // double NaN
.LCPI58_1:
	.xword	3454260914193170432     // double 8.6361685550944446E-78
.LCPI58_2:
	.xword	5760103923406864384     // double 1.157920892373162E+77
.LCPI58_3:
	.xword	4026218066869223424     // double 1.4693679385278594E-39
.LCPI58_4:
	.xword	6913025428013711360     // double 1.3407807929942597E+154
.LCPI58_5:
	.xword	2301339409586323456     // double 7.4583407312002067E-155
.LCPI58_6:
	.xword	5755600323779493888     // double 5.7896044618658098E+76
.LCPI58_7:
	.xword	2024                    // double 9.9998886718268301E-321
.LCPI58_8:
	.xword	9218868437227405312     // double +Inf
	.text
	.globl	xsqrt_u05
	.p2align	2
	.type	xsqrt_u05,@function
xsqrt_u05:                              // @xsqrt_u05
	.cfi_startproc
// BB#0:
	addvl	sp, sp, #-2
	str	z8, [sp, #1, mul vl]
	str	z9, [sp]
.Lcfi391:                               // cfa = SP + 0 + VG * 16
	.cfi_escape 0x0f, 0x0d, 0x11, 0x10, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi392:                               // cfi(Z8) = SP + 0 + VG * 8
	.cfi_escape 0x10, 0x68, 0x0d, 0x11, 0x08, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi393:                               // cfi(Z9) = SP + 0 + VG * 0
	.cfi_escape 0x10, 0x69, 0x06, 0x11, 0x00, 0x92, 0x1f, 0x00, 0x22
	adrp	x8, .LCPI58_0
	ldr	d1, [x8, :lo12:.LCPI58_0]
	adrp	x8, .LCPI58_1
	ldr	d2, [x8, :lo12:.LCPI58_1]
	adrp	x8, .LCPI58_2
	ldr	d3, [x8, :lo12:.LCPI58_2]
	adrp	x8, .LCPI58_3
	mov	z6.d, d1
	ldr	d1, [x8, :lo12:.LCPI58_3]
	adrp	x8, .LCPI58_4
	ptrue	p0.b
	mov	z7.d, d2
	ldr	d2, [x8, :lo12:.LCPI58_4]
	adrp	x8, .LCPI58_5
	fcmlt	p1.d, p0/z, z0.d, #0.0
	mov	z8.d, d3
	ldr	d3, [x8, :lo12:.LCPI58_5]
	sel	z6.d, p1, z6.d, z0.d
	fcmgt	p1.d, p0/z, z7.d, z6.d
	mov	z7.d, z6.d
	adrp	x8, .LCPI58_7
	fmul	z7.d, p0/m, z7.d, z8.d
	mov	z5.d, d1
	mov	z4.d, d2
	ldr	d2, [x8, :lo12:.LCPI58_7]
	fmov	z1.d, #0.50000000
	mov	z6.d, p1/m, z7.d
	mov	z9.d, d3
	sel	z5.d, p1, z5.d, z1.d
	fcmgt	p1.d, p0/z, z6.d, z4.d
	mov	z4.d, z6.d
	fmul	z4.d, p0/m, z4.d, z9.d
	adrp	x8, .LCPI58_6
	sel	z4.d, p1, z4.d, z6.d
	mov	z3.d, d2
	ldr	d2, [x8, :lo12:.LCPI58_6]
	mov	x8, #260060269772800
	mov	z9.d, z4.d
	movk	x8, #24550, lsl #48
	fadd	z9.d, p0/m, z9.d, z3.d
	mov	z7.d, x8
	fmul	z1.d, p0/m, z1.d, z4.d
	lsr	z9.s, p0/m, z9.s, #1
	sub	z7.s, p0/m, z7.s, z9.s
	mov	z9.d, z1.d
	fmov	z0.d, #1.50000000
	fmul	z9.d, p0/m, z9.d, z7.d
	mov	z6.d, z0.d
	fmul	z9.d, p0/m, z9.d, z7.d
	fsub	z6.d, p0/m, z6.d, z9.d
	fmul	z7.d, p0/m, z7.d, z6.d
	mov	z6.d, z1.d
	fmul	z6.d, p0/m, z6.d, z7.d
	mov	z3.d, z0.d
	fmul	z6.d, p0/m, z6.d, z7.d
	fsub	z3.d, p0/m, z3.d, z6.d
	fmul	z7.d, p0/m, z7.d, z3.d
	fmul	z1.d, p0/m, z1.d, z7.d
	fmul	z1.d, p0/m, z1.d, z7.d
	fsub	z0.d, p0/m, z0.d, z1.d
	fmul	z7.d, p0/m, z7.d, z0.d
	mov	z2.d, d2
	fmul	z7.d, p0/m, z7.d, z4.d
	sel	z0.d, p1, z2.d, z5.d
	mov	z2.d, z7.d
	mov	z1.d, z4.d
	fmul	z2.d, p0/m, z2.d, z2.d
	fmov	z8.d, #1.00000000
	mov	z5.d, z7.d
	fadd	z1.d, p0/m, z1.d, z2.d
	fdivr	z5.d, p0/m, z5.d, z8.d
	mov	z6.d, z1.d
	mov	z3.d, z7.d
	fmsb	z7.d, p0/m, z5.d, z8.d
	mov	z8.d, z1.d
	fsub	z6.d, p0/m, z6.d, z4.d
	fnmsb	z3.d, p0/m, z3.d, z2.d
	fsub	z8.d, p0/m, z8.d, z6.d
	fsub	z2.d, p0/m, z2.d, z6.d
	mov	z6.d, z4.d
	fsub	z6.d, p0/m, z6.d, z8.d
	adrp	x8, .LCPI58_8
	fadd	z6.d, p0/m, z6.d, z2.d
	mov	z2.d, z1.d
	ldr	d9, [x8, :lo12:.LCPI58_8]
	fadd	z6.d, p0/m, z6.d, z3.d
	mov	z3.d, z1.d
	fmul	z2.d, p0/m, z2.d, z5.d
	fnmsb	z3.d, p0/m, z5.d, z2.d
	fmad	z6.d, p0/m, z5.d, z3.d
	fmul	z5.d, p0/m, z5.d, z7.d
	fmad	z1.d, p0/m, z5.d, z6.d
	mov	z8.d, d9
	fadd	z2.d, p0/m, z2.d, z1.d
	fcmeq	p1.d, p0/z, z4.d, z8.d
	fmul	z2.d, p0/m, z2.d, z0.d
	sel	z0.d, p1, z8.d, z2.d
	ldr	z8, [sp, #1, mul vl]
	ldr	z9, [sp]
	fcmeq	p0.d, p0/z, z4.d, #0.0
	mov	z0.d, p0/m, z4.d
	addvl	sp, sp, #2
	ret
.Lfunc_end58:
	.size	xsqrt_u05, .Lfunc_end58-xsqrt_u05
	.cfi_endproc
                                        // -- End function
	.globl	xsqrt                   // -- Begin function xsqrt
	.p2align	2
	.type	xsqrt,@function
xsqrt:                                  // @xsqrt
	.cfi_startproc
// BB#0:
.Lcfi394:
	.cfi_def_cfa_offset 0
	ptrue	p0.b
	fsqrt	z0.d, p0/m, z0.d
	ret
.Lfunc_end59:
	.size	xsqrt, .Lfunc_end59-xsqrt
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3               // -- Begin function xsqrt_u35
.LCPI60_0:
	.xword	9221120237041090560     // double NaN
.LCPI60_1:
	.xword	3454260914193170432     // double 8.6361685550944446E-78
.LCPI60_2:
	.xword	5760103923406864384     // double 1.157920892373162E+77
.LCPI60_3:
	.xword	4026218066869223424     // double 1.4693679385278594E-39
.LCPI60_4:
	.xword	6913025428013711360     // double 1.3407807929942597E+154
.LCPI60_5:
	.xword	2301339409586323456     // double 7.4583407312002067E-155
.LCPI60_6:
	.xword	5755600323779493888     // double 5.7896044618658098E+76
.LCPI60_7:
	.xword	2024                    // double 9.9998886718268301E-321
.LCPI60_8:
	.xword	9218868437227405312     // double +Inf
	.text
	.globl	xsqrt_u35
	.p2align	2
	.type	xsqrt_u35,@function
xsqrt_u35:                              // @xsqrt_u35
	.cfi_startproc
// BB#0:
	addvl	sp, sp, #-2
	str	z8, [sp, #1, mul vl]
	str	z9, [sp]
.Lcfi395:                               // cfa = SP + 0 + VG * 16
	.cfi_escape 0x0f, 0x0d, 0x11, 0x10, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi396:                               // cfi(Z8) = SP + 0 + VG * 8
	.cfi_escape 0x10, 0x68, 0x0d, 0x11, 0x08, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi397:                               // cfi(Z9) = SP + 0 + VG * 0
	.cfi_escape 0x10, 0x69, 0x06, 0x11, 0x00, 0x92, 0x1f, 0x00, 0x22
	adrp	x8, .LCPI60_0
	ldr	d1, [x8, :lo12:.LCPI60_0]
	adrp	x8, .LCPI60_1
	ldr	d2, [x8, :lo12:.LCPI60_1]
	adrp	x8, .LCPI60_2
	ldr	d3, [x8, :lo12:.LCPI60_2]
	adrp	x8, .LCPI60_3
	mov	z6.d, d1
	ldr	d1, [x8, :lo12:.LCPI60_3]
	adrp	x8, .LCPI60_4
	ptrue	p0.b
	mov	z7.d, d2
	ldr	d2, [x8, :lo12:.LCPI60_4]
	adrp	x8, .LCPI60_5
	fcmlt	p1.d, p0/z, z0.d, #0.0
	mov	z8.d, d3
	ldr	d3, [x8, :lo12:.LCPI60_5]
	sel	z6.d, p1, z6.d, z0.d
	fcmgt	p1.d, p0/z, z7.d, z6.d
	mov	z7.d, z6.d
	adrp	x8, .LCPI60_7
	fmul	z7.d, p0/m, z7.d, z8.d
	mov	z5.d, d1
	mov	z4.d, d2
	ldr	d2, [x8, :lo12:.LCPI60_7]
	fmov	z1.d, #0.50000000
	mov	z6.d, p1/m, z7.d
	mov	z9.d, d3
	sel	z5.d, p1, z5.d, z1.d
	fcmgt	p1.d, p0/z, z6.d, z4.d
	mov	z4.d, z6.d
	fmul	z4.d, p0/m, z4.d, z9.d
	adrp	x8, .LCPI60_6
	sel	z4.d, p1, z4.d, z6.d
	mov	z3.d, d2
	ldr	d2, [x8, :lo12:.LCPI60_6]
	mov	x8, #260060269772800
	mov	z9.d, z4.d
	movk	x8, #24550, lsl #48
	fadd	z9.d, p0/m, z9.d, z3.d
	mov	z7.d, x8
	fmul	z1.d, p0/m, z1.d, z4.d
	lsr	z9.s, p0/m, z9.s, #1
	sub	z7.s, p0/m, z7.s, z9.s
	mov	z9.d, z1.d
	fmov	z0.d, #1.50000000
	fmul	z9.d, p0/m, z9.d, z7.d
	mov	z6.d, z0.d
	fmul	z9.d, p0/m, z9.d, z7.d
	fsub	z6.d, p0/m, z6.d, z9.d
	fmul	z7.d, p0/m, z7.d, z6.d
	mov	z6.d, z1.d
	fmul	z6.d, p0/m, z6.d, z7.d
	mov	z3.d, z0.d
	fmul	z6.d, p0/m, z6.d, z7.d
	fsub	z3.d, p0/m, z3.d, z6.d
	fmul	z7.d, p0/m, z7.d, z3.d
	fmul	z1.d, p0/m, z1.d, z7.d
	fmul	z1.d, p0/m, z1.d, z7.d
	fsub	z0.d, p0/m, z0.d, z1.d
	fmul	z7.d, p0/m, z7.d, z0.d
	mov	z2.d, d2
	fmul	z7.d, p0/m, z7.d, z4.d
	sel	z0.d, p1, z2.d, z5.d
	mov	z2.d, z7.d
	mov	z1.d, z4.d
	fmul	z2.d, p0/m, z2.d, z2.d
	fmov	z8.d, #1.00000000
	mov	z5.d, z7.d
	fadd	z1.d, p0/m, z1.d, z2.d
	fdivr	z5.d, p0/m, z5.d, z8.d
	mov	z6.d, z1.d
	mov	z3.d, z7.d
	fmsb	z7.d, p0/m, z5.d, z8.d
	mov	z8.d, z1.d
	fsub	z6.d, p0/m, z6.d, z4.d
	fnmsb	z3.d, p0/m, z3.d, z2.d
	fsub	z8.d, p0/m, z8.d, z6.d
	fsub	z2.d, p0/m, z2.d, z6.d
	mov	z6.d, z4.d
	fsub	z6.d, p0/m, z6.d, z8.d
	adrp	x8, .LCPI60_8
	fadd	z6.d, p0/m, z6.d, z2.d
	mov	z2.d, z1.d
	ldr	d9, [x8, :lo12:.LCPI60_8]
	fadd	z6.d, p0/m, z6.d, z3.d
	mov	z3.d, z1.d
	fmul	z2.d, p0/m, z2.d, z5.d
	fnmsb	z3.d, p0/m, z5.d, z2.d
	fmad	z6.d, p0/m, z5.d, z3.d
	fmul	z5.d, p0/m, z5.d, z7.d
	fmad	z1.d, p0/m, z5.d, z6.d
	mov	z8.d, d9
	fadd	z2.d, p0/m, z2.d, z1.d
	fcmeq	p1.d, p0/z, z4.d, z8.d
	fmul	z2.d, p0/m, z2.d, z0.d
	sel	z0.d, p1, z8.d, z2.d
	ldr	z8, [sp, #1, mul vl]
	ldr	z9, [sp]
	fcmeq	p0.d, p0/z, z4.d, #0.0
	mov	z0.d, p0/m, z4.d
	addvl	sp, sp, #2
	ret
.Lfunc_end60:
	.size	xsqrt_u35, .Lfunc_end60-xsqrt_u35
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3               // -- Begin function xhypot_u05
.LCPI61_0:
	.xword	4503599627370496        // double 2.2250738585072014E-308
.LCPI61_1:
	.xword	4850376798678024192     // double 18014398509481984
.LCPI61_2:
	.xword	9218868437227405312     // double +Inf
.LCPI61_3:
	.xword	9221120237041090560     // double NaN
	.text
	.globl	xhypot_u05
	.p2align	2
	.type	xhypot_u05,@function
xhypot_u05:                             // @xhypot_u05
	.cfi_startproc
// BB#0:
	addvl	sp, sp, #-5
	str	z8, [sp, #4, mul vl]
	str	z9, [sp, #3, mul vl]
	str	z10, [sp, #2, mul vl]
	str	z11, [sp, #1, mul vl]
	str	z12, [sp]
.Lcfi398:                               // cfa = SP + 0 + VG * 40
	.cfi_escape 0x0f, 0x0d, 0x11, 0x28, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi399:                               // cfi(Z8) = SP + 0 + VG * 32
	.cfi_escape 0x10, 0x68, 0x0d, 0x11, 0x20, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi400:                               // cfi(Z9) = SP + 0 + VG * 24
	.cfi_escape 0x10, 0x69, 0x0d, 0x11, 0x18, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi401:                               // cfi(Z10) = SP + 0 + VG * 16
	.cfi_escape 0x10, 0x6a, 0x0d, 0x11, 0x10, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi402:                               // cfi(Z11) = SP + 0 + VG * 8
	.cfi_escape 0x10, 0x6b, 0x0d, 0x11, 0x08, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi403:                               // cfi(Z12) = SP + 0 + VG * 0
	.cfi_escape 0x10, 0x6c, 0x06, 0x11, 0x00, 0x92, 0x1f, 0x00, 0x22
	adrp	x8, .LCPI61_0
	ldr	d4, [x8, :lo12:.LCPI61_0]
	adrp	x8, .LCPI61_1
	ptrue	p0.b
	ldr	d5, [x8, :lo12:.LCPI61_1]
	adrp	x8, .LCPI61_2
	ldr	d6, [x8, :lo12:.LCPI61_2]
	fabs	z0.d, p0/m, z0.d
	fabs	z1.d, p0/m, z1.d
	mov	z9.d, z0.d
	fmax	z9.d, p0/m, z9.d, z1.d
	mov	z4.d, d4
	mov	z10.d, z9.d
	mov	z5.d, d5
	mov	z6.d, d6
	fcmgt	p3.d, p0/z, z4.d, z9.d
	fmul	z10.d, p0/m, z10.d, z5.d
	fcmne	p2.d, p0/z, z0.d, z0.d
	fcmeq	p1.d, p0/z, z0.d, z6.d
	fmin	z0.d, p0/m, z0.d, z1.d
	sel	z4.d, p3, z10.d, z9.d
	fmov	z2.d, #1.00000000
	mov	z11.d, z0.d
	mov	z12.d, z4.d
	mov	z3.d, #0                // =0x0
	fmul	z11.d, p0/m, z11.d, z5.d
	fdivr	z12.d, p0/m, z12.d, z2.d
	mov	z7.d, z3.d
	sel	z5.d, p3, z11.d, z0.d
	fmsb	z4.d, p0/m, z12.d, z2.d
	fmsb	z7.d, p0/m, z12.d, z4.d
	mov	z4.d, z5.d
	mov	z11.d, z12.d
	fmul	z4.d, p0/m, z4.d, z12.d
	fnmsb	z11.d, p0/m, z5.d, z4.d
	fmad	z3.d, p0/m, z12.d, z11.d
	mov	z11.d, z4.d
	mov	z5.d, z4.d
	fmul	z11.d, p0/m, z11.d, z11.d
	mov	z12.d, z4.d
	fmad	z5.d, p0/m, z7.d, z3.d
	mov	z3.d, z11.d
	fadd	z12.d, p0/m, z12.d, z12.d
	fnmsb	z4.d, p0/m, z4.d, z11.d
	fadd	z3.d, p0/m, z3.d, #1.0
	fmad	z12.d, p0/m, z5.d, z4.d
	mov	z4.d, z3.d
	mov	z5.d, z3.d
	fsub	z4.d, p0/m, z4.d, z11.d
	mov	z8.d, z2.d
	fsub	z5.d, p0/m, z5.d, z4.d
	fsub	z8.d, p0/m, z8.d, z4.d
	fsub	z11.d, p0/m, z11.d, z5.d
	fadd	z11.d, p0/m, z11.d, z8.d
	mov	z7.d, z3.d
	fadd	z11.d, p0/m, z11.d, z12.d
	fadd	z7.d, p0/m, z7.d, z11.d
	fsqrt	z4.d, p0/m, z7.d
	mov	z7.d, z4.d
	mov	z5.d, z3.d
	mov	z12.d, z4.d
	fmul	z7.d, p0/m, z7.d, z7.d
	mov	z8.d, z4.d
	fdivr	z12.d, p0/m, z12.d, z2.d
	fadd	z5.d, p0/m, z5.d, z7.d
	fnmsb	z8.d, p0/m, z8.d, z7.d
	fmsb	z4.d, p0/m, z12.d, z2.d
	mov	z2.d, z5.d
	fadd	z11.d, p0/m, z11.d, z8.d
	mov	z8.d, z5.d
	fsub	z2.d, p0/m, z2.d, z3.d
	fsub	z8.d, p0/m, z8.d, z2.d
	fsub	z7.d, p0/m, z7.d, z2.d
	mov	z2.d, z5.d
	fsub	z3.d, p0/m, z3.d, z8.d
	mov	z8.d, z5.d
	fmul	z2.d, p0/m, z2.d, z12.d
	fadd	z3.d, p0/m, z3.d, z7.d
	fnmsb	z8.d, p0/m, z12.d, z2.d
	fmul	z2.d, p0/m, z2.d, #0.5
	fadd	z3.d, p0/m, z3.d, z11.d
	mov	z7.d, z2.d
	fmad	z3.d, p0/m, z12.d, z8.d
	fmul	z12.d, p0/m, z12.d, z4.d
	fmul	z7.d, p0/m, z7.d, z9.d
	fmad	z5.d, p0/m, z12.d, z3.d
	adrp	x8, .LCPI61_3
	fnmsb	z2.d, p0/m, z9.d, z7.d
	fmul	z5.d, p0/m, z5.d, #0.5
	ldr	d10, [x8, :lo12:.LCPI61_3]
	fmad	z5.d, p0/m, z9.d, z2.d
	fcmne	p3.d, p0/z, z1.d, z1.d
	fadd	z7.d, p0/m, z7.d, z5.d
	orr	p2.b, p0/z, p2.b, p3.b
	fcmne	p3.d, p0/z, z7.d, z7.d
	sel	z2.d, p3, z6.d, z7.d
	fcmeq	p3.d, p0/z, z0.d, #0.0
	sel	z0.d, p3, z9.d, z2.d
	mov	z2.d, d10
	ldr	z8, [sp, #4, mul vl]
	ldr	z9, [sp, #3, mul vl]
	ldr	z10, [sp, #2, mul vl]
	ldr	z11, [sp, #1, mul vl]
	ldr	z12, [sp]
	mov	z0.d, p2/m, z2.d
	fcmeq	p2.d, p0/z, z1.d, z6.d
	orr	p0.b, p0/z, p1.b, p2.b
	mov	z0.d, p0/m, z6.d
	addvl	sp, sp, #5
	ret
.Lfunc_end61:
	.size	xhypot_u05, .Lfunc_end61-xhypot_u05
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3               // -- Begin function xhypot_u35
.LCPI62_0:
	.xword	9221120237041090560     // double NaN
.LCPI62_1:
	.xword	9218868437227405312     // double +Inf
	.text
	.globl	xhypot_u35
	.p2align	2
	.type	xhypot_u35,@function
xhypot_u35:                             // @xhypot_u35
	.cfi_startproc
// BB#0:
.Lcfi404:
	.cfi_def_cfa_offset 0
	adrp	x8, .LCPI62_0
	ldr	d3, [x8, :lo12:.LCPI62_0]
	adrp	x8, .LCPI62_1
	ldr	d4, [x8, :lo12:.LCPI62_1]
	ptrue	p0.b
	fabs	z0.d, p0/m, z0.d
	fabs	z1.d, p0/m, z1.d
	mov	z5.d, z0.d
	fcmne	p1.d, p0/z, z0.d, z0.d
	fcmne	p2.d, p0/z, z1.d, z1.d
	mov	z4.d, d4
	fmax	z5.d, p0/m, z5.d, z1.d
	orr	p1.b, p0/z, p1.b, p2.b
	fcmeq	p2.d, p0/z, z0.d, z4.d
	fmin	z0.d, p0/m, z0.d, z1.d
	fmov	z2.d, #1.00000000
	fcmeq	p3.d, p0/z, z0.d, #0.0
	fdiv	z0.d, p0/m, z0.d, z5.d
	fmad	z0.d, p0/m, z0.d, z2.d
	mov	z2.d, z5.d
	fsqrt	z0.d, p0/m, z0.d
	fmul	z2.d, p0/m, z2.d, z0.d
	sel	z0.d, p3, z5.d, z2.d
	mov	z2.d, d3
	mov	z0.d, p1/m, z2.d
	fcmeq	p1.d, p0/z, z1.d, z4.d
	orr	p0.b, p0/z, p2.b, p1.b
	mov	z0.d, p0/m, z4.d
	ret
.Lfunc_end62:
	.size	xhypot_u35, .Lfunc_end62-xhypot_u35
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3               // -- Begin function xfmod
.LCPI63_0:
	.xword	4503599627370496        // double 2.2250738585072014E-308
.LCPI63_1:
	.xword	4850376798678024192     // double 18014398509481984
.LCPI63_2:
	.xword	4363988038922010624     // double 5.5511151231257827E-17
.LCPI63_3:
	.xword	-9223372036854775808    // double -0
.LCPI63_4:
	.xword	9221120237041090560     // double NaN
	.text
	.globl	xfmod
	.p2align	2
	.type	xfmod,@function
xfmod:                                  // @xfmod
	.cfi_startproc
// BB#0:
	addvl	sp, sp, #-10
	str	z8, [sp, #9, mul vl]
	str	z9, [sp, #8, mul vl]
	str	z10, [sp, #7, mul vl]
	str	z11, [sp, #6, mul vl]
	str	z12, [sp, #5, mul vl]
	str	z13, [sp, #4, mul vl]
	str	z14, [sp, #3, mul vl]
	str	z15, [sp, #2, mul vl]
	str	z16, [sp, #1, mul vl]
	str	z17, [sp]
.Lcfi405:                               // cfa = SP + 0 + VG * 80
	.cfi_escape 0x0f, 0x0e, 0x11, 0xd0, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi406:                               // cfi(Z8) = SP + 0 + VG * 72
	.cfi_escape 0x10, 0x68, 0x0e, 0x11, 0xc8, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi407:                               // cfi(Z9) = SP + 0 + VG * 64
	.cfi_escape 0x10, 0x69, 0x0e, 0x11, 0xc0, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi408:                               // cfi(Z10) = SP + 0 + VG * 56
	.cfi_escape 0x10, 0x6a, 0x0d, 0x11, 0x38, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi409:                               // cfi(Z11) = SP + 0 + VG * 48
	.cfi_escape 0x10, 0x6b, 0x0d, 0x11, 0x30, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi410:                               // cfi(Z12) = SP + 0 + VG * 40
	.cfi_escape 0x10, 0x6c, 0x0d, 0x11, 0x28, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi411:                               // cfi(Z13) = SP + 0 + VG * 32
	.cfi_escape 0x10, 0x6d, 0x0d, 0x11, 0x20, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi412:                               // cfi(Z14) = SP + 0 + VG * 24
	.cfi_escape 0x10, 0x6e, 0x0d, 0x11, 0x18, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi413:                               // cfi(Z15) = SP + 0 + VG * 16
	.cfi_escape 0x10, 0x6f, 0x0d, 0x11, 0x10, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi414:                               // cfi(Z16) = SP + 0 + VG * 8
	.cfi_escape 0x10, 0x70, 0x0d, 0x11, 0x08, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi415:                               // cfi(Z17) = SP + 0 + VG * 0
	.cfi_escape 0x10, 0x71, 0x06, 0x11, 0x00, 0x92, 0x1f, 0x00, 0x22
	adrp	x8, .LCPI63_0
	adrp	x9, .LCPI63_1
	ldr	d4, [x8, :lo12:.LCPI63_0]
	ldr	d6, [x9, :lo12:.LCPI63_1]
	adrp	x10, .LCPI63_2
	ptrue	p0.b
	ldr	d8, [x10, :lo12:.LCPI63_2]
	fabs	z1.d, p0/m, z1.d
	mov	z4.d, d4
	mov	z12.d, z1.d
	mov	z6.d, d6
	fmov	z2.d, #1.00000000
	fcmgt	p1.d, p0/z, z4.d, z1.d
	fmul	z12.d, p0/m, z12.d, z6.d
	fabs	z9.d, p0/m, z0.d
	mov	z10.d, z2.d
	mov	z8.d, d8
	mov	z1.d, p1/m, z12.d
	mov	z11.d, z9.d
	fmul	z10.d, p0/m, z10.d, z8.d
	mov	z8.d, z1.d
	mov	z3.d, #-1               // =0xffffffffffffffff
	fmul	z11.d, p0/m, z11.d, z6.d
	fdivr	z8.d, p0/m, z8.d, z2.d
	mov	z5.d, #0                // =0x0
	sel	z4.d, p1, z11.d, z9.d
	sel	z6.d, p1, z10.d, z2.d
	mov	z9.d, z1.d
	fcmeq	p1.d, p0/z, z8.d, #0.0
	add	z8.d, p0/m, z8.d, z3.d
	mov	w8, #-1
	cntd	x9
	mov	z7.d, #-2               // =0xfffffffffffffffe
	fneg	z10.d, p0/m, z1.d
	fadd	z9.d, p0/m, z9.d, z9.d
	sel	z11.d, p1, z5.d, z8.d
	ptrue	p1.d
	mov	z12.d, z5.d
	mov	z8.d, z4.d
.LBB63_1:                               // =>This Inner Loop Header: Depth=1
	fcmgt	p2.d, p0/z, z9.d, z8.d
	fcmge	p3.d, p0/z, z8.d, z1.d
	mov	z13.d, z8.d
	and	p2.b, p0/z, p2.b, p3.b
	fcmeq	p3.d, p0/z, z8.d, #0.0
	add	z13.d, p0/m, z13.d, z3.d
	mov	z13.d, p3/m, z5.d
	fmul	z13.d, p0/m, z13.d, z11.d
	mov	z13.d, p2/m, z2.d
	frintz	z13.d, p0/m, z13.d
	and	z13.s, p0/m, z13.s, z7.s
	mov	z15.d, z13.d
	mov	z14.d, z8.d
	fmul	z15.d, p0/m, z15.d, z10.d
	fadd	z14.d, p0/m, z14.d, z15.d
	mov	z16.d, z14.d
	mov	z17.d, z14.d
	fsub	z16.d, p0/m, z16.d, z8.d
	fsub	z17.d, p0/m, z17.d, z16.d
	fnmsb	z13.d, p0/m, z10.d, z15.d
	fsub	z15.d, p0/m, z15.d, z16.d
	fsub	z8.d, p0/m, z8.d, z17.d
	fadd	z8.d, p0/m, z8.d, z15.d
	fadd	z12.d, p0/m, z12.d, z13.d
	mov	z13.d, z8.d
	mov	z8.d, z14.d
	fadd	z13.d, p0/m, z13.d, z12.d
	fadd	z8.d, p0/m, z8.d, z13.d
	fsub	z14.d, p0/m, z14.d, z8.d
	fcmgt	p2.d, p0/z, z1.d, z8.d
	mov	z12.d, z14.d
	cntp	x10, p1, p2.d
	cmp	x10, x9
	fadd	z12.d, p0/m, z12.d, z13.d
	b.eq	.LBB63_3
// BB#2:                                //   in Loop: Header=BB63_1 Depth=1
	add	w8, w8, #1              // =1
	cmp	w8, #19                 // =19
	b.ls	.LBB63_1
.LBB63_3:
	mov	z2.d, z8.d
	adrp	x8, .LCPI63_3
	fadd	z8.d, p0/m, z8.d, z12.d
	fmul	z2.d, p0/m, z2.d, z6.d
	ldr	d6, [x8, :lo12:.LCPI63_3]
	mov	z3.d, #0                // =0x0
	fcmeq	p1.d, p0/z, z8.d, z1.d
	adrp	x8, .LCPI63_4
	mov	z2.d, p1/m, z3.d
	fcmgt	p1.d, p0/z, z1.d, z4.d
	ldr	d4, [x8, :lo12:.LCPI63_4]
	mov	z5.d, z0.d
	mov	z3.d, d6
	and	z5.s, p0/m, z5.s, z3.s
	eor	z2.s, p0/m, z2.s, z5.s
	fcmeq	p0.d, p0/z, z1.d, #0.0
	mov	z1.d, d4
	ldr	z8, [sp, #9, mul vl]
	ldr	z9, [sp, #8, mul vl]
	ldr	z10, [sp, #7, mul vl]
	ldr	z11, [sp, #6, mul vl]
	ldr	z12, [sp, #5, mul vl]
	ldr	z13, [sp, #4, mul vl]
	ldr	z14, [sp, #3, mul vl]
	ldr	z15, [sp, #2, mul vl]
	ldr	z16, [sp, #1, mul vl]
	ldr	z17, [sp]
	sel	z0.d, p1, z0.d, z2.d
	mov	z0.d, p0/m, z1.d
	addvl	sp, sp, #10
	ret
.Lfunc_end63:
	.size	xfmod, .Lfunc_end63-xfmod
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3               // -- Begin function xtgamma_u1
.LCPI64_0:
	.xword	4609176140021203710     // double 1.4426950408889634
.LCPI64_1:
	.xword	-4618953502541336576    // double -0.69314718055966296
.LCPI64_2:
	.xword	-4804251826558276378    // double -2.8235290563031577E-13
.LCPI64_3:
	.xword	4477133192604166620     // double 2.092255183563157E-9
.LCPI64_4:
	.xword	4460259295602612556     // double 1.6024722197099321E-10
.LCPI64_5:
	.xword	4493156822010575542     // double 2.5052300237826445E-8
.LCPI64_6:
	.xword	4508805044344813148     // double 2.7557248009021353E-7
.LCPI64_7:
	.xword	4523617214214796886     // double 2.7557318923860444E-6
.LCPI64_8:
	.xword	4537941361687982263     // double 2.4801587356058151E-5
.LCPI64_9:
	.xword	4551452160554094594     // double 1.9841269841480719E-4
.LCPI64_10:
	.xword	4564047942368970188     // double 0.0013888888888867633
.LCPI64_11:
	.xword	4575957461383581977     // double 0.008333333333333347
.LCPI64_12:
	.xword	4586165620538955098     // double 0.041666666666666699
.LCPI64_13:
	.xword	4595172819793696085     // double 0.16666666666666666
.LCPI64_14:
	.xword	-4571364728013586432    // double -1000
.LCPI64_15:
	.xword	-4503599627370496       // double -Inf
.LCPI64_16:
	.xword	4467570830351532032     // double 4.6566128730773926E-10
.LCPI64_17:
	.xword	-4476578029606273024    // double -2147483648
.LCPI64_18:
	.xword	4845873199050653696     // double 9007199254740992
.LCPI64_19:
	.xword	9218868437227405312     // double +Inf
.LCPI64_20:
	.xword	9221120237041090560     // double NaN
.LCPI64_21:
	.xword	-9218868437227405312    // double -2.2250738585072014E-308
.LCPI64_22:
	.xword	4641240890982006784     // double 200
.LCPI64_23:
	.xword	-9223372036854775808    // double -0
	.text
	.globl	xtgamma_u1
	.p2align	2
	.type	xtgamma_u1,@function
xtgamma_u1:                             // @xtgamma_u1
	.cfi_startproc
// BB#0:
	addvl	sp, sp, #-25
	str	z8, [sp, #24, mul vl]
	str	z9, [sp, #23, mul vl]
	str	z10, [sp, #22, mul vl]
	str	z11, [sp, #21, mul vl]
	str	z12, [sp, #20, mul vl]
	str	z13, [sp, #19, mul vl]
	str	z14, [sp, #18, mul vl]
	str	z15, [sp, #17, mul vl]
	str	z16, [sp, #16, mul vl]
	str	z17, [sp, #15, mul vl]
	str	z18, [sp, #14, mul vl]
	str	z19, [sp, #13, mul vl]
	str	z20, [sp, #12, mul vl]
	str	z21, [sp, #11, mul vl]
	str	z22, [sp, #10, mul vl]
	str	z23, [sp, #9, mul vl]
	str	z24, [sp, #8, mul vl]
	str	z25, [sp, #7, mul vl]
	str	z26, [sp, #6, mul vl]
	str	z27, [sp, #5, mul vl]
	str	z28, [sp, #4, mul vl]
	str	z29, [sp, #3, mul vl]
	str	z30, [sp, #2, mul vl]
	str	z31, [sp, #1, mul vl]
	addvl	sp, sp, #-3
	str	p4, [sp, #23, mul vl]
	str	p5, [sp, #22, mul vl]
	str	p6, [sp, #21, mul vl]
	str	p7, [sp, #20, mul vl]
	str	p8, [sp, #19, mul vl]
	str	p9, [sp, #18, mul vl]
	str	p10, [sp, #17, mul vl]
	str	p11, [sp, #16, mul vl]
	str	p12, [sp, #15, mul vl]
	str	p13, [sp, #14, mul vl]
	str	p14, [sp, #13, mul vl]
	str	p15, [sp, #12, mul vl]
	str	x28, [sp, #-16]!        // 8-byte Folded Spill
	stp	x29, x30, [sp, #16]     // 8-byte Folded Spill
	add	x29, sp, #16            // =16
.Lcfi416:
	.cfi_def_cfa w29, 16
.Lcfi417:
	.cfi_offset w30, -8
.Lcfi418:
	.cfi_offset w29, -16
.Lcfi419:
	.cfi_offset w28, -32
.Lcfi420:                               // cfi(Z8) = CFA + -16 + VG * 216
	.cfi_escape 0x10, 0x68, 0x0e, 0x11, 0xd8, 0x01, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi421:                               // cfi(Z9) = CFA + -16 + VG * 208
	.cfi_escape 0x10, 0x69, 0x0e, 0x11, 0xd0, 0x01, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi422:                               // cfi(Z10) = CFA + -16 + VG * 200
	.cfi_escape 0x10, 0x6a, 0x0e, 0x11, 0xc8, 0x01, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi423:                               // cfi(Z11) = CFA + -16 + VG * 192
	.cfi_escape 0x10, 0x6b, 0x0e, 0x11, 0xc0, 0x01, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi424:                               // cfi(Z12) = CFA + -16 + VG * 184
	.cfi_escape 0x10, 0x6c, 0x0e, 0x11, 0xb8, 0x01, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi425:                               // cfi(Z13) = CFA + -16 + VG * 176
	.cfi_escape 0x10, 0x6d, 0x0e, 0x11, 0xb0, 0x01, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi426:                               // cfi(Z14) = CFA + -16 + VG * 168
	.cfi_escape 0x10, 0x6e, 0x0e, 0x11, 0xa8, 0x01, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi427:                               // cfi(Z15) = CFA + -16 + VG * 160
	.cfi_escape 0x10, 0x6f, 0x0e, 0x11, 0xa0, 0x01, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi428:                               // cfi(Z16) = CFA + -16 + VG * 152
	.cfi_escape 0x10, 0x70, 0x0e, 0x11, 0x98, 0x01, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi429:                               // cfi(Z17) = CFA + -16 + VG * 144
	.cfi_escape 0x10, 0x71, 0x0e, 0x11, 0x90, 0x01, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi430:                               // cfi(Z18) = CFA + -16 + VG * 136
	.cfi_escape 0x10, 0x72, 0x0e, 0x11, 0x88, 0x01, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi431:                               // cfi(Z19) = CFA + -16 + VG * 128
	.cfi_escape 0x10, 0x73, 0x0e, 0x11, 0x80, 0x01, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi432:                               // cfi(Z20) = CFA + -16 + VG * 120
	.cfi_escape 0x10, 0x74, 0x0e, 0x11, 0xf8, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi433:                               // cfi(Z21) = CFA + -16 + VG * 112
	.cfi_escape 0x10, 0x75, 0x0e, 0x11, 0xf0, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi434:                               // cfi(Z22) = CFA + -16 + VG * 104
	.cfi_escape 0x10, 0x76, 0x0e, 0x11, 0xe8, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi435:                               // cfi(Z23) = CFA + -16 + VG * 96
	.cfi_escape 0x10, 0x77, 0x0e, 0x11, 0xe0, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi436:                               // cfi(Z24) = CFA + -16 + VG * 88
	.cfi_escape 0x10, 0x78, 0x0e, 0x11, 0xd8, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi437:                               // cfi(Z25) = CFA + -16 + VG * 80
	.cfi_escape 0x10, 0x79, 0x0e, 0x11, 0xd0, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi438:                               // cfi(Z26) = CFA + -16 + VG * 72
	.cfi_escape 0x10, 0x7a, 0x0e, 0x11, 0xc8, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi439:                               // cfi(Z27) = CFA + -16 + VG * 64
	.cfi_escape 0x10, 0x7b, 0x0e, 0x11, 0xc0, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi440:                               // cfi(Z28) = CFA + -16 + VG * 56
	.cfi_escape 0x10, 0x7c, 0x0d, 0x11, 0x38, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi441:                               // cfi(Z29) = CFA + -16 + VG * 48
	.cfi_escape 0x10, 0x7d, 0x0d, 0x11, 0x30, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi442:                               // cfi(Z30) = CFA + -16 + VG * 40
	.cfi_escape 0x10, 0x7e, 0x0d, 0x11, 0x28, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi443:                               // cfi(Z31) = CFA + -16 + VG * 32
	.cfi_escape 0x10, 0x7f, 0x0d, 0x11, 0x20, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi444:                               // cfi(P4) = CFA + -16 + VG * 23
	.cfi_escape 0x10, 0x34, 0x0d, 0x11, 0x17, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi445:                               // cfi(P5) = CFA + -16 + VG * 22
	.cfi_escape 0x10, 0x35, 0x0d, 0x11, 0x16, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi446:                               // cfi(P6) = CFA + -16 + VG * 21
	.cfi_escape 0x10, 0x36, 0x0d, 0x11, 0x15, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi447:                               // cfi(P7) = CFA + -16 + VG * 20
	.cfi_escape 0x10, 0x37, 0x0d, 0x11, 0x14, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi448:                               // cfi(P8) = CFA + -16 + VG * 19
	.cfi_escape 0x10, 0x38, 0x0d, 0x11, 0x13, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi449:                               // cfi(P9) = CFA + -16 + VG * 18
	.cfi_escape 0x10, 0x39, 0x0d, 0x11, 0x12, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi450:                               // cfi(P10) = CFA + -16 + VG * 17
	.cfi_escape 0x10, 0x3a, 0x0d, 0x11, 0x11, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi451:                               // cfi(P11) = CFA + -16 + VG * 16
	.cfi_escape 0x10, 0x3b, 0x0d, 0x11, 0x10, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi452:                               // cfi(P12) = CFA + -16 + VG * 15
	.cfi_escape 0x10, 0x3c, 0x0d, 0x11, 0x0f, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi453:                               // cfi(P13) = CFA + -16 + VG * 14
	.cfi_escape 0x10, 0x3d, 0x0d, 0x11, 0x0e, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi454:                               // cfi(P14) = CFA + -16 + VG * 13
	.cfi_escape 0x10, 0x3e, 0x0d, 0x11, 0x0d, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi455:                               // cfi(P15) = CFA + -16 + VG * 12
	.cfi_escape 0x10, 0x3f, 0x0d, 0x11, 0x0c, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
	str	z0, [x29, #3, mul vl]   // 16-byte Folded Spill
	bl	gammak
	adrp	x8, .LCPI64_0
	ldr	d6, [x8, :lo12:.LCPI64_0]
	adrp	x8, .LCPI64_1
	ldr	d9, [x8, :lo12:.LCPI64_1]
	adrp	x8, .LCPI64_2
	ldr	d10, [x8, :lo12:.LCPI64_2]
	adrp	x8, .LCPI64_3
	ldr	d7, [x8, :lo12:.LCPI64_3]
	adrp	x8, .LCPI64_4
	ldr	d8, [x8, :lo12:.LCPI64_4]
	adrp	x8, .LCPI64_16
	mov	z6.d, d6
	ldr	z16, [x29, #3, mul vl]  // 16-byte Folded Reload
	mov	z12.d, d9
	ldr	d9, [x8, :lo12:.LCPI64_16]
	adrp	x8, .LCPI64_18
	ldr	d13, [x8, :lo12:.LCPI64_18]
	adrp	x8, .LCPI64_19
	ldr	d14, [x8, :lo12:.LCPI64_19]
	adrp	x8, .LCPI64_21
	ldr	d15, [x8, :lo12:.LCPI64_21]
	ptrue	p0.b
	mov	z17.d, z16.d
	mov	z11.d, z16.d
	mov	z10.d, d10
	mov	z9.d, d9
	mov	z13.d, d13
	adrp	x8, .LCPI64_22
	fabs	z16.d, p0/m, z17.d
	fcmgt	p3.d, p0/z, z16.d, z13.d
	ldr	d13, [x8, :lo12:.LCPI64_22]
	adrp	x8, .LCPI64_17
	fmul	z11.d, p0/m, z11.d, z9.d
	mov	z9.d, d14
	mov	z14.d, d15
	ldr	d15, [x8, :lo12:.LCPI64_17]
	fcmeq	p1.d, p0/z, z16.d, z9.d
	mov	z13.d, d13
	fcmeq	p5.d, p0/z, z17.d, z17.d
	adrp	x8, .LCPI64_5
	fcmgt	p4.d, p0/z, z17.d, z13.d
	mov	z13.d, d15
	bic	p5.b, p0/z, p5.b, p1.b
	fcmeq	p1.d, p0/z, z17.d, #0.0
	frintz	z11.d, p0/m, z11.d
	fcmge	p2.d, p0/z, z17.d, z14.d
	ldr	d14, [x8, :lo12:.LCPI64_5]
	adrp	x8, .LCPI64_6
	orr	p1.b, p0/z, p1.b, p4.b
	fcmeq	p4.d, p0/z, z17.d, z9.d
	fmad	z13.d, p0/m, z11.d, z17.d
	ldr	d15, [x8, :lo12:.LCPI64_6]
	adrp	x8, .LCPI64_14
	orr	p4.b, p0/z, p4.b, p5.b
	frintz	z11.d, p0/m, z13.d
	and	p2.b, p0/z, p4.b, p2.b
	fcmeq	p4.d, p0/z, z11.d, z13.d
	ldr	d11, [x8, :lo12:.LCPI64_14]
	adrp	x8, .LCPI64_15
	ldr	d13, [x8, :lo12:.LCPI64_15]
	mov	z5.d, z0.d
	mov	z16.d, z17.d
	fadd	z5.d, p0/m, z5.d, z1.d
	mov	z7.d, d7
	mov	z8.d, d8
	orr	p3.b, p0/z, p4.b, p3.b
	fcmlt	p6.d, p0/z, z16.d, #0.0
	fmul	z5.d, p0/m, z5.d, z6.d
	mov	z6.d, d11
	mov	z11.d, d13
	and	p4.b, p0/z, p5.b, p6.b
	and	p3.b, p0/z, p6.b, p3.b
	fcmeq	p5.d, p0/z, z16.d, z11.d
	orr	p3.b, p0/z, p5.b, p3.b
	fcmgt	p5.d, p0/z, z6.d, z0.d
	frinta	z6.d, p0/m, z5.d
	mov	z13.d, z6.d
	mov	z4.d, z0.d
	fmul	z13.d, p0/m, z13.d, z12.d
	fadd	z4.d, p0/m, z4.d, z13.d
	mov	z5.d, z4.d
	frinta	z11.d, p0/m, z6.d
	fmul	z6.d, p0/m, z6.d, z10.d
	mov	z10.d, z4.d
	fsub	z5.d, p0/m, z5.d, z0.d
	fsub	z10.d, p0/m, z10.d, z5.d
	fsub	z13.d, p0/m, z13.d, z5.d
	mov	z5.d, z4.d
	adrp	x8, .LCPI64_7
	fadd	z5.d, p0/m, z5.d, z6.d
	fmad	z8.d, p0/m, z5.d, z7.d
	ldr	d7, [x8, :lo12:.LCPI64_7]
	adrp	x8, .LCPI64_8
	fsub	z0.d, p0/m, z0.d, z10.d
	mov	z10.d, d14
	ldr	d12, [x8, :lo12:.LCPI64_8]
	adrp	x8, .LCPI64_9
	fmad	z8.d, p0/m, z5.d, z10.d
	mov	z10.d, z5.d
	ldr	d14, [x8, :lo12:.LCPI64_9]
	adrp	x8, .LCPI64_10
	fadd	z0.d, p0/m, z0.d, z13.d
	mov	z13.d, z5.d
	fsub	z10.d, p0/m, z10.d, z4.d
	fsub	z13.d, p0/m, z13.d, z10.d
	fsub	z6.d, p0/m, z6.d, z10.d
	mov	z10.d, d15
	ldr	d15, [x8, :lo12:.LCPI64_10]
	adrp	x8, .LCPI64_11
	fmad	z8.d, p0/m, z5.d, z10.d
	mov	z7.d, d7
	ldr	d10, [x8, :lo12:.LCPI64_11]
	adrp	x8, .LCPI64_12
	fadd	z0.d, p0/m, z0.d, z1.d
	mov	z1.d, d12
	ldr	d12, [x8, :lo12:.LCPI64_12]
	fmad	z8.d, p0/m, z5.d, z7.d
	fsub	z4.d, p0/m, z4.d, z13.d
	mov	z7.d, d14
	fmad	z8.d, p0/m, z5.d, z1.d
	fadd	z4.d, p0/m, z4.d, z6.d
	mov	z6.d, d15
	fmad	z8.d, p0/m, z5.d, z7.d
	adrp	x8, .LCPI64_13
	mov	z10.d, d10
	fmad	z8.d, p0/m, z5.d, z6.d
	ldr	d14, [x8, :lo12:.LCPI64_13]
	mov	z1.d, d12
	fmad	z8.d, p0/m, z5.d, z10.d
	fadd	z4.d, p0/m, z4.d, z0.d
	mov	z0.d, z5.d
	fmad	z8.d, p0/m, z5.d, z1.d
	mov	z7.d, z5.d
	fmul	z0.d, p0/m, z0.d, z8.d
	mov	z1.d, z4.d
	fnmsb	z7.d, p0/m, z8.d, z0.d
	mov	z12.d, d14
	fmad	z1.d, p0/m, z8.d, z7.d
	mov	z8.d, z0.d
	mov	z6.d, z5.d
	fadd	z8.d, p0/m, z8.d, z12.d
	mov	z10.d, z5.d
	fmul	z6.d, p0/m, z6.d, z8.d
	mov	z7.d, z4.d
	fnmsb	z10.d, p0/m, z8.d, z6.d
	fmad	z7.d, p0/m, z8.d, z10.d
	mov	z10.d, z8.d
	fsub	z8.d, p0/m, z8.d, z0.d
	fsub	z10.d, p0/m, z10.d, z8.d
	fsub	z12.d, p0/m, z12.d, z8.d
	fsub	z0.d, p0/m, z0.d, z10.d
	mov	z10.d, z5.d
	fadd	z0.d, p0/m, z0.d, z12.d
	mov	z12.d, z5.d
	fadd	z0.d, p0/m, z0.d, z1.d
	mov	z1.d, z5.d
	fmul	z10.d, p0/m, z10.d, z10.d
	fadd	z12.d, p0/m, z12.d, z12.d
	fnmsb	z1.d, p0/m, z1.d, z10.d
	mov	z8.d, z5.d
	fmad	z12.d, p0/m, z4.d, z1.d
	mov	z1.d, z6.d
	fmad	z8.d, p0/m, z0.d, z7.d
	mov	z0.d, z10.d
	fadd	z1.d, p0/m, z1.d, #0.5
	mov	z7.d, z10.d
	fmul	z0.d, p0/m, z0.d, z1.d
	fnmsb	z7.d, p0/m, z1.d, z0.d
	fmad	z12.d, p0/m, z1.d, z7.d
	mov	z7.d, z1.d
	fsub	z1.d, p0/m, z1.d, z6.d
	fmov	z13.d, #0.50000000
	fsub	z7.d, p0/m, z7.d, z1.d
	fsub	z13.d, p0/m, z13.d, z1.d
	fsub	z6.d, p0/m, z6.d, z7.d
	fadd	z6.d, p0/m, z6.d, z13.d
	orr	w8, wzr, #0x3ff
	fadd	z6.d, p0/m, z6.d, z8.d
	fcvtzs	z11.s, p0/m, z11.d
	mov	z8.s, w8
	fmad	z10.d, p0/m, z6.d, z12.d
	mov	z12.d, z11.d
	mov	z6.d, z8.d
	asr	z12.s, p0/m, z12.s, #1
	fmov	z1.d, #1.00000000
	add	z6.s, p0/m, z6.s, z12.s
	sub	z11.s, p0/m, z11.s, z12.s
	mov	z12.d, z5.d
	mov	z7.d, z1.d
	fadd	z12.d, p0/m, z12.d, z0.d
	fadd	z7.d, p0/m, z7.d, z12.d
	fsub	z1.d, p0/m, z1.d, z7.d
	add	z8.s, p0/m, z8.s, z11.s
	mov	z11.d, z12.d
	fadd	z1.d, p0/m, z1.d, z12.d
	fsub	z12.d, p0/m, z12.d, z5.d
	fsub	z11.d, p0/m, z11.d, z12.d
	lsl	z6.d, p0/m, z6.d, #32
	fsub	z0.d, p0/m, z0.d, z12.d
	fsub	z5.d, p0/m, z5.d, z11.d
	lsl	z6.s, p0/m, z6.s, #20
	lsl	z8.d, p0/m, z8.d, #32
	fadd	z5.d, p0/m, z5.d, z0.d
	lsl	z8.s, p0/m, z8.s, #20
	fmul	z7.d, p0/m, z7.d, z6.d
	fadd	z4.d, p0/m, z4.d, z10.d
	mov	z11.d, #0               // =0x0
	fmul	z7.d, p0/m, z7.d, z8.d
	fadd	z5.d, p0/m, z5.d, z4.d
	mov	z7.d, p5/m, z11.d
	fadd	z1.d, p0/m, z1.d, z5.d
	mov	z10.d, z7.d
	fmul	z1.d, p0/m, z1.d, z6.d
	mov	z4.d, z7.d
	fmul	z10.d, p0/m, z10.d, z2.d
	fmul	z1.d, p0/m, z1.d, z8.d
	fnmsb	z4.d, p0/m, z2.d, z10.d
	mov	z1.d, p5/m, z11.d
	adrp	x8, .LCPI64_20
	fmad	z1.d, p0/m, z2.d, z4.d
	ldr	d0, [x8, :lo12:.LCPI64_20]
	fmad	z7.d, p0/m, z3.d, z1.d
	adrp	x8, .LCPI64_23
	fadd	z10.d, p0/m, z10.d, z7.d
	ldr	d12, [x8, :lo12:.LCPI64_23]
	fcmne	p5.d, p0/z, z10.d, z10.d
	and	p4.b, p0/z, p4.b, p5.b
	mov	z0.d, d0
	orr	p3.b, p0/z, p3.b, p4.b
	sel	z0.d, p3, z0.d, z10.d
	mov	z1.d, d12
	fcmne	p3.d, p0/z, z0.d, z0.d
	ldp	x29, x30, [sp, #16]     // 8-byte Folded Reload
	and	z16.s, p0/m, z16.s, z1.s
	orr	p1.b, p0/z, p1.b, p3.b
	and	p1.b, p0/z, p2.b, p1.b
	eor	z9.s, p0/m, z9.s, z16.s
	mov	z0.d, p1/m, z9.d
	ldr	x28, [sp], #16          // 8-byte Folded Reload
	ldr	p4, [sp, #23, mul vl]
	ldr	p5, [sp, #22, mul vl]
	ldr	p6, [sp, #21, mul vl]
	ldr	p7, [sp, #20, mul vl]
	ldr	p8, [sp, #19, mul vl]
	ldr	p9, [sp, #18, mul vl]
	ldr	p10, [sp, #17, mul vl]
	ldr	p11, [sp, #16, mul vl]
	ldr	p12, [sp, #15, mul vl]
	ldr	p13, [sp, #14, mul vl]
	ldr	p14, [sp, #13, mul vl]
	ldr	p15, [sp, #12, mul vl]
	ldr	z8, [sp, #27, mul vl]
	ldr	z9, [sp, #26, mul vl]
	ldr	z10, [sp, #25, mul vl]
	ldr	z11, [sp, #24, mul vl]
	ldr	z12, [sp, #23, mul vl]
	ldr	z13, [sp, #22, mul vl]
	ldr	z14, [sp, #21, mul vl]
	ldr	z15, [sp, #20, mul vl]
	ldr	z16, [sp, #19, mul vl]
	ldr	z17, [sp, #18, mul vl]
	ldr	z18, [sp, #17, mul vl]
	ldr	z19, [sp, #16, mul vl]
	ldr	z20, [sp, #15, mul vl]
	ldr	z21, [sp, #14, mul vl]
	ldr	z22, [sp, #13, mul vl]
	ldr	z23, [sp, #12, mul vl]
	ldr	z24, [sp, #11, mul vl]
	ldr	z25, [sp, #10, mul vl]
	ldr	z26, [sp, #9, mul vl]
	ldr	z27, [sp, #8, mul vl]
	ldr	z28, [sp, #7, mul vl]
	ldr	z29, [sp, #6, mul vl]
	ldr	z30, [sp, #5, mul vl]
	ldr	z31, [sp, #4, mul vl]
	addvl	sp, sp, #28
	ret
.Lfunc_end64:
	.size	xtgamma_u1, .Lfunc_end64-xtgamma_u1
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3               // -- Begin function gammak
.LCPI65_0:
	.xword	28843068552705937       // double 1.0E-306
.LCPI65_1:
	.xword	4607632778762754458     // double 1.1000000000000001
.LCPI65_2:
	.xword	4612361558371493478     // double 2.2999999999999998
.LCPI65_3:
	.xword	4499938007948547471     // double 7.0748160008646093E-8
.LCPI65_4:
	.xword	4628990865731894945     // double 29.479167728276142
.LCPI65_5:
	.xword	-4583651061041902579    // double -156.80141270402274
.LCPI65_6:
	.xword	4511172875794430198     // double 4.0092443330087304E-7
.LCPI65_7:
	.xword	4638712752025651385     // double 128.14596918278201
.LCPI65_8:
	.xword	4607726473740378146     // double 1.1208044642899115
.LCPI65_9:
	.xword	4517518629147204198     // double 1.0401146416282469E-6
.LCPI65_10:
	.xword	4643312448339715962     // double 261.7544025784515
.LCPI65_11:
	.xword	4623732013342670336     // double 13.397985455142589
.LCPI65_12:
	.xword	4519729804099124960     // double 1.5083491507333292E-6
.LCPI65_13:
	.xword	4644490207952558079     // double 328.70228556857904
.LCPI65_14:
	.xword	-4630309571905774700    // double -0.11654627659946321
.LCPI65_15:
	.xword	4518689910307445488     // double 1.288143074933901E-6
.LCPI65_16:
	.xword	4643665350832152325     // double 281.81458677303482
.LCPI65_17:
	.xword	-4614425102797125273    // double -1.3918010932653375
.LCPI65_18:
	.xword	4512561106878963199     // double 4.7441677498849939E-7
.LCPI65_19:
	.xword	4640286234873123387     // double 172.86704146735596
.LCPI65_20:
	.xword	4579832880030872457     // double 0.015056113040026424
.LCPI65_21:
	.xword	-4723826929566639415    // double -6.5548163065424899E-8
.LCPI65_22:
	.xword	4635153104983663610     // double 77.487357640304168
.LCPI65_23:
	.xword	4595636634724895684     // double 0.17954011706123485
.LCPI65_24:
	.xword	-4713748081893641033    // double -3.1892524714525998E-7
.LCPI65_25:
	.xword	4627766280333013118     // double 25.128566430809308
.LCPI65_26:
	.xword	-4655503103197131491    // double -0.0024817436002649977
.LCPI65_27:
	.xword	4504229745673225844     // double 1.3588838214703554E-7
.LCPI65_28:
	.xword	4618178849122471796     // double 5.7667921061400769
.LCPI65_29:
	.xword	-4639203983214410053    // double -0.029527880945699119
.LCPI65_30:
	.xword	-4711566955297425034    // double -4.343931277157336E-7
.LCPI65_31:
	.xword	4604723701528390427     // double 0.72702754739961806
.LCPI65_32:
	.xword	4558121363887046255     // double 5.4016476789260452E-4
.LCPI65_33:
	.xword	4517199226922736710     // double 9.7247858974067796E-7
.LCPI65_34:
	.xword	4590714887236699823     // double 0.083967091245791478
.LCPI65_35:
	.xword	4574032596866580507     // double 0.0064033628338080696
.LCPI65_36:
	.xword	-4701452149379134118    // double -2.036886057225966E-6
.LCPI65_37:
	.xword	-4632790564581178452    // double -0.082115586697468046
.LCPI65_38:
	.xword	-4673244221023164097    // double -1.6251626278391583E-4
.LCPI65_39:
	.xword	4526777181759564724     // double 4.3733631418197258E-6
.LCPI65_40:
	.xword	4589585112579564335     // double 0.068288318283418845
.LCPI65_41:
	.xword	-4656900424698860322    // double -0.0019144384985654776
.LCPI65_42:
	.xword	-4691682047663757122    // double -9.4399512683040086E-6
.LCPI65_43:
	.xword	-4633150187697410354    // double -0.077124813399616715
.LCPI65_44:
	.xword	4544944698862146538     // double 7.2048954160200109E-5
.LCPI65_45:
	.xword	4536673903005821641     // double 2.0507270303763898E-5
.LCPI65_46:
	.xword	4590672216818055370     // double 0.083374920230173149
.LCPI65_47:
	.xword	4560882232296793744     // double 8.3949872067208726E-4
.LCPI65_48:
	.xword	-4681617274913155367    // double -4.492620183431184E-5
.LCPI65_49:
	.xword	-4632154003283410230    // double -0.090949649314562425
.LCPI65_50:
	.xword	-4680614995829692655    // double -5.1717909082605919E-5
.LCPI65_51:
	.xword	4546967093496363901     // double 9.9457512360718759E-5
.LCPI65_52:
	.xword	4591877359262876601     // double 0.10009963135759294
.LCPI65_53:
	.xword	-4664771042223752376    // double -5.9216643735369393E-4
.LCPI65_54:
	.xword	-4671007055348405473    // double -2.2315475990349832E-4
.LCPI65_55:
	.xword	-4630685135397393127    // double -0.11133428615442077
.LCPI65_56:
	.xword	4544773452824428600     // double 6.9728137583658571E-5
.LCPI65_57:
	.xword	4557840094913820549     // double 5.0966952471019676E-4
.LCPI65_58:
	.xword	4593689982618372312     // double 0.12550966732130209
.LCPI65_59:
	.xword	4560370708704981700     // double 7.8403922172006662E-4
.LCPI65_60:
	.xword	-4660228607417970486    // double -0.001192753911667887
.LCPI65_61:
	.xword	-4629014072072395933    // double -0.14404989678430544
.LCPI65_62:
	.xword	-4670773986871760807    // double -2.2947209362139917E-4
.LCPI65_63:
	.xword	4568811485565514336     // double 0.0028905103307422103
.LCPI65_64:
	.xword	4595276961403928110     // double 0.16955717700419498
.LCPI65_65:
	.xword	-4655042894840023864    // double -0.0026813271604938273
.LCPI65_66:
	.xword	-4648207054096762857    // double -0.0073855510286744619
.LCPI65_67:
	.xword	-4626732164641571832    // double -0.20738555102840928
.LCPI65_68:
	.xword	4570152821863859996     // double 0.003472222222222222
.LCPI65_69:
	.xword	4581589235563070597     // double 0.020580808427784553
.LCPI65_70:
	.xword	4598545970429941779     // double 0.27058080842778159
.LCPI65_71:
	.xword	4590669220166325589     // double 0.083333333333333329
.LCPI65_72:
	.xword	4608683618675807573     // double 1.3333333333333333
.LCPI65_73:
	.xword	3256102530588868608     // double 4.9090934652977266E-91
.LCPI65_74:
	.xword	5958262307011166208     // double 2.0370359763344861E+90
.LCPI65_75:
	.xword	4593913007051590251     // double 0.13169983884161537
.LCPI65_76:
	.xword	4594161768783599456     // double 0.13860436390467168
.LCPI65_77:
	.xword	4594713362620225905     // double 0.15391416834627195
.LCPI65_78:
	.xword	4595718650926319658     // double 0.18181652394156461
.LCPI65_79:
	.xword	4597174420496535440     // double 0.22222224632662035
.LCPI65_80:
	.xword	4598818590916955404     // double 0.28571428551113409
.LCPI65_81:
	.xword	4600877379321715179     // double 0.40000000000091401
.LCPI65_82:
	.xword	4604180019048437061     // double 0.66666666666666485
.LCPI65_83:
	.xword	4604418534313441775     // double 0.69314718055994529
.LCPI65_84:
	.xword	4358002977218854975     // double 2.3190468138462996E-17
.LCPI65_85:
	.xword	4606452282016710325     // double 0.91893853320467278
.LCPI65_86:
	.xword	-4862098305133316641    // double -3.8782941580672414E-17
.LCPI65_87:
	.xword	-4633854371424799225    // double -0.067352301053198102
.LCPI65_88:
	.xword	-4622482306242006312    // double -0.40068563438653149
.LCPI65_89:
	.xword	4599480669564178342     // double 0.3224670334241132
.LCPI65_90:
	.xword	4605583343995783123     // double 0.8224670334241132
.LCPI65_91:
	.xword	4601287825413936078     // double 0.42278433509846713
.LCPI65_92:
	.xword	-4619997720802773479    // double -0.57721566490153287
.LCPI65_93:
	.xword	4607834224259998141     // double 1.1447298858494002
.LCPI65_94:
	.xword	4352636623659028616     // double 1.0265951162707826E-17
.LCPI65_95:
	.xword	4635553524532024912     // double 83.177661667193433
.LCPI65_96:
	.xword	4391159626268341278     // double 3.6710345963156851E-15
.LCPI65_97:
	.xword	4481081629233643520     // double 3.7252902984619141E-9
.LCPI65_98:
	.xword	4733283208366391296     // double 268435456
.LCPI65_99:
	.xword	-4821442551509016299    // double -2.024611207851824E-14
.LCPI65_100:
	.xword	4382541452445283595     // double 9.9448038762684377E-16
.LCPI65_101:
	.xword	4440143510975015736     // double 6.9482183058017946E-12
.LCPI65_102:
	.xword	-4802123692345199488    // double -3.897962260629328E-13
.LCPI65_103:
	.xword	-4747303679008710624    // double -1.7572474995285318E-9
.LCPI65_104:
	.xword	4458455022030039826     // double 1.1501158253999604E-10
.LCPI65_105:
	.xword	4509518862318466248     // double 3.1336168896686839E-7
.LCPI65_106:
	.xword	-4730348477982289555    // double -2.4611369501044697E-8
.LCPI65_107:
	.xword	-4682849517070797703    // double -3.6576204182161552E-5
.LCPI65_108:
	.xword	4525589105766150571     // double 3.5908604485905275E-6
.LCPI65_109:
	.xword	4567888881436175070     // double 0.0024903945701927185
.LCPI65_110:
	.xword	-4668722924302319624    // double -3.2599188692738991E-4
.LCPI65_111:
	.xword	-4632889288853963181    // double -0.080745512188280785
.LCPI65_112:
	.xword	4580226925013457604     // double 0.015854344243815502
.LCPI65_113:
	.xword	4346167154459017216     // double 3.618524750670371E-18
.LCPI65_114:
	.xword	-4885473209836634112    // double -1.0469327228063152E-18
.LCPI65_115:
	.xword	4605249457297304856     // double 0.78539816339744828
.LCPI65_116:
	.xword	-4624144323598989858    // double -0.30842513753404244
.LCPI65_117:
	.xword	4359950632224817152     // double 3.06287113727155E-17
.LCPI65_118:
	.xword	-4866544017652842496    // double -1.9569849213363355E-17
.LCPI65_119:
	.xword	-9223372036854775808    // double -0
.LCPI65_120:
	.xword	5147614374084476928     // double 1.3292279957849159E+36
	.text
	.p2align	2
	.type	gammak,@function
gammak:                                 // @gammak
	.cfi_startproc
// BB#0:
	addvl	sp, sp, #-32
	addvl	sp, sp, #-9
	str	z8, [sp, #40, mul vl]
	str	z9, [sp, #39, mul vl]
	str	z10, [sp, #38, mul vl]
	str	z11, [sp, #37, mul vl]
	str	z12, [sp, #36, mul vl]
	str	z13, [sp, #35, mul vl]
	str	z14, [sp, #34, mul vl]
	str	z15, [sp, #33, mul vl]
	str	z16, [sp, #32, mul vl]
	str	z17, [sp, #31, mul vl]
	str	z18, [sp, #30, mul vl]
	str	z19, [sp, #29, mul vl]
	str	z20, [sp, #28, mul vl]
	str	z21, [sp, #27, mul vl]
	str	z22, [sp, #26, mul vl]
	str	z23, [sp, #25, mul vl]
	str	z24, [sp, #24, mul vl]
	str	z25, [sp, #23, mul vl]
	str	z26, [sp, #22, mul vl]
	str	z27, [sp, #21, mul vl]
	str	z28, [sp, #20, mul vl]
	str	z29, [sp, #19, mul vl]
	str	z30, [sp, #18, mul vl]
	str	z31, [sp, #17, mul vl]
	addvl	sp, sp, #-1
	str	p4, [sp, #7, mul vl]
	str	p5, [sp, #6, mul vl]
	str	p6, [sp, #5, mul vl]
	str	x28, [sp, #-16]!        // 8-byte Folded Spill
.Lcfi456:                               // cfa = SP + 16 + VG * 336
	.cfi_escape 0x0f, 0x0e, 0x11, 0xd0, 0x02, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x10, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi457:                               // cfi(X28) = SP + 0
	.cfi_escape 0x10, 0x1c, 0x06, 0x11, 0x00, 0x92, 0x1f, 0x00, 0x22
.Lcfi458:                               // cfi(Z8) = SP + 16 + VG * 328
	.cfi_escape 0x10, 0x68, 0x0e, 0x11, 0xc8, 0x02, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x10, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi459:                               // cfi(Z9) = SP + 16 + VG * 320
	.cfi_escape 0x10, 0x69, 0x0e, 0x11, 0xc0, 0x02, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x10, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi460:                               // cfi(Z10) = SP + 16 + VG * 312
	.cfi_escape 0x10, 0x6a, 0x0e, 0x11, 0xb8, 0x02, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x10, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi461:                               // cfi(Z11) = SP + 16 + VG * 304
	.cfi_escape 0x10, 0x6b, 0x0e, 0x11, 0xb0, 0x02, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x10, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi462:                               // cfi(Z12) = SP + 16 + VG * 296
	.cfi_escape 0x10, 0x6c, 0x0e, 0x11, 0xa8, 0x02, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x10, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi463:                               // cfi(Z13) = SP + 16 + VG * 288
	.cfi_escape 0x10, 0x6d, 0x0e, 0x11, 0xa0, 0x02, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x10, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi464:                               // cfi(Z14) = SP + 16 + VG * 280
	.cfi_escape 0x10, 0x6e, 0x0e, 0x11, 0x98, 0x02, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x10, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi465:                               // cfi(Z15) = SP + 16 + VG * 272
	.cfi_escape 0x10, 0x6f, 0x0e, 0x11, 0x90, 0x02, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x10, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi466:                               // cfi(Z16) = SP + 16 + VG * 264
	.cfi_escape 0x10, 0x70, 0x0e, 0x11, 0x88, 0x02, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x10, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi467:                               // cfi(Z17) = SP + 16 + VG * 256
	.cfi_escape 0x10, 0x71, 0x0e, 0x11, 0x80, 0x02, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x10, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi468:                               // cfi(Z18) = SP + 16 + VG * 248
	.cfi_escape 0x10, 0x72, 0x0e, 0x11, 0xf8, 0x01, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x10, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi469:                               // cfi(Z19) = SP + 16 + VG * 240
	.cfi_escape 0x10, 0x73, 0x0e, 0x11, 0xf0, 0x01, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x10, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi470:                               // cfi(Z20) = SP + 16 + VG * 232
	.cfi_escape 0x10, 0x74, 0x0e, 0x11, 0xe8, 0x01, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x10, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi471:                               // cfi(Z21) = SP + 16 + VG * 224
	.cfi_escape 0x10, 0x75, 0x0e, 0x11, 0xe0, 0x01, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x10, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi472:                               // cfi(Z22) = SP + 16 + VG * 216
	.cfi_escape 0x10, 0x76, 0x0e, 0x11, 0xd8, 0x01, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x10, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi473:                               // cfi(Z23) = SP + 16 + VG * 208
	.cfi_escape 0x10, 0x77, 0x0e, 0x11, 0xd0, 0x01, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x10, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi474:                               // cfi(Z24) = SP + 16 + VG * 200
	.cfi_escape 0x10, 0x78, 0x0e, 0x11, 0xc8, 0x01, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x10, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi475:                               // cfi(Z25) = SP + 16 + VG * 192
	.cfi_escape 0x10, 0x79, 0x0e, 0x11, 0xc0, 0x01, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x10, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi476:                               // cfi(Z26) = SP + 16 + VG * 184
	.cfi_escape 0x10, 0x7a, 0x0e, 0x11, 0xb8, 0x01, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x10, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi477:                               // cfi(Z27) = SP + 16 + VG * 176
	.cfi_escape 0x10, 0x7b, 0x0e, 0x11, 0xb0, 0x01, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x10, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi478:                               // cfi(Z28) = SP + 16 + VG * 168
	.cfi_escape 0x10, 0x7c, 0x0e, 0x11, 0xa8, 0x01, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x10, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi479:                               // cfi(Z29) = SP + 16 + VG * 160
	.cfi_escape 0x10, 0x7d, 0x0e, 0x11, 0xa0, 0x01, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x10, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi480:                               // cfi(Z30) = SP + 16 + VG * 152
	.cfi_escape 0x10, 0x7e, 0x0e, 0x11, 0x98, 0x01, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x10, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi481:                               // cfi(Z31) = SP + 16 + VG * 144
	.cfi_escape 0x10, 0x7f, 0x0e, 0x11, 0x90, 0x01, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x10, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi482:                               // cfi(P4) = SP + 16 + VG * 7
	.cfi_escape 0x10, 0x34, 0x0d, 0x11, 0x07, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x10, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi483:                               // cfi(P5) = SP + 16 + VG * 6
	.cfi_escape 0x10, 0x35, 0x0d, 0x11, 0x06, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x10, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi484:                               // cfi(P6) = SP + 16 + VG * 5
	.cfi_escape 0x10, 0x36, 0x0d, 0x11, 0x05, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x10, 0x22, 0x92, 0x1f, 0x00, 0x22
	adrp	x8, .LCPI65_0
	adrp	x9, .LCPI65_1
	ldr	d5, [x8, :lo12:.LCPI65_0]
	ldr	d2, [x9, :lo12:.LCPI65_1]
	adrp	x10, .LCPI65_2
	adrp	x8, .LCPI65_3
	adrp	x9, .LCPI65_4
	ldr	d3, [x10, :lo12:.LCPI65_2]
	mov	z18.d, d5
	ldr	d5, [x8, :lo12:.LCPI65_3]
	mov	z17.d, d2
	ldr	d2, [x9, :lo12:.LCPI65_4]
	adrp	x10, .LCPI65_6
	adrp	x8, .LCPI65_7
	adrp	x9, .LCPI65_9
	mov	z19.d, d3
	mov	z5.d, d5
	add	x11, sp, #16            // =16
	ldr	d3, [x10, :lo12:.LCPI65_6]
	str	z5, [x11, #4, mul vl]   // 16-byte Folded Spill
	ldr	d5, [x8, :lo12:.LCPI65_7]
	mov	z10.d, d2
	ldr	d2, [x9, :lo12:.LCPI65_9]
	adrp	x10, .LCPI65_10
	mov	z11.d, d3
	ldr	d20, [x10, :lo12:.LCPI65_10]
	mov	z13.d, d5
	mov	z2.d, d2
	add	x10, sp, #16            // =16
	adrp	x9, .LCPI65_15
	str	z2, [x10, #1, mul vl]   // 16-byte Folded Spill
	adrp	x10, .LCPI65_72
	adrp	x8, .LCPI65_12
	ldr	d3, [x10, :lo12:.LCPI65_72]
	adrp	x10, .LCPI65_73
	ldr	d22, [x9, :lo12:.LCPI65_15]
	adrp	x9, .LCPI65_74
	ldr	d21, [x8, :lo12:.LCPI65_12]
	ldr	d2, [x10, :lo12:.LCPI65_73]
	ldr	d26, [x9, :lo12:.LCPI65_74]
	ptrue	p0.b
	fmov	z7.d, #1.00000000
	fmov	z1.d, #0.50000000
	fneg	z27.d, p0/m, z0.d
	mov	z28.d, z7.d
	mov	z14.d, d20
	mov	z20.d, d21
	mov	z24.d, d3
	mov	z25.d, d2
	mov	z21.d, d26
	fabs	z26.d, p0/m, z0.d
	fcmgt	p2.d, p0/z, z1.d, z0.d
	fadd	z28.d, p0/m, z28.d, z27.d
	mov	z29.d, #0               // =0x0
	fcmgt	p1.d, p0/z, z18.d, z26.d
	sel	z26.d, p2, z28.d, z0.d
	fmov	z15.d, #7.00000000
	mov	z18.d, z28.d
	mov	z26.d, p1/m, z29.d
	fmov	z12.d, #5.00000000
	orr	w9, wzr, #0x3ff
	fsub	z18.d, p0/m, z18.d, #1.0
	fcmge	p3.d, p0/z, z26.d, z19.d
	fcmge	p4.d, p0/z, z15.d, z26.d
	mov	z19.d, z26.d
	mov	z23.s, w9
	adrp	x9, .LCPI65_83
	fsub	z28.d, p0/m, z28.d, z18.d
	fsub	z27.d, p0/m, z27.d, z18.d
	mov	z18.d, z7.d
	and	p4.b, p0/z, p3.b, p4.b
	fadd	z19.d, p0/m, z19.d, z12.d
	ldr	d2, [x9, :lo12:.LCPI65_83]
	fsub	z18.d, p0/m, z18.d, z28.d
	sel	z6.d, p4, z19.d, z26.d
	fadd	z18.d, p0/m, z18.d, z27.d
	mov	z27.d, z6.d
	adrp	x11, .LCPI65_13
	mov	w9, #1323
	fcmge	p5.d, p0/z, z26.d, z1.d
	mov	z1.d, z26.d
	fmul	z27.d, p0/m, z27.d, z24.d
	fmov	z4.d, #2.00000000
	ldr	d16, [x11, :lo12:.LCPI65_13]
	mov	z3.s, w9
	add	x11, sp, #16            // =16
	mov	z24.d, z26.d
	fadd	z1.d, p0/m, z1.d, #1.0
	fcmgt	p6.d, p0/z, z25.d, z27.d
	mov	z2.d, d2
	str	z0, [x11, #2, mul vl]   // 16-byte Folded Spill
	fadd	z24.d, p0/m, z24.d, z4.d
	fmul	z21.d, p0/m, z21.d, z27.d
	sel	z0.s, p6, z3.s, z23.s
	mov	z3.d, z1.d
	mov	z28.d, z7.d
	sel	z25.d, p6, z21.d, z27.d
	fcmge	p6.d, p0/z, z17.d, z26.d
	mov	z17.d, z1.d
	mov	z27.d, z24.d
	fsub	z3.d, p0/m, z3.d, z26.d
	fsub	z17.d, p0/m, z17.d, z3.d
	fsub	z28.d, p0/m, z28.d, z3.d
	mov	z3.d, z24.d
	fsub	z27.d, p0/m, z27.d, z26.d
	fsub	z3.d, p0/m, z3.d, z27.d
	fsub	z4.d, p0/m, z4.d, z27.d
	mov	z27.d, z26.d
	fsub	z27.d, p0/m, z27.d, z17.d
	mov	z17.d, z26.d
	sel	z18.d, p2, z18.d, z29.d
	fsub	z17.d, p0/m, z17.d, z3.d
	mov	z3.d, z1.d
	sel	z29.d, p1, z29.d, z18.d
	fadd	z27.d, p0/m, z27.d, z28.d
	mov	z18.d, z1.d
	fmul	z3.d, p0/m, z3.d, z26.d
	fnmsb	z18.d, p0/m, z26.d, z3.d
	fadd	z27.d, p0/m, z27.d, z29.d
	adrp	x9, .LCPI65_84
	fmad	z27.d, p0/m, z26.d, z18.d
	ldr	d5, [x9, :lo12:.LCPI65_84]
	orr	w9, wzr, #0xfff00000
	fmad	z1.d, p0/m, z29.d, z27.d
	mov	z18.d, z3.d
	mov	z28.d, z24.d
	fadd	z18.d, p0/m, z18.d, z1.d
	mov	z27.s, w9
	lsr	z25.d, p0/m, z25.d, #32
	fadd	z17.d, p0/m, z17.d, z4.d
	mov	z4.d, z24.d
	fmul	z28.d, p0/m, z28.d, z18.d
	and	z25.s, p0/m, z25.s, z27.s
	fadd	z17.d, p0/m, z17.d, z29.d
	fnmsb	z4.d, p0/m, z18.d, z28.d
	fsub	z3.d, p0/m, z3.d, z18.d
	lsr	z25.s, p0/m, z25.s, #20
	fmad	z17.d, p0/m, z18.d, z4.d
	fadd	z3.d, p0/m, z3.d, z1.d
	sub	z25.s, p0/m, z25.s, z0.s
	fmov	z9.d, #3.00000000
	mov	z15.d, z2.d
	fmad	z24.d, p0/m, z3.d, z17.d
	mov	z3.d, z26.d
	scvtf	z0.d, p0/m, z25.s
	fmov	z31.d, #4.00000000
	add	x11, sp, #16            // =16
	mov	z18.d, z26.d
	fadd	z3.d, p0/m, z3.d, z9.d
	fmul	z15.d, p0/m, z15.d, z0.d
	str	z6, [x11, #9, mul vl]   // 16-byte Folded Spill
	mov	z4.d, d5
	fadd	z18.d, p0/m, z18.d, z31.d
	mov	z1.d, z3.d
	fnmsb	z2.d, p0/m, z0.d, z15.d
	fmad	z4.d, p0/m, z0.d, z2.d
	mov	z0.d, z3.d
	mov	z2.d, z18.d
	fsub	z1.d, p0/m, z1.d, z26.d
	add	x11, sp, #16            // =16
	fsub	z0.d, p0/m, z0.d, z1.d
	fsub	z9.d, p0/m, z9.d, z1.d
	mov	z1.d, z18.d
	fsub	z2.d, p0/m, z2.d, z26.d
	mov	z5.d, z26.d
	str	z4, [x11, #3, mul vl]   // 16-byte Folded Spill
	fsub	z1.d, p0/m, z1.d, z2.d
	fsub	z5.d, p0/m, z5.d, z0.d
	mov	z17.d, z26.d
	mov	z0.d, d16
	neg	z16.s, p0/m, z25.s
	mov	z30.d, z31.d
	fsub	z17.d, p0/m, z17.d, z1.d
	mov	z1.d, z16.d
	fsub	z30.d, p0/m, z30.d, z2.d
	mov	z2.d, z19.d
	fsub	z19.d, p0/m, z19.d, z26.d
	asr	z1.s, p0/m, z1.s, #1
	fsub	z2.d, p0/m, z2.d, z19.d
	sub	z16.s, p0/m, z16.s, z1.s
	fsub	z12.d, p0/m, z12.d, z19.d
	mov	z19.d, z23.d
	fsub	z26.d, p0/m, z26.d, z2.d
	add	z23.s, p0/m, z23.s, z16.s
	mov	z16.d, z28.d
	mov	z2.d, z3.d
	fadd	z26.d, p0/m, z26.d, z12.d
	fadd	z16.d, p0/m, z16.d, z24.d
	fadd	z5.d, p0/m, z5.d, z9.d
	mov	z12.d, z3.d
	fadd	z26.d, p0/m, z26.d, z29.d
	add	z19.s, p0/m, z19.s, z1.s
	fmul	z2.d, p0/m, z2.d, z16.d
	fadd	z5.d, p0/m, z5.d, z29.d
	sel	z4.d, p4, z26.d, z29.d
	fnmsb	z12.d, p0/m, z16.d, z2.d
	fsub	z28.d, p0/m, z28.d, z16.d
	lsl	z19.d, p0/m, z19.d, #32
	fmad	z5.d, p0/m, z16.d, z12.d
	fadd	z28.d, p0/m, z28.d, z24.d
	mov	z24.d, z4.d
	lsl	z19.s, p0/m, z19.s, #20
	lsl	z23.d, p0/m, z23.d, #32
	fmul	z6.d, p0/m, z6.d, z19.d
	fmul	z24.d, p0/m, z24.d, z19.d
	mov	z19.d, z2.d
	fmad	z3.d, p0/m, z28.d, z5.d
	mov	z1.d, z18.d
	lsl	z23.s, p0/m, z23.s, #20
	fadd	z19.d, p0/m, z19.d, z3.d
	fadd	z17.d, p0/m, z17.d, z30.d
	mov	z12.d, z18.d
	fmul	z6.d, p0/m, z6.d, z23.d
	fmul	z1.d, p0/m, z1.d, z19.d
	fadd	z17.d, p0/m, z17.d, z29.d
	mov	z25.d, z6.d
	fsub	z2.d, p0/m, z2.d, z19.d
	fnmsb	z12.d, p0/m, z19.d, z1.d
	fmov	z8.d, #-1.00000000
	add	x11, sp, #16            // =16
	mov	z5.d, z6.d
	fadd	z25.d, p0/m, z25.d, #1.0
	fmad	z17.d, p0/m, z19.d, z12.d
	fadd	z2.d, p0/m, z2.d, z3.d
	str	z4, [x11, #8, mul vl]   // 16-byte Folded Spill
	fadd	z5.d, p0/m, z5.d, z8.d
	fmad	z18.d, p0/m, z2.d, z17.d
	mov	z2.d, z25.d
	mov	z4.d, z7.d
	mov	z19.d, z25.d
	mov	z12.d, z5.d
	fdivr	z2.d, p0/m, z2.d, z4.d
	mov	z3.d, z25.d
	fsub	z19.d, p0/m, z19.d, z6.d
	fmul	z12.d, p0/m, z12.d, z2.d
	mov	z17.d, z2.d
	adrp	x8, .LCPI65_16
	adrp	x10, .LCPI65_18
	add	x11, sp, #16            // =16
	mov	z26.d, z5.d
	fsub	z3.d, p0/m, z3.d, z19.d
	fnmsb	z17.d, p0/m, z5.d, z12.d
	fsub	z5.d, p0/m, z5.d, z6.d
	adrp	x9, .LCPI65_19
	ldr	d27, [x8, :lo12:.LCPI65_16]
	adrp	x8, .LCPI65_21
	fmul	z24.d, p0/m, z24.d, z23.d
	mov	z23.d, z6.d
	str	z1, [x11, #5, mul vl]   // 16-byte Folded Spill
	fsub	z6.d, p0/m, z6.d, z3.d
	ldr	d3, [x10, :lo12:.LCPI65_18]
	adrp	x10, .LCPI65_22
	and	p5.b, p0/z, p5.b, p6.b
	fmov	z1.d, #-2.00000000
	fsub	z26.d, p0/m, z26.d, z5.d
	mov	z1.d, p5/m, z8.d
	fsub	z8.d, p0/m, z8.d, z5.d
	ldr	d5, [x9, :lo12:.LCPI65_19]
	ldr	d9, [x8, :lo12:.LCPI65_21]
	fsub	z23.d, p0/m, z23.d, z26.d
	ldr	d26, [x10, :lo12:.LCPI65_22]
	adrp	x10, .LCPI65_75
	mov	z31.d, z7.d
	ldr	d7, [x10, :lo12:.LCPI65_75]
	fsub	z31.d, p0/m, z31.d, z19.d
	add	x11, sp, #16            // =16
	fadd	z6.d, p0/m, z6.d, z31.d
	adrp	x10, .LCPI65_76
	mov	z22.d, d22
	str	z1, [x11, #10, mul vl]  // 16-byte Folded Spill
	mov	z27.d, d27
	mov	z3.d, d3
	mov	z5.d, d5
	mov	z28.d, d9
	fmsb	z25.d, p0/m, z2.d, z4.d
	fadd	z6.d, p0/m, z6.d, z24.d
	ldr	d9, [x10, :lo12:.LCPI65_76]
	adrp	x10, .LCPI65_77
	fmsb	z6.d, p0/m, z2.d, z25.d
	mov	z25.d, d7
	ldr	d7, [x10, :lo12:.LCPI65_77]
	fadd	z23.d, p0/m, z23.d, z8.d
	fadd	z23.d, p0/m, z23.d, z24.d
	adrp	x10, .LCPI65_78
	mov	z24.d, d9
	fmad	z23.d, p0/m, z2.d, z17.d
	ldr	d2, [x10, :lo12:.LCPI65_78]
	adrp	x10, .LCPI65_79
	mov	z17.d, d7
	mov	z7.d, z12.d
	mov	z1.d, z12.d
	ldr	d16, [x10, :lo12:.LCPI65_79]
	adrp	x10, .LCPI65_80
	fmul	z7.d, p0/m, z7.d, z7.d
	fmad	z1.d, p0/m, z6.d, z23.d
	fmad	z24.d, p0/m, z7.d, z25.d
	ldr	d23, [x10, :lo12:.LCPI65_80]
	adrp	x10, .LCPI65_81
	add	x11, sp, #16            // =16
	fmad	z24.d, p0/m, z7.d, z17.d
	ldr	d17, [x10, :lo12:.LCPI65_81]
	str	z1, [x11, #6, mul vl]   // 16-byte Folded Spill
	mov	z2.d, d2
	mov	z16.d, d16
	adrp	x10, .LCPI65_82
	fmad	z24.d, p0/m, z7.d, z2.d
	mov	z23.d, d23
	ldr	d2, [x10, :lo12:.LCPI65_82]
	fmad	z24.d, p0/m, z7.d, z16.d
	mov	z17.d, d17
	fmad	z24.d, p0/m, z7.d, z23.d
	mov	z16.d, z12.d
	fmad	z24.d, p0/m, z7.d, z17.d
	mov	z17.d, z12.d
	fadd	z16.d, p0/m, z16.d, z16.d
	fnmsb	z17.d, p0/m, z17.d, z7.d
	mov	z2.d, d2
	fmad	z16.d, p0/m, z1.d, z17.d
	mov	z17.d, z7.d
	fmad	z24.d, p0/m, z7.d, z2.d
	mov	z2.d, z7.d
	fmul	z17.d, p0/m, z17.d, z12.d
	adrp	x9, .LCPI65_24
	adrp	x8, .LCPI65_25
	fnmsb	z2.d, p0/m, z12.d, z17.d
	ldr	d25, [x9, :lo12:.LCPI65_24]
	fmad	z16.d, p0/m, z12.d, z2.d
	ldr	d2, [x8, :lo12:.LCPI65_25]
	fmad	z7.d, p0/m, z1.d, z16.d
	mov	z1.d, z17.d
	fmul	z1.d, p0/m, z1.d, z24.d
	add	x11, sp, #16            // =16
	adrp	x10, .LCPI65_27
	adrp	x9, .LCPI65_28
	mov	z23.d, d26
	str	z1, [x11, #7, mul vl]   // 16-byte Folded Spill
	fnmsb	z17.d, p0/m, z24.d, z1.d
	add	x11, sp, #16            // =16
	fmad	z7.d, p0/m, z24.d, z17.d
	ldr	d17, [x10, :lo12:.LCPI65_27]
	mov	z26.d, d25
	ldr	d24, [x9, :lo12:.LCPI65_28]
	mov	z2.d, d2
	ldr	z1, [x11, #4, mul vl]   // 16-byte Folded Reload
	add	x11, sp, #16            // =16
	mov	z17.d, d17
	sel	z30.d, p5, z13.d, z11.d
	sel	z8.d, p5, z10.d, z1.d
	mov	z13.d, d24
	ldr	z1, [x11, #1, mul vl]   // 16-byte Folded Reload
	adrp	x8, .LCPI65_30
	adrp	x10, .LCPI65_31
	adrp	x9, .LCPI65_33
	ldr	d10, [x8, :lo12:.LCPI65_30]
	adrp	x8, .LCPI65_34
	ldr	d11, [x10, :lo12:.LCPI65_31]
	adrp	x10, .LCPI65_36
	mov	z1.d, p5/m, z14.d
	ldr	d14, [x9, :lo12:.LCPI65_33]
	adrp	x9, .LCPI65_37
	sel	z16.d, p5, z0.d, z20.d
	ldr	d0, [x8, :lo12:.LCPI65_34]
	adrp	x8, .LCPI65_39
	ldr	d20, [x10, :lo12:.LCPI65_36]
	sel	z9.d, p5, z5.d, z3.d
	ldr	d3, [x9, :lo12:.LCPI65_37]
	adrp	x10, .LCPI65_40
	adrp	x9, .LCPI65_42
	ldr	d5, [x8, :lo12:.LCPI65_39]
	sel	z19.d, p5, z23.d, z28.d
	sel	z23.d, p5, z2.d, z26.d
	ldr	d2, [x10, :lo12:.LCPI65_40]
	sel	z4.d, p5, z13.d, z17.d
	ldr	d13, [x9, :lo12:.LCPI65_42]
	mov	z10.d, d10
	mov	z11.d, d11
	add	x11, sp, #16            // =16
	sel	z31.d, p5, z27.d, z22.d
	mov	z14.d, d14
	mov	z0.d, d0
	mov	z22.d, d20
	mov	z3.d, d3
	str	z4, [x11, #4, mul vl]   // 16-byte Folded Spill
	sel	z4.d, p5, z11.d, z10.d
	add	x11, sp, #16            // =16
	adrp	x8, .LCPI65_43
	adrp	x10, .LCPI65_45
	adrp	x9, .LCPI65_46
	mov	z5.d, d5
	str	z4, [x11, #12, mul vl]  // 16-byte Folded Spill
	sel	z3.d, p5, z3.d, z22.d
	add	x11, sp, #16            // =16
	ldr	d10, [x8, :lo12:.LCPI65_43]
	mov	z2.d, d2
	sel	z21.d, p5, z0.d, z14.d
	ldr	d0, [x10, :lo12:.LCPI65_45]
	mov	z11.d, d13
	str	z3, [x11, #11, mul vl]  // 16-byte Folded Spill
	ldr	d3, [x9, :lo12:.LCPI65_46]
	adrp	x8, .LCPI65_48
	adrp	x10, .LCPI65_49
	sel	z2.d, p5, z2.d, z5.d
	add	x11, sp, #16            // =16
	mov	z10.d, d10
	str	z2, [x11, #13, mul vl]  // 16-byte Folded Spill
	ldr	d2, [x8, :lo12:.LCPI65_48]
	mov	z0.d, d0
	ldr	d5, [x10, :lo12:.LCPI65_49]
	mov	z3.d, d3
	adrp	x9, .LCPI65_51
	adrp	x8, .LCPI65_52
	mov	z0.d, p5/m, z3.d
	add	x10, sp, #16            // =16
	str	z0, [x10, #1, mul vl]   // 16-byte Folded Spill
	ldr	d0, [x9, :lo12:.LCPI65_51]
	ldr	d3, [x8, :lo12:.LCPI65_52]
	mov	z2.d, d2
	mov	z5.d, d5
	mov	z2.d, p5/m, z5.d
	add	x8, sp, #16             // =16
	str	z2, [x8, #14, mul vl]   // 16-byte Folded Spill
	mov	z0.d, d0
	mov	z2.d, d3
	mov	z0.d, p5/m, z2.d
	add	x8, sp, #16             // =16
	str	z0, [x8, #15, mul vl]   // 16-byte Folded Spill
	adrp	x8, .LCPI65_54
	adrp	x9, .LCPI65_55
	ldr	d0, [x8, :lo12:.LCPI65_54]
	ldr	d2, [x9, :lo12:.LCPI65_55]
	adrp	x10, .LCPI65_57
	adrp	x8, .LCPI65_58
	ldr	d3, [x10, :lo12:.LCPI65_57]
	ldr	d5, [x8, :lo12:.LCPI65_58]
	mov	z0.d, d0
	mov	z2.d, d2
	mov	z0.d, p5/m, z2.d
	add	x8, sp, #16             // =16
	str	z0, [x8, #16, mul vl]   // 16-byte Folded Spill
	mov	z0.d, d3
	mov	z2.d, d5
	adrp	x8, .LCPI65_60
	adrp	x9, .LCPI65_61
	sel	z4.d, p5, z2.d, z0.d
	adrp	x10, .LCPI65_63
	ldr	d0, [x8, :lo12:.LCPI65_60]
	adrp	x8, .LCPI65_64
	ldr	d2, [x9, :lo12:.LCPI65_61]
	sel	z22.d, p5, z10.d, z11.d
	ldr	d5, [x10, :lo12:.LCPI65_63]
	ldr	d10, [x8, :lo12:.LCPI65_64]
	mov	z0.d, d0
	mov	z2.d, d2
	sel	z26.d, p5, z2.d, z0.d
	mov	z0.d, d5
	mov	z2.d, d10
	adrp	x8, .LCPI65_66
	adrp	x9, .LCPI65_67
	sel	z3.d, p5, z2.d, z0.d
	adrp	x10, .LCPI65_69
	ldr	d0, [x8, :lo12:.LCPI65_66]
	adrp	x8, .LCPI65_70
	ldr	d2, [x9, :lo12:.LCPI65_67]
	ldr	d10, [x10, :lo12:.LCPI65_69]
	ldr	d11, [x8, :lo12:.LCPI65_70]
	mov	z0.d, d0
	mov	z2.d, d2
	sel	z14.d, p5, z2.d, z0.d
	mov	z0.d, d10
	mov	z10.d, d11
	adrp	x8, .LCPI65_87
	adrp	x9, .LCPI65_88
	sel	z2.d, p5, z10.d, z0.d
	adrp	x10, .LCPI65_89
	ldr	d10, [x8, :lo12:.LCPI65_87]
	adrp	x8, .LCPI65_90
	ldr	d11, [x9, :lo12:.LCPI65_88]
	ldr	d13, [x10, :lo12:.LCPI65_89]
	ldr	d0, [x8, :lo12:.LCPI65_90]
	mov	z10.d, d10
	mov	z11.d, d11
	sel	z17.d, p5, z11.d, z10.d
	mov	z10.d, d13
	mov	z0.d, d0
	adrp	x9, .LCPI65_91
	sel	z25.d, p5, z0.d, z10.d
	ldr	d0, [x9, :lo12:.LCPI65_91]
	adrp	x9, .LCPI65_92
	adrp	x8, .LCPI65_5
	ldr	d13, [x9, :lo12:.LCPI65_92]
	adrp	x9, .LCPI65_8
	ldr	d6, [x8, :lo12:.LCPI65_5]
	ldr	d29, [x9, :lo12:.LCPI65_8]
	mov	z0.d, d0
	mov	z13.d, d13
	sel	z28.d, p5, z13.d, z0.d
	mov	z0.d, d6
	mov	z8.d, p3/m, z0.d
	mov	z0.d, d29
	sel	z0.d, p3, z0.d, z30.d
	add	x8, sp, #16             // =16
	str	z0, [x8, #17, mul vl]   // 16-byte Folded Spill
	adrp	x8, .LCPI65_11
	ldr	d0, [x8, :lo12:.LCPI65_11]
	adrp	x8, .LCPI65_14
	adrp	x9, .LCPI65_17
	ldr	d29, [x8, :lo12:.LCPI65_14]
	ldr	d30, [x9, :lo12:.LCPI65_17]
	mov	z0.d, d0
	sel	z27.d, p3, z0.d, z1.d
	mov	z0.d, d29
	sel	z29.d, p3, z0.d, z16.d
	mov	z0.d, d30
	adrp	x8, .LCPI65_20
	mov	z31.d, p3/m, z0.d
	ldr	d0, [x8, :lo12:.LCPI65_20]
	adrp	x8, .LCPI65_23
	adrp	x9, .LCPI65_26
	ldr	d30, [x8, :lo12:.LCPI65_23]
	ldr	d1, [x9, :lo12:.LCPI65_26]
	mov	z0.d, d0
	sel	z24.d, p3, z0.d, z9.d
	mov	z0.d, d30
	sel	z20.d, p3, z0.d, z19.d
	mov	z0.d, d1
	adrp	x8, .LCPI65_29
	sel	z16.d, p3, z0.d, z23.d
	ldr	d0, [x8, :lo12:.LCPI65_29]
	adrp	x8, .LCPI65_32
	ldr	d19, [x8, :lo12:.LCPI65_32]
	add	x8, sp, #16             // =16
	mov	z0.d, d0
	ldr	z1, [x8, #4, mul vl]    // 16-byte Folded Reload
	adrp	x9, .LCPI65_35
	add	x8, sp, #16             // =16
	ldr	d23, [x9, :lo12:.LCPI65_35]
	sel	z11.d, p3, z0.d, z1.d
	mov	z0.d, d19
	ldr	z1, [x8, #12, mul vl]   // 16-byte Folded Reload
	adrp	x8, .LCPI65_38
	adrp	x9, .LCPI65_44
	add	x10, sp, #16            // =16
	sel	z10.d, p3, z0.d, z1.d
	mov	z0.d, d23
	sel	z9.d, p3, z0.d, z21.d
	ldr	d0, [x8, :lo12:.LCPI65_38]
	adrp	x8, .LCPI65_41
	ldr	d19, [x8, :lo12:.LCPI65_41]
	add	x8, sp, #16             // =16
	mov	z0.d, d0
	ldr	z1, [x8, #11, mul vl]   // 16-byte Folded Reload
	add	x8, sp, #16             // =16
	ldr	d23, [x9, :lo12:.LCPI65_44]
	adrp	x9, .LCPI65_53
	sel	z13.d, p3, z0.d, z1.d
	mov	z0.d, d19
	ldr	z1, [x8, #13, mul vl]   // 16-byte Folded Reload
	add	x8, sp, #16             // =16
	fmul	z12.d, p0/m, z12.d, #2.0
	ptrue	p5.d
	sel	z0.d, p3, z0.d, z1.d
	str	z0, [x8, #11, mul vl]   // 16-byte Folded Spill
	mov	z0.d, d23
	sel	z0.d, p3, z0.d, z22.d
	add	x8, sp, #16             // =16
	str	z0, [x8, #4, mul vl]    // 16-byte Folded Spill
	adrp	x8, .LCPI65_47
	ldr	d0, [x8, :lo12:.LCPI65_47]
	adrp	x8, .LCPI65_50
	ldr	d19, [x8, :lo12:.LCPI65_50]
	add	x8, sp, #16             // =16
	mov	z0.d, d0
	ldr	z1, [x8, #1, mul vl]    // 16-byte Folded Reload
	add	x8, sp, #16             // =16
	ldr	d22, [x9, :lo12:.LCPI65_53]
	adrp	x9, .LCPI65_62
	sel	z0.d, p3, z0.d, z1.d
	str	z0, [x8, #1, mul vl]    // 16-byte Folded Spill
	add	x8, sp, #16             // =16
	mov	z0.d, d19
	ldr	z1, [x8, #14, mul vl]   // 16-byte Folded Reload
	add	x8, sp, #16             // =16
	ldr	d21, [x9, :lo12:.LCPI65_62]
	adrp	x9, .LCPI65_71
	sel	z0.d, p3, z0.d, z1.d
	str	z0, [x8, #12, mul vl]   // 16-byte Folded Spill
	add	x8, sp, #16             // =16
	mov	z0.d, d22
	ldr	z1, [x8, #15, mul vl]   // 16-byte Folded Reload
	add	x8, sp, #16             // =16
	sel	z0.d, p3, z0.d, z1.d
	str	z0, [x8, #13, mul vl]   // 16-byte Folded Spill
	adrp	x8, .LCPI65_56
	ldr	d0, [x8, :lo12:.LCPI65_56]
	adrp	x8, .LCPI65_59
	ldr	d19, [x8, :lo12:.LCPI65_59]
	add	x8, sp, #16             // =16
	mov	z0.d, d0
	ldr	z1, [x8, #16, mul vl]   // 16-byte Folded Reload
	add	x8, sp, #16             // =16
	sel	z30.d, p3, z0.d, z1.d
	mov	z0.d, d19
	sel	z19.d, p3, z0.d, z4.d
	mov	z0.d, d21
	sel	z0.d, p3, z0.d, z26.d
	str	z0, [x8, #14, mul vl]   // 16-byte Folded Spill
	adrp	x8, .LCPI65_65
	ldr	d0, [x8, :lo12:.LCPI65_65]
	adrp	x8, .LCPI65_68
	ldr	d21, [x8, :lo12:.LCPI65_68]
	ldr	d26, [x9, :lo12:.LCPI65_71]
	mov	z0.d, d0
	sel	z22.d, p3, z0.d, z3.d
	mov	z0.d, d21
	sel	z23.d, p3, z0.d, z14.d
	mov	z0.d, d26
	add	x8, sp, #16             // =16
	sel	z26.d, p3, z0.d, z2.d
	ldr	z0, [x8, #9, mul vl]    // 16-byte Folded Reload
	add	x8, sp, #16             // =16
	ldr	z6, [x8, #10, mul vl]   // 16-byte Folded Reload
	fmov	z21.d, #-0.50000000
	mov	z1.d, z0.d
	mov	z5.d, z0.d
	fadd	z1.d, p0/m, z1.d, z6.d
	mov	z2.d, z1.d
	fadd	z5.d, p0/m, z5.d, z21.d
	fsub	z2.d, p0/m, z2.d, z0.d
	mov	z3.d, z1.d
	fsub	z3.d, p0/m, z3.d, z2.d
	fsub	z6.d, p0/m, z6.d, z2.d
	mov	z2.d, z5.d
	fsub	z2.d, p0/m, z2.d, z0.d
	mov	z14.d, z5.d
	fsub	z14.d, p0/m, z14.d, z2.d
	mov	z4.d, z0.d
	fsub	z21.d, p0/m, z21.d, z2.d
	fsub	z4.d, p0/m, z4.d, z14.d
	add	x8, sp, #16             // =16
	fadd	z4.d, p0/m, z4.d, z21.d
	ldr	z21, [x8, #8, mul vl]   // 16-byte Folded Reload
	mov	z2.d, z0.d
	fsub	z2.d, p0/m, z2.d, z3.d
	fadd	z2.d, p0/m, z2.d, z6.d
	fadd	z2.d, p0/m, z2.d, z21.d
	fadd	z1.d, p0/m, z1.d, z2.d
	mov	z2.d, z0.d
	fmov	z3.d, #1.00000000
	fdivr	z2.d, p0/m, z2.d, z3.d
	add	x8, sp, #16             // =16
	mov	z14.d, z0.d
	sel	z0.d, p3, z2.d, z1.d
	ldr	z1, [x8, #17, mul vl]   // 16-byte Folded Reload
	add	x9, sp, #16             // =16
	ldr	z2, [x9, #11, mul vl]   // 16-byte Folded Reload
	add	x9, sp, #16             // =16
	fmad	z8.d, p0/m, z0.d, z1.d
	fmad	z8.d, p0/m, z0.d, z27.d
	fmad	z8.d, p0/m, z0.d, z29.d
	fmad	z8.d, p0/m, z0.d, z31.d
	fmad	z8.d, p0/m, z0.d, z24.d
	fmad	z8.d, p0/m, z0.d, z20.d
	fmad	z8.d, p0/m, z0.d, z16.d
	mov	z29.d, z3.d
	fmad	z8.d, p0/m, z0.d, z11.d
	ldr	z3, [x9, #5, mul vl]    // 16-byte Folded Reload
	fmad	z8.d, p0/m, z0.d, z10.d
	fmad	z8.d, p0/m, z0.d, z9.d
	fmad	z8.d, p0/m, z0.d, z13.d
	fmad	z8.d, p0/m, z0.d, z2.d
	mov	z2.d, z3.d
	fadd	z2.d, p0/m, z2.d, z18.d
	fsub	z3.d, p0/m, z3.d, z2.d
	fadd	z3.d, p0/m, z3.d, z18.d
	add	x9, sp, #16             // =16
	mov	z20.d, z3.d
	ldr	z3, [x9, #4, mul vl]    // 16-byte Folded Reload
	add	x9, sp, #16             // =16
	mov	z1.d, #0                // =0x0
	cmpeq	p6.d, p0/z, z1.d, #0
	fmad	z8.d, p0/m, z0.d, z3.d
	ldr	z3, [x9, #1, mul vl]    // 16-byte Folded Reload
	add	x9, sp, #16             // =16
	mov	z31.d, z1.d
	mov	z9.d, z15.d
	fmad	z8.d, p0/m, z0.d, z3.d
	ldr	z3, [x9, #12, mul vl]   // 16-byte Folded Reload
	add	x9, sp, #16             // =16
	fadd	z9.d, p0/m, z9.d, z12.d
	fsub	z15.d, p0/m, z15.d, z9.d
	fmad	z8.d, p0/m, z0.d, z3.d
	ldr	z3, [x9, #13, mul vl]   // 16-byte Folded Reload
	adrp	x9, .LCPI65_85
	fadd	z15.d, p0/m, z15.d, z12.d
	mov	z12.d, z9.d
	fmad	z8.d, p0/m, z0.d, z3.d
	ldr	d3, [x9, :lo12:.LCPI65_85]
	add	x9, sp, #16             // =16
	ldr	z1, [x9, #14, mul vl]   // 16-byte Folded Reload
	fmad	z8.d, p0/m, z0.d, z30.d
	fmad	z8.d, p0/m, z0.d, z19.d
	adrp	x9, .LCPI65_86
	fmad	z8.d, p0/m, z0.d, z1.d
	fmad	z8.d, p0/m, z0.d, z22.d
	mov	z22.d, d3
	ldr	z30, [x10, #2, mul vl]  // 16-byte Folded Reload
	add	x10, sp, #16            // =16
	ldr	z1, [x10, #3, mul vl]   // 16-byte Folded Reload
	ldr	d6, [x9, :lo12:.LCPI65_86]
	add	x10, sp, #16            // =16
	mov	z19.d, z14.d
	fadd	z15.d, p0/m, z15.d, z1.d
	ldr	z1, [x10, #7, mul vl]   // 16-byte Folded Reload
	add	x10, sp, #16            // =16
	mov	z6.d, d6
	ldr	z14, [x10, #6, mul vl]  // 16-byte Folded Reload
	fmad	z8.d, p0/m, z0.d, z23.d
	fmad	z8.d, p0/m, z0.d, z26.d
	fadd	z12.d, p0/m, z12.d, z1.d
	fsub	z9.d, p0/m, z9.d, z12.d
	fmul	z14.d, p0/m, z14.d, #2.0
	mov	z16.d, z8.d
	mov	z3.d, z5.d
	fadd	z15.d, p0/m, z15.d, z14.d
	fadd	z9.d, p0/m, z9.d, z1.d
	fmul	z16.d, p0/m, z16.d, z0.d
	mov	z10.d, z5.d
	fmul	z3.d, p0/m, z3.d, z12.d
	fadd	z9.d, p0/m, z9.d, z15.d
	mov	z15.d, z16.d
	fadd	z4.d, p0/m, z4.d, z21.d
	fnmsb	z10.d, p0/m, z12.d, z3.d
	fadd	z15.d, p0/m, z15.d, z17.d
	fmad	z4.d, p0/m, z12.d, z10.d
	fadd	z9.d, p0/m, z9.d, z7.d
	mov	z1.d, z15.d
	fmad	z5.d, p0/m, z9.d, z4.d
	mov	z9.d, z15.d
	fsub	z1.d, p0/m, z1.d, z16.d
	fsub	z9.d, p0/m, z9.d, z1.d
	fsub	z17.d, p0/m, z17.d, z1.d
	mov	z1.d, z15.d
	mov	z7.d, z16.d
	fmul	z1.d, p0/m, z1.d, z0.d
	fsub	z7.d, p0/m, z7.d, z9.d
	mov	z9.d, z1.d
	fnmsb	z8.d, p0/m, z0.d, z16.d
	fadd	z9.d, p0/m, z9.d, z25.d
	fadd	z7.d, p0/m, z7.d, z17.d
	fnmsb	z15.d, p0/m, z0.d, z1.d
	mov	z11.d, z9.d
	fadd	z7.d, p0/m, z7.d, z8.d
	fmad	z7.d, p0/m, z0.d, z15.d
	mov	z15.d, z9.d
	fsub	z11.d, p0/m, z11.d, z1.d
	fsub	z15.d, p0/m, z15.d, z11.d
	fsub	z1.d, p0/m, z1.d, z15.d
	mov	z15.d, z9.d
	fmul	z15.d, p0/m, z15.d, z0.d
	fsub	z25.d, p0/m, z25.d, z11.d
	mov	z17.d, z15.d
	fadd	z1.d, p0/m, z1.d, z25.d
	fadd	z17.d, p0/m, z17.d, z28.d
	fnmsb	z9.d, p0/m, z0.d, z15.d
	fadd	z1.d, p0/m, z1.d, z7.d
	mov	z7.d, z17.d
	fmad	z1.d, p0/m, z0.d, z9.d
	mov	z9.d, z17.d
	fsub	z7.d, p0/m, z7.d, z15.d
	fsub	z9.d, p0/m, z9.d, z7.d
	adrp	x9, .LCPI65_93
	fsub	z28.d, p0/m, z28.d, z7.d
	fsub	z15.d, p0/m, z15.d, z9.d
	ldr	d10, [x9, :lo12:.LCPI65_93]
	fadd	z15.d, p0/m, z15.d, z28.d
	fadd	z15.d, p0/m, z15.d, z1.d
	mov	z1.d, z17.d
	fneg	z11.d, p0/m, z19.d
	mov	z18.d, z3.d
	fmul	z1.d, p0/m, z1.d, z0.d
	adrp	x9, .LCPI65_94
	fadd	z18.d, p0/m, z18.d, z11.d
	fnmsb	z17.d, p0/m, z0.d, z1.d
	mov	z14.d, d10
	ldr	d10, [x9, :lo12:.LCPI65_94]
	mov	z9.d, z16.d
	fmad	z15.d, p0/m, z0.d, z17.d
	mov	z0.d, z18.d
	fadd	z9.d, p0/m, z9.d, #1.0
	mov	z13.d, z18.d
	fsub	z0.d, p0/m, z0.d, z3.d
	fsub	z13.d, p0/m, z13.d, z0.d
	fsub	z11.d, p0/m, z11.d, z0.d
	mov	z0.d, z9.d
	mov	z12.d, z29.d
	fneg	z7.d, p0/m, z21.d
	fsub	z0.d, p0/m, z0.d, z16.d
	adrp	x9, .LCPI65_95
	fadd	z5.d, p0/m, z5.d, z7.d
	sel	z7.d, p3, z9.d, z29.d
	fsub	z9.d, p0/m, z9.d, z0.d
	fsub	z12.d, p0/m, z12.d, z0.d
	mov	z0.d, d10
	ldr	d10, [x9, :lo12:.LCPI65_95]
	adrp	x9, .LCPI65_96
	fsub	z16.d, p0/m, z16.d, z9.d
	ldr	d9, [x9, :lo12:.LCPI65_96]
	fsub	z3.d, p0/m, z3.d, z13.d
	fadd	z3.d, p0/m, z3.d, z11.d
	mov	z11.d, d10
	mov	z13.d, d9
	sel	z9.d, p4, z2.d, z29.d
	mov	z2.d, z18.d
	fadd	z2.d, p0/m, z2.d, z22.d
	mov	z1.d, p3/m, z2.d
	fadd	z3.d, p0/m, z3.d, z5.d
	mov	z17.d, z14.d
	mov	z4.d, z2.d
	fsub	z2.d, p0/m, z2.d, z18.d
	fneg	z5.d, p0/m, z1.d
	fsub	z4.d, p0/m, z4.d, z2.d
	fadd	z17.d, p0/m, z17.d, z5.d
	fsub	z22.d, p0/m, z22.d, z2.d
	fsub	z18.d, p0/m, z18.d, z4.d
	mov	z1.d, p2/m, z17.d
	fadd	z3.d, p0/m, z3.d, z6.d
	fadd	z18.d, p0/m, z18.d, z22.d
	sel	z4.d, p1, z11.d, z1.d
	mov	z1.d, z17.d
	fsub	z1.d, p0/m, z1.d, z14.d
	fadd	z18.d, p0/m, z18.d, z3.d
	fsub	z17.d, p0/m, z17.d, z1.d
	fsub	z5.d, p0/m, z5.d, z1.d
	sel	z1.d, p3, z18.d, z15.d
	fadd	z16.d, p0/m, z16.d, z12.d
	fsub	z14.d, p0/m, z14.d, z17.d
	fneg	z3.d, p0/m, z1.d
	fadd	z16.d, p0/m, z16.d, z8.d
	fadd	z14.d, p0/m, z14.d, z5.d
	fadd	z0.d, p0/m, z0.d, z3.d
	eor	p6.b, p0/z, p2.b, p6.b
	sel	z10.d, p4, z20.d, z31.d
	sel	z2.d, p2, z9.d, z7.d
	sel	z12.d, p3, z16.d, z31.d
	fadd	z14.d, p0/m, z14.d, z0.d
	cntp	x8, p5, p6.d
	cntd	x9
	sel	z8.d, p1, z29.d, z2.d
	sel	z2.d, p2, z10.d, z12.d
	sel	z0.d, p2, z14.d, z1.d
	cmp	x8, x9
	sel	z1.d, p1, z13.d, z0.d
	sel	z11.d, p1, z31.d, z2.d
	b.eq	.LBB65_2
// BB#1:
	adrp	x8, .LCPI65_97
	ldr	d0, [x8, :lo12:.LCPI65_97]
	adrp	x8, .LCPI65_98
	ldr	d2, [x8, :lo12:.LCPI65_98]
	adrp	x8, .LCPI65_99
	mov	z21.d, d0
	ldr	d0, [x8, :lo12:.LCPI65_99]
	adrp	x8, .LCPI65_100
	mov	z22.d, d2
	ldr	d2, [x8, :lo12:.LCPI65_100]
	adrp	x8, .LCPI65_101
	ldr	d3, [x8, :lo12:.LCPI65_101]
	adrp	x8, .LCPI65_102
	ldr	d5, [x8, :lo12:.LCPI65_102]
	adrp	x8, .LCPI65_103
	ldr	d6, [x8, :lo12:.LCPI65_103]
	adrp	x8, .LCPI65_104
	ldr	d13, [x8, :lo12:.LCPI65_104]
	adrp	x8, .LCPI65_105
	ldr	d14, [x8, :lo12:.LCPI65_105]
	adrp	x8, .LCPI65_106
	ldr	d16, [x8, :lo12:.LCPI65_106]
	adrp	x8, .LCPI65_107
	mov	z0.d, d0
	mov	z2.d, d2
	mov	z3.d, d3
	mov	z5.d, d5
	mov	z6.d, d6
	mov	z13.d, d13
	mov	z15.d, d14
	ldr	d14, [x8, :lo12:.LCPI65_107]
	adrp	x8, .LCPI65_108
	ldr	d18, [x8, :lo12:.LCPI65_108]
	adrp	x8, .LCPI65_109
	mov	z16.d, d16
	mov	z17.d, d14
	ldr	d14, [x8, :lo12:.LCPI65_109]
	adrp	x8, .LCPI65_110
	mov	z23.d, z30.d
	ldr	d20, [x8, :lo12:.LCPI65_110]
	adrp	x8, .LCPI65_111
	fmul	z23.d, p0/m, z23.d, z21.d
	ldr	d25, [x8, :lo12:.LCPI65_111]
	fcvtzs	z23.s, p0/m, z23.d
	scvtf	z23.d, p0/m, z23.s
	mov	z19.d, d18
	mov	z18.d, d14
	mov	z14.d, z30.d
	fmul	z22.d, p0/m, z22.d, z23.d
	adrp	x8, .LCPI65_112
	fsub	z14.d, p0/m, z14.d, z22.d
	fmov	z22.d, #4.00000000
	mov	z20.d, d20
	mov	z21.d, d25
	ldr	d25, [x8, :lo12:.LCPI65_112]
	fmul	z14.d, p0/m, z14.d, z22.d
	fcvtzs	z22.s, p0/m, z14.d
	mov	z27.d, z22.d
	mov	z24.s, #1               // =0x1
	adrp	x8, .LCPI65_113
	lsr	z27.s, p0/m, z27.s, #31
	eor	z27.s, p0/m, z27.s, z24.s
	mov	z24.d, d25
	ldr	d25, [x8, :lo12:.LCPI65_113]
	mov	z26.s, #-2              // =0xfffffffffffffffe
	add	z22.s, p0/m, z22.s, z27.s
	mov	z23.s, #4               // =0x4
	and	z22.s, p0/m, z22.s, z26.s
	mov	z26.d, z22.d
	scvtf	z27.d, p0/m, z22.s
	and	z22.s, p0/m, z22.s, z23.s
	mov	z23.s, #2               // =0x2
	adrp	x8, .LCPI65_119
	and	z26.s, p0/m, z26.s, z23.s
	mov	z23.d, d25
	ldr	d25, [x8, :lo12:.LCPI65_119]
	adrp	x8, .LCPI65_114
	cmpeq	p3.s, p0/z, z22.s, #4
	fsub	z14.d, p0/m, z14.d, z27.d
	mov	z22.d, d25
	ldr	d25, [x8, :lo12:.LCPI65_114]
	adrp	x8, .LCPI65_115
	movprfx	z27.d, p3/z, z22.d
	and	z27.d, p3/m, z27.d, z22.d
	cmpeq	p3.s, p0/z, z26.s, #2
	mov	z22.d, d25
	ldr	d25, [x8, :lo12:.LCPI65_115]
	adrp	x8, .LCPI65_116
	mov	z0.d, p3/m, z2.d
	sel	z2.d, p3, z5.d, z3.d
	ldr	d5, [x8, :lo12:.LCPI65_116]
	adrp	x8, .LCPI65_117
	mov	z6.d, p3/m, z13.d
	sel	z13.d, p3, z16.d, z15.d
	ldr	d15, [x8, :lo12:.LCPI65_117]
	adrp	x8, .LCPI65_118
	sel	z16.d, p3, z19.d, z17.d
	sel	z17.d, p3, z20.d, z18.d
	ldr	d18, [x8, :lo12:.LCPI65_118]
	mov	z3.d, d25
	mov	z5.d, d5
	mov	z15.d, d15
	mov	z3.d, p3/m, z5.d
	mov	z5.d, d18
	sel	z5.d, p3, z5.d, z15.d
	mov	z15.d, z14.d
	fmul	z15.d, p0/m, z15.d, z15.d
	fmad	z0.d, p0/m, z15.d, z2.d
	fmad	z0.d, p0/m, z15.d, z6.d
	fmad	z0.d, p0/m, z15.d, z13.d
	fmad	z0.d, p0/m, z15.d, z16.d
	fmad	z0.d, p0/m, z15.d, z17.d
	fmul	z0.d, p0/m, z0.d, z15.d
	sel	z19.d, p3, z24.d, z21.d
	mov	z17.d, z0.d
	fadd	z17.d, p0/m, z17.d, z19.d
	sel	z2.d, p3, z15.d, z14.d
	mov	z6.d, z15.d
	mov	z13.d, z15.d
	fnmsb	z14.d, p0/m, z14.d, z15.d
	fmul	z15.d, p0/m, z15.d, z17.d
	fnmsb	z6.d, p0/m, z17.d, z15.d
	sel	z16.d, p3, z14.d, z31.d
	fmad	z14.d, p0/m, z17.d, z6.d
	mov	z6.d, z17.d
	fsub	z17.d, p0/m, z17.d, z0.d
	fsub	z6.d, p0/m, z6.d, z17.d
	fsub	z19.d, p0/m, z19.d, z17.d
	fsub	z0.d, p0/m, z0.d, z6.d
	sel	z20.d, p3, z22.d, z23.d
	fadd	z0.d, p0/m, z0.d, z19.d
	mov	z17.d, z15.d
	fadd	z0.d, p0/m, z0.d, z20.d
	fadd	z17.d, p0/m, z17.d, z3.d
	fmad	z13.d, p0/m, z0.d, z14.d
	mov	z0.d, z17.d
	mov	z14.d, z17.d
	fsub	z0.d, p0/m, z0.d, z15.d
	fsub	z14.d, p0/m, z14.d, z0.d
	fsub	z3.d, p0/m, z3.d, z0.d
	mov	z0.d, z17.d
	fmul	z0.d, p0/m, z0.d, z2.d
	fsub	z15.d, p0/m, z15.d, z14.d
	mov	z14.d, z0.d
	fadd	z14.d, p0/m, z14.d, #1.0
	fadd	z15.d, p0/m, z15.d, z3.d
	fadd	z13.d, p0/m, z13.d, z5.d
	mov	z6.d, z27.d
	sel	z3.d, p3, z14.d, z0.d
	mov	z5.d, z14.d
	fsub	z14.d, p0/m, z14.d, z0.d
	fadd	z15.d, p0/m, z15.d, z13.d
	mov	z13.d, z17.d
	eor	z6.s, p0/m, z6.s, z3.s
	mov	z3.d, z29.d
	fsub	z5.d, p0/m, z5.d, z14.d
	fnmsb	z13.d, p0/m, z2.d, z0.d
	fsub	z3.d, p0/m, z3.d, z14.d
	fsub	z0.d, p0/m, z0.d, z5.d
	fmad	z15.d, p0/m, z2.d, z13.d
	mov	z19.d, z7.d
	fadd	z0.d, p0/m, z0.d, z3.d
	fmad	z17.d, p0/m, z16.d, z15.d
	mov	z5.d, z7.d
	fmul	z19.d, p0/m, z19.d, z6.d
	fadd	z0.d, p0/m, z0.d, z17.d
	fnmsb	z5.d, p0/m, z6.d, z19.d
	sel	z0.d, p3, z0.d, z17.d
	eor	z27.s, p0/m, z27.s, z0.s
	fmad	z12.d, p0/m, z6.d, z5.d
	fmad	z7.d, p0/m, z27.d, z12.d
	mov	z21.d, z7.d
.LBB65_2:
	adrp	x8, .LCPI65_120
	ldr	d0, [x8, :lo12:.LCPI65_120]
	sel	z3.d, p2, z19.d, z9.d
	mov	z2.d, z8.d
	sel	z5.d, p2, z21.d, z10.d
	mov	z0.d, d0
	fmul	z30.d, p0/m, z30.d, z0.d
	sel	z0.d, p1, z30.d, z3.d
	mov	z3.d, z0.d
	fdivr	z3.d, p0/m, z3.d, z29.d
	fmul	z2.d, p0/m, z2.d, z3.d
	mov	z6.d, z3.d
	mov	z5.d, p1/m, z31.d
	fmsb	z0.d, p0/m, z3.d, z29.d
	fnmsb	z6.d, p0/m, z8.d, z2.d
	fmsb	z5.d, p0/m, z3.d, z0.d
	fmad	z11.d, p0/m, z3.d, z6.d
	mov	z3.d, z2.d
	fmad	z3.d, p0/m, z5.d, z11.d
	mov	z0.d, z4.d
	ldr	x28, [sp], #16          // 8-byte Folded Reload
	ldr	p4, [sp, #7, mul vl]
	ldr	p5, [sp, #6, mul vl]
	ldr	p6, [sp, #5, mul vl]
	ldr	z8, [sp, #41, mul vl]
	ldr	z9, [sp, #40, mul vl]
	ldr	z10, [sp, #39, mul vl]
	ldr	z11, [sp, #38, mul vl]
	ldr	z12, [sp, #37, mul vl]
	ldr	z13, [sp, #36, mul vl]
	ldr	z14, [sp, #35, mul vl]
	ldr	z15, [sp, #34, mul vl]
	ldr	z16, [sp, #33, mul vl]
	ldr	z17, [sp, #32, mul vl]
	ldr	z18, [sp, #31, mul vl]
	ldr	z19, [sp, #30, mul vl]
	ldr	z20, [sp, #29, mul vl]
	ldr	z21, [sp, #28, mul vl]
	ldr	z22, [sp, #27, mul vl]
	ldr	z23, [sp, #26, mul vl]
	ldr	z24, [sp, #25, mul vl]
	ldr	z25, [sp, #24, mul vl]
	ldr	z26, [sp, #23, mul vl]
	ldr	z27, [sp, #22, mul vl]
	ldr	z28, [sp, #21, mul vl]
	ldr	z29, [sp, #20, mul vl]
	ldr	z30, [sp, #19, mul vl]
	ldr	z31, [sp, #18, mul vl]
	addvl	sp, sp, #31
	addvl	sp, sp, #11
	ret
.Lfunc_end65:
	.size	gammak, .Lfunc_end65-gammak
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3               // -- Begin function xlgamma_u1
.LCPI66_0:
	.xword	-9223372036854775808    // double -0
.LCPI66_1:
	.xword	4608683618675807573     // double 1.3333333333333333
.LCPI66_2:
	.xword	3256102530588868608     // double 4.9090934652977266E-91
.LCPI66_3:
	.xword	5958262307011166208     // double 2.0370359763344861E+90
.LCPI66_4:
	.xword	4593913007051590251     // double 0.13169983884161537
.LCPI66_5:
	.xword	4594161768783599456     // double 0.13860436390467168
.LCPI66_6:
	.xword	4594713362620225905     // double 0.15391416834627195
.LCPI66_7:
	.xword	4595718650926319658     // double 0.18181652394156461
.LCPI66_8:
	.xword	4597174420496535440     // double 0.22222224632662035
.LCPI66_9:
	.xword	4598818590916955404     // double 0.28571428551113409
.LCPI66_10:
	.xword	4600877379321715179     // double 0.40000000000091401
.LCPI66_11:
	.xword	4604180019048437061     // double 0.66666666666666485
.LCPI66_12:
	.xword	4604418534313441775     // double 0.69314718055994529
.LCPI66_13:
	.xword	4358002977218854975     // double 2.3190468138462996E-17
.LCPI66_14:
	.xword	9218868437227405312     // double +Inf
.LCPI66_15:
	.xword	4467570830351532032     // double 4.6566128730773926E-10
.LCPI66_16:
	.xword	-4476578029606273024    // double -2147483648
.LCPI66_17:
	.xword	4845873199050653696     // double 9007199254740992
	.text
	.globl	xlgamma_u1
	.p2align	2
	.type	xlgamma_u1,@function
xlgamma_u1:                             // @xlgamma_u1
	.cfi_startproc
// BB#0:
	addvl	sp, sp, #-25
	str	z8, [sp, #24, mul vl]
	str	z9, [sp, #23, mul vl]
	str	z10, [sp, #22, mul vl]
	str	z11, [sp, #21, mul vl]
	str	z12, [sp, #20, mul vl]
	str	z13, [sp, #19, mul vl]
	str	z14, [sp, #18, mul vl]
	str	z15, [sp, #17, mul vl]
	str	z16, [sp, #16, mul vl]
	str	z17, [sp, #15, mul vl]
	str	z18, [sp, #14, mul vl]
	str	z19, [sp, #13, mul vl]
	str	z20, [sp, #12, mul vl]
	str	z21, [sp, #11, mul vl]
	str	z22, [sp, #10, mul vl]
	str	z23, [sp, #9, mul vl]
	str	z24, [sp, #8, mul vl]
	str	z25, [sp, #7, mul vl]
	str	z26, [sp, #6, mul vl]
	str	z27, [sp, #5, mul vl]
	str	z28, [sp, #4, mul vl]
	str	z29, [sp, #3, mul vl]
	str	z30, [sp, #2, mul vl]
	str	z31, [sp, #1, mul vl]
	addvl	sp, sp, #-3
	str	p4, [sp, #23, mul vl]
	str	p5, [sp, #22, mul vl]
	str	p6, [sp, #21, mul vl]
	str	p7, [sp, #20, mul vl]
	str	p8, [sp, #19, mul vl]
	str	p9, [sp, #18, mul vl]
	str	p10, [sp, #17, mul vl]
	str	p11, [sp, #16, mul vl]
	str	p12, [sp, #15, mul vl]
	str	p13, [sp, #14, mul vl]
	str	p14, [sp, #13, mul vl]
	str	p15, [sp, #12, mul vl]
	str	x28, [sp, #-16]!        // 8-byte Folded Spill
	stp	x29, x30, [sp, #16]     // 8-byte Folded Spill
	add	x29, sp, #16            // =16
.Lcfi485:
	.cfi_def_cfa w29, 16
.Lcfi486:
	.cfi_offset w30, -8
.Lcfi487:
	.cfi_offset w29, -16
.Lcfi488:
	.cfi_offset w28, -32
.Lcfi489:                               // cfi(Z8) = CFA + -16 + VG * 216
	.cfi_escape 0x10, 0x68, 0x0e, 0x11, 0xd8, 0x01, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi490:                               // cfi(Z9) = CFA + -16 + VG * 208
	.cfi_escape 0x10, 0x69, 0x0e, 0x11, 0xd0, 0x01, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi491:                               // cfi(Z10) = CFA + -16 + VG * 200
	.cfi_escape 0x10, 0x6a, 0x0e, 0x11, 0xc8, 0x01, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi492:                               // cfi(Z11) = CFA + -16 + VG * 192
	.cfi_escape 0x10, 0x6b, 0x0e, 0x11, 0xc0, 0x01, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi493:                               // cfi(Z12) = CFA + -16 + VG * 184
	.cfi_escape 0x10, 0x6c, 0x0e, 0x11, 0xb8, 0x01, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi494:                               // cfi(Z13) = CFA + -16 + VG * 176
	.cfi_escape 0x10, 0x6d, 0x0e, 0x11, 0xb0, 0x01, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi495:                               // cfi(Z14) = CFA + -16 + VG * 168
	.cfi_escape 0x10, 0x6e, 0x0e, 0x11, 0xa8, 0x01, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi496:                               // cfi(Z15) = CFA + -16 + VG * 160
	.cfi_escape 0x10, 0x6f, 0x0e, 0x11, 0xa0, 0x01, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi497:                               // cfi(Z16) = CFA + -16 + VG * 152
	.cfi_escape 0x10, 0x70, 0x0e, 0x11, 0x98, 0x01, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi498:                               // cfi(Z17) = CFA + -16 + VG * 144
	.cfi_escape 0x10, 0x71, 0x0e, 0x11, 0x90, 0x01, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi499:                               // cfi(Z18) = CFA + -16 + VG * 136
	.cfi_escape 0x10, 0x72, 0x0e, 0x11, 0x88, 0x01, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi500:                               // cfi(Z19) = CFA + -16 + VG * 128
	.cfi_escape 0x10, 0x73, 0x0e, 0x11, 0x80, 0x01, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi501:                               // cfi(Z20) = CFA + -16 + VG * 120
	.cfi_escape 0x10, 0x74, 0x0e, 0x11, 0xf8, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi502:                               // cfi(Z21) = CFA + -16 + VG * 112
	.cfi_escape 0x10, 0x75, 0x0e, 0x11, 0xf0, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi503:                               // cfi(Z22) = CFA + -16 + VG * 104
	.cfi_escape 0x10, 0x76, 0x0e, 0x11, 0xe8, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi504:                               // cfi(Z23) = CFA + -16 + VG * 96
	.cfi_escape 0x10, 0x77, 0x0e, 0x11, 0xe0, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi505:                               // cfi(Z24) = CFA + -16 + VG * 88
	.cfi_escape 0x10, 0x78, 0x0e, 0x11, 0xd8, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi506:                               // cfi(Z25) = CFA + -16 + VG * 80
	.cfi_escape 0x10, 0x79, 0x0e, 0x11, 0xd0, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi507:                               // cfi(Z26) = CFA + -16 + VG * 72
	.cfi_escape 0x10, 0x7a, 0x0e, 0x11, 0xc8, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi508:                               // cfi(Z27) = CFA + -16 + VG * 64
	.cfi_escape 0x10, 0x7b, 0x0e, 0x11, 0xc0, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi509:                               // cfi(Z28) = CFA + -16 + VG * 56
	.cfi_escape 0x10, 0x7c, 0x0d, 0x11, 0x38, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi510:                               // cfi(Z29) = CFA + -16 + VG * 48
	.cfi_escape 0x10, 0x7d, 0x0d, 0x11, 0x30, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi511:                               // cfi(Z30) = CFA + -16 + VG * 40
	.cfi_escape 0x10, 0x7e, 0x0d, 0x11, 0x28, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi512:                               // cfi(Z31) = CFA + -16 + VG * 32
	.cfi_escape 0x10, 0x7f, 0x0d, 0x11, 0x20, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi513:                               // cfi(P4) = CFA + -16 + VG * 23
	.cfi_escape 0x10, 0x34, 0x0d, 0x11, 0x17, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi514:                               // cfi(P5) = CFA + -16 + VG * 22
	.cfi_escape 0x10, 0x35, 0x0d, 0x11, 0x16, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi515:                               // cfi(P6) = CFA + -16 + VG * 21
	.cfi_escape 0x10, 0x36, 0x0d, 0x11, 0x15, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi516:                               // cfi(P7) = CFA + -16 + VG * 20
	.cfi_escape 0x10, 0x37, 0x0d, 0x11, 0x14, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi517:                               // cfi(P8) = CFA + -16 + VG * 19
	.cfi_escape 0x10, 0x38, 0x0d, 0x11, 0x13, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi518:                               // cfi(P9) = CFA + -16 + VG * 18
	.cfi_escape 0x10, 0x39, 0x0d, 0x11, 0x12, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi519:                               // cfi(P10) = CFA + -16 + VG * 17
	.cfi_escape 0x10, 0x3a, 0x0d, 0x11, 0x11, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi520:                               // cfi(P11) = CFA + -16 + VG * 16
	.cfi_escape 0x10, 0x3b, 0x0d, 0x11, 0x10, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi521:                               // cfi(P12) = CFA + -16 + VG * 15
	.cfi_escape 0x10, 0x3c, 0x0d, 0x11, 0x0f, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi522:                               // cfi(P13) = CFA + -16 + VG * 14
	.cfi_escape 0x10, 0x3d, 0x0d, 0x11, 0x0e, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi523:                               // cfi(P14) = CFA + -16 + VG * 13
	.cfi_escape 0x10, 0x3e, 0x0d, 0x11, 0x0d, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
.Lcfi524:                               // cfi(P15) = CFA + -16 + VG * 12
	.cfi_escape 0x10, 0x3f, 0x0d, 0x11, 0x0c, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1d, 0x00, 0x22
	str	z0, [x29, #3, mul vl]   // 16-byte Folded Spill
	bl	gammak
	adrp	x8, .LCPI66_0
	ldr	d11, [x8, :lo12:.LCPI66_0]
	adrp	x8, .LCPI66_1
	ldr	d12, [x8, :lo12:.LCPI66_1]
	adrp	x8, .LCPI66_2
	ldr	d7, [x8, :lo12:.LCPI66_2]
	adrp	x8, .LCPI66_3
	ldr	d5, [x8, :lo12:.LCPI66_3]
	orr	w8, wzr, #0xfff00000
	mov	z6.s, w8
	orr	w8, wzr, #0x3ff
	mov	z4.s, w8
	mov	w8, #1323
	mov	z10.s, w8
	adrp	x8, .LCPI66_12
	mov	z13.d, d11
	ldr	d11, [x8, :lo12:.LCPI66_12]
	adrp	x8, .LCPI66_13
	mov	z14.d, d12
	ldr	d12, [x8, :lo12:.LCPI66_13]
	adrp	x8, .LCPI66_15
	ldr	d16, [x8, :lo12:.LCPI66_15]
	ptrue	p0.b
	fabs	z17.d, p0/m, z2.d
	and	z2.s, p0/m, z2.s, z13.s
	mov	z13.d, z17.d
	ldr	z18, [x29, #3, mul vl]  // 16-byte Folded Reload
	mov	z7.d, d7
	fmul	z13.d, p0/m, z13.d, z14.d
	mov	z14.d, d16
	eor	z3.s, p0/m, z3.s, z2.s
	mov	z2.d, d5
	fcmgt	p1.d, p0/z, z7.d, z13.d
	fmul	z2.d, p0/m, z2.d, z13.d
	mov	z11.d, d11
	mov	z5.d, d12
	sel	z12.d, p1, z2.d, z13.d
	lsr	z12.d, p0/m, z12.d, #32
	adrp	x8, .LCPI66_16
	and	z12.s, p0/m, z12.s, z6.s
	ldr	d16, [x8, :lo12:.LCPI66_16]
	sel	z10.s, p1, z10.s, z4.s
	lsr	z12.s, p0/m, z12.s, #20
	sub	z12.s, p0/m, z12.s, z10.s
	mov	z15.d, z18.d
	neg	z6.s, p0/m, z12.s
	fmul	z15.d, p0/m, z15.d, z14.d
	mov	z10.d, z6.d
	mov	z14.d, z4.d
	mov	z7.d, d16
	frintz	z13.d, p0/m, z15.d
	asr	z10.s, p0/m, z10.s, #1
	fmad	z7.d, p0/m, z13.d, z18.d
	add	z14.s, p0/m, z14.s, z10.s
	sub	z6.s, p0/m, z6.s, z10.s
	frintz	z13.d, p0/m, z7.d
	lsl	z14.d, p0/m, z14.d, #32
	add	z4.s, p0/m, z4.s, z6.s
	mov	z2.d, z11.d
	fcmeq	p1.d, p0/z, z13.d, z7.d
	scvtf	z7.d, p0/m, z12.s
	lsl	z14.s, p0/m, z14.s, #20
	lsl	z4.d, p0/m, z4.d, #32
	fmul	z2.d, p0/m, z2.d, z7.d
	fmul	z17.d, p0/m, z17.d, z14.d
	lsl	z4.s, p0/m, z4.s, #20
	fnmsb	z11.d, p0/m, z7.d, z2.d
	fmul	z17.d, p0/m, z17.d, z4.d
	fmad	z5.d, p0/m, z7.d, z11.d
	mov	z7.d, z17.d
	fmov	z8.d, #-1.00000000
	mov	z6.d, z17.d
	fadd	z7.d, p0/m, z7.d, #1.0
	fmov	z9.d, #1.00000000
	fadd	z6.d, p0/m, z6.d, z8.d
	mov	z11.d, z7.d
	mov	z13.d, z7.d
	fmul	z3.d, p0/m, z3.d, z14.d
	mov	z12.d, z7.d
	mov	z14.d, z6.d
	fsub	z11.d, p0/m, z11.d, z17.d
	fdivr	z13.d, p0/m, z13.d, z9.d
	fsub	z12.d, p0/m, z12.d, z11.d
	fmsb	z7.d, p0/m, z13.d, z9.d
	fmul	z14.d, p0/m, z14.d, z13.d
	fsub	z9.d, p0/m, z9.d, z11.d
	mov	z11.d, z13.d
	mov	z10.d, z6.d
	fnmsb	z11.d, p0/m, z6.d, z14.d
	fsub	z6.d, p0/m, z6.d, z17.d
	fmul	z3.d, p0/m, z3.d, z4.d
	mov	z4.d, z17.d
	fsub	z17.d, p0/m, z17.d, z12.d
	fsub	z10.d, p0/m, z10.d, z6.d
	adrp	x8, .LCPI66_4
	fsub	z8.d, p0/m, z8.d, z6.d
	fadd	z17.d, p0/m, z17.d, z9.d
	fsub	z4.d, p0/m, z4.d, z10.d
	ldr	d6, [x8, :lo12:.LCPI66_4]
	adrp	x8, .LCPI66_5
	fadd	z4.d, p0/m, z4.d, z8.d
	ldr	d8, [x8, :lo12:.LCPI66_5]
	adrp	x8, .LCPI66_6
	fadd	z17.d, p0/m, z17.d, z3.d
	fmsb	z17.d, p0/m, z13.d, z7.d
	ldr	d7, [x8, :lo12:.LCPI66_6]
	adrp	x8, .LCPI66_7
	ldr	d9, [x8, :lo12:.LCPI66_7]
	adrp	x8, .LCPI66_8
	fadd	z4.d, p0/m, z4.d, z3.d
	mov	z3.d, d6
	ldr	d6, [x8, :lo12:.LCPI66_8]
	adrp	x8, .LCPI66_17
	fmad	z4.d, p0/m, z13.d, z11.d
	ldr	d10, [x8, :lo12:.LCPI66_17]
	adrp	x8, .LCPI66_9
	mov	z11.d, z14.d
	mov	z8.d, d8
	fmad	z11.d, p0/m, z17.d, z4.d
	mov	z4.d, d7
	ldr	d7, [x8, :lo12:.LCPI66_9]
	adrp	x8, .LCPI66_14
	ldr	d12, [x8, :lo12:.LCPI66_14]
	mov	z13.d, z18.d
	mov	z10.d, d10
	fcmle	p3.d, p0/z, z13.d, #0.0
	fcmeq	p2.d, p0/z, z13.d, z13.d
	fabs	z13.d, p0/m, z13.d
	fcmgt	p4.d, p0/z, z13.d, z10.d
	mov	z10.d, d12
	orr	p1.b, p0/z, p1.b, p4.b
	fcmeq	p4.d, p0/z, z13.d, z10.d
	mov	z13.d, z14.d
	adrp	x8, .LCPI66_10
	fmul	z13.d, p0/m, z13.d, z13.d
	ldr	d12, [x8, :lo12:.LCPI66_10]
	fmad	z8.d, p0/m, z13.d, z3.d
	fmad	z8.d, p0/m, z13.d, z4.d
	mov	z4.d, d9
	adrp	x8, .LCPI66_11
	fmad	z8.d, p0/m, z13.d, z4.d
	mov	z4.d, d6
	ldr	d9, [x8, :lo12:.LCPI66_11]
	mov	z6.d, d7
	fmad	z8.d, p0/m, z13.d, z4.d
	mov	z4.d, d12
	fmad	z8.d, p0/m, z13.d, z6.d
	mov	z6.d, z14.d
	fmad	z8.d, p0/m, z13.d, z4.d
	mov	z4.d, z14.d
	fadd	z6.d, p0/m, z6.d, z6.d
	fnmsb	z4.d, p0/m, z4.d, z13.d
	mov	z7.d, d9
	fmad	z6.d, p0/m, z11.d, z4.d
	mov	z4.d, z13.d
	fmad	z8.d, p0/m, z13.d, z7.d
	mov	z7.d, z13.d
	fmul	z4.d, p0/m, z4.d, z14.d
	fnmsb	z7.d, p0/m, z14.d, z4.d
	fmad	z6.d, p0/m, z14.d, z7.d
	fmad	z13.d, p0/m, z11.d, z6.d
	mov	z6.d, z4.d
	mov	z7.d, z2.d
	fmul	z6.d, p0/m, z6.d, z8.d
	fmul	z14.d, p0/m, z14.d, #2.0
	fnmsb	z4.d, p0/m, z8.d, z6.d
	fadd	z7.d, p0/m, z7.d, z14.d
	fmad	z13.d, p0/m, z8.d, z4.d
	mov	z4.d, z7.d
	mov	z3.d, z0.d
	fsub	z2.d, p0/m, z2.d, z7.d
	fadd	z4.d, p0/m, z4.d, z6.d
	fadd	z2.d, p0/m, z2.d, z14.d
	fadd	z3.d, p0/m, z3.d, z4.d
	fmul	z11.d, p0/m, z11.d, #2.0
	fadd	z2.d, p0/m, z2.d, z5.d
	fsub	z7.d, p0/m, z7.d, z4.d
	mov	z5.d, z3.d
	fadd	z2.d, p0/m, z2.d, z11.d
	fadd	z7.d, p0/m, z7.d, z6.d
	mov	z6.d, z3.d
	fsub	z5.d, p0/m, z5.d, z0.d
	fadd	z7.d, p0/m, z7.d, z2.d
	fsub	z6.d, p0/m, z6.d, z5.d
	fadd	z7.d, p0/m, z7.d, z13.d
	fsub	z4.d, p0/m, z4.d, z5.d
	fsub	z0.d, p0/m, z0.d, z6.d
	fadd	z1.d, p0/m, z1.d, z7.d
	fadd	z0.d, p0/m, z0.d, z4.d
	fadd	z0.d, p0/m, z0.d, z1.d
	fadd	z3.d, p0/m, z3.d, z0.d
	and	p1.b, p0/z, p3.b, p1.b
	bic	p2.b, p0/z, p2.b, p4.b
	fcmne	p3.d, p0/z, z3.d, z3.d
	and	p2.b, p0/z, p2.b, p3.b
	ldp	x29, x30, [sp, #16]     // 8-byte Folded Reload
	orr	p1.b, p0/z, p1.b, p2.b
	orr	p0.b, p0/z, p4.b, p1.b
	sel	z0.d, p0, z10.d, z3.d
	ldr	x28, [sp], #16          // 8-byte Folded Reload
	ldr	p4, [sp, #23, mul vl]
	ldr	p5, [sp, #22, mul vl]
	ldr	p6, [sp, #21, mul vl]
	ldr	p7, [sp, #20, mul vl]
	ldr	p8, [sp, #19, mul vl]
	ldr	p9, [sp, #18, mul vl]
	ldr	p10, [sp, #17, mul vl]
	ldr	p11, [sp, #16, mul vl]
	ldr	p12, [sp, #15, mul vl]
	ldr	p13, [sp, #14, mul vl]
	ldr	p14, [sp, #13, mul vl]
	ldr	p15, [sp, #12, mul vl]
	ldr	z8, [sp, #27, mul vl]
	ldr	z9, [sp, #26, mul vl]
	ldr	z10, [sp, #25, mul vl]
	ldr	z11, [sp, #24, mul vl]
	ldr	z12, [sp, #23, mul vl]
	ldr	z13, [sp, #22, mul vl]
	ldr	z14, [sp, #21, mul vl]
	ldr	z15, [sp, #20, mul vl]
	ldr	z16, [sp, #19, mul vl]
	ldr	z17, [sp, #18, mul vl]
	ldr	z18, [sp, #17, mul vl]
	ldr	z19, [sp, #16, mul vl]
	ldr	z20, [sp, #15, mul vl]
	ldr	z21, [sp, #14, mul vl]
	ldr	z22, [sp, #13, mul vl]
	ldr	z23, [sp, #12, mul vl]
	ldr	z24, [sp, #11, mul vl]
	ldr	z25, [sp, #10, mul vl]
	ldr	z26, [sp, #9, mul vl]
	ldr	z27, [sp, #8, mul vl]
	ldr	z28, [sp, #7, mul vl]
	ldr	z29, [sp, #6, mul vl]
	ldr	z30, [sp, #5, mul vl]
	ldr	z31, [sp, #4, mul vl]
	addvl	sp, sp, #28
	ret
.Lfunc_end66:
	.size	xlgamma_u1, .Lfunc_end66-xlgamma_u1
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3               // -- Begin function xerf_u1
.LCPI67_0:
	.xword	4615514078110652826     // double 3.7000000000000002
.LCPI67_1:
	.xword	-4874312480130436081    // double -5.8467504042696105E-18
.LCPI67_2:
	.xword	4404484889311462385     // double 2.8309545220877177E-14
.LCPI67_3:
	.xword	4305457732057471131     // double 6.8010724013953922E-21
.LCPI67_4:
	.xword	4379157735021094665     // double 6.0766910488126079E-16
.LCPI67_5:
	.xword	-4793362560700331164    // double -1.5094919461794819E-12
.LCPI67_6:
	.xword	-4895440368529554443    // double -2.1617662475700564E-19
.LCPI67_7:
	.xword	-4818589597450472199    // double -3.0075186096048938E-14
.LCPI67_8:
	.xword	4450976154296021348     // double 3.8278571778071732E-11
.LCPI67_9:
	.xword	4347565692378024983     // double 4.6959191733015988E-18
.LCPI67_10:
	.xword	4427203307136588730     // double 9.427906260824646E-13
.LCPI67_11:
	.xword	-4754366819839945120    // double -6.1397339215589872E-10
.LCPI67_12:
	.xword	-4856546062657850516    // double -9.0491404198880108E-17
.LCPI67_13:
	.xword	-4776323275816750080    // double -2.1001109082693936E-11
.LCPI67_14:
	.xword	4485022845440445189     // double 6.9853879346080388E-9
.LCPI67_15:
	.xword	4385784297979637416     // double 1.6340189035574115E-15
.LCPI67_16:
	.xword	4465400618269499235     // double 3.5346395234612235E-10
.LCPI67_17:
	.xword	-4724255034221860493    // double -5.9882245130343715E-8
.LCPI67_18:
	.xword	-4819037581971740838    // double -2.7834857863334552E-14
.LCPI67_19:
	.xword	-4741154407314109567    // double -4.6649677282853959E-9
.LCPI67_20:
	.xword	4511166212760762253     // double 4.0057169523553466E-7
.LCPI67_21:
	.xword	4422367955339444987     // double 4.4632212767864127E-13
.LCPI67_22:
	.xword	4497559723007584920     // double 4.9438232837690005E-8
.LCPI67_23:
	.xword	-4701227119059690816    // double -2.1321901045757844E-6
.LCPI67_24:
	.xword	-4783521734061458053    // double -6.711366622850139E-12
.LCPI67_25:
	.xword	-4711704334383104171    // double -4.2712033947611483E-7
.LCPI67_26:
	.xword	4531484867320973498     // double 9.0924613040426303E-6
.LCPI67_27:
	.xword	4456846938535063604     // double 9.4227590502326583E-11
.LCPI67_28:
	.xword	4524274416005875051     // double 3.0340676774049159E-6
.LCPI67_29:
	.xword	-4683703132533934301    // double -3.0791880809662055E-5
.LCPI67_30:
	.xword	-4749857858646930531    // double -1.2290555301002285E-9
.LCPI67_31:
	.xword	-4687508113384576432    // double -1.7762952890668711E-5
.LCPI67_32:
	.xword	4545510289337070703     // double 7.9714134430823708E-5
.LCPI67_33:
	.xword	4490032028089190689     // double 1.480719281585085E-8
.LCPI67_34:
	.xword	4545918430328863102     // double 8.524547630559505E-5
.LCPI67_35:
	.xword	-4674119738223317607    // double -1.3878532152254429E-4
.LCPI67_36:
	.xword	-4718093167796951609    // double -1.6365844691234027E-7
.LCPI67_37:
	.xword	-4668666359066672496    // double -3.2905829449617844E-4
.LCPI67_38:
	.xword	4544402204181047013     // double 6.469678026257591E-5
.LCPI67_39:
	.xword	4520380840337101212     // double 1.6462114365889234E-6
.LCPI67_40:
	.xword	4562083095839691354     // double 9.6969660687891012E-4
.LCPI67_41:
	.xword	4557747815107278878     // double 4.9966452803729459E-4
.LCPI67_42:
	.xword	-4688443862473981206    // double -1.4925650358406249E-5
.LCPI67_43:
	.xword	-4657370405635556213    // double -0.0018125276280469861
.LCPI67_44:
	.xword	-4658245358435039753    // double -0.0016228024828425205
.LCPI67_45:
	.xword	4548523690078996920     // double 1.2055332981789665E-4
.LCPI67_46:
	.xword	-4666019570636296024    // double -4.725409828123619E-4
.LCPI67_47:
	.xword	4550091504999408826     // double 1.6153205570493772E-4
.LCPI67_48:
	.xword	-4662348373540205692    // double -8.5483270234508512E-4
.LCPI67_49:
	.xword	4581682145429087205     // double 0.020903154279242293
.LCPI67_50:
	.xword	4581177589213720422     // double 0.019152623255748756
.LCPI67_51:
	.xword	4572672858297640256     // double 0.0052239776254421888
.LCPI67_52:
	.xword	-4631126855220108049    // double -0.10520419218427766
.LCPI67_53:
	.xword	-4631301404821904836    // double -0.10278182984860335
.LCPI67_54:
	.xword	-4639971168975549614    // double -0.026866170645131256
.LCPI67_55:
	.xword	-4619481432501200228    // double -0.63453518087665683
.LCPI67_56:
	.xword	-4619462678601655616    // double -0.63661728198425038
.LCPI67_57:
	.xword	4592795249457507299     // double 0.11283791670955128
.LCPI67_58:
	.xword	-4615606658927482022    // double -1.1294429291035244
.LCPI67_59:
	.xword	-4615611447778149990    // double -1.1283795906489105
.LCPI67_60:
	.xword	-4622924726274917913    // double -0.37612638903183754
.LCPI67_61:
	.xword	4553240490951061146     // double 2.4963035690526438E-4
.LCPI67_62:
	.xword	4495243483381545681     // double 3.4110644736196138E-8
.LCPI67_63:
	.xword	4607760587169110893     // double 1.1283791670955126
.LCPI67_64:
	.xword	-4919711954714341753    // double -5.436266503485626E-21
.LCPI67_65:
	.xword	-4969705792003016664    // double -2.4875650708323294E-24
.LCPI67_66:
	.xword	4355453881213250925     // double 1.5335459613165823E-17
.LCPI67_67:
	.xword	4609176140021203710     // double 1.4426950408889634
.LCPI67_68:
	.xword	-4618953502541336576    // double -0.69314718055966296
.LCPI67_69:
	.xword	-4804251826558276378    // double -2.8235290563031577E-13
.LCPI67_70:
	.xword	4477133192604166620     // double 2.092255183563157E-9
.LCPI67_71:
	.xword	4460259295602612556     // double 1.6024722197099321E-10
.LCPI67_72:
	.xword	4493156822010575542     // double 2.5052300237826445E-8
.LCPI67_73:
	.xword	4508805044344813148     // double 2.7557248009021353E-7
.LCPI67_74:
	.xword	4523617214214796886     // double 2.7557318923860444E-6
.LCPI67_75:
	.xword	4537941361687982263     // double 2.4801587356058151E-5
.LCPI67_76:
	.xword	4551452160554094594     // double 1.9841269841480719E-4
.LCPI67_77:
	.xword	4564047942368970188     // double 0.0013888888888867633
.LCPI67_78:
	.xword	4575957461383581977     // double 0.008333333333333347
.LCPI67_79:
	.xword	4586165620538955098     // double 0.041666666666666699
.LCPI67_80:
	.xword	4595172819793696085     // double 0.16666666666666666
.LCPI67_81:
	.xword	-4571364728013586432    // double -1000
.LCPI67_82:
	.xword	-9223372036854775808    // double -0
.LCPI67_83:
	.xword	9221120237041090560     // double NaN
	.text
	.globl	xerf_u1
	.p2align	2
	.type	xerf_u1,@function
xerf_u1:                                // @xerf_u1
	.cfi_startproc
// BB#0:
	addvl	sp, sp, #-25
	str	z8, [sp, #24, mul vl]
	str	z9, [sp, #23, mul vl]
	str	z10, [sp, #22, mul vl]
	str	z11, [sp, #21, mul vl]
	str	z12, [sp, #20, mul vl]
	str	z13, [sp, #19, mul vl]
	str	z14, [sp, #18, mul vl]
	str	z15, [sp, #17, mul vl]
	str	z16, [sp, #16, mul vl]
	str	z17, [sp, #15, mul vl]
	str	z18, [sp, #14, mul vl]
	str	z19, [sp, #13, mul vl]
	str	z20, [sp, #12, mul vl]
	str	z21, [sp, #11, mul vl]
	str	z22, [sp, #10, mul vl]
	str	z23, [sp, #9, mul vl]
	str	z24, [sp, #8, mul vl]
	str	z25, [sp, #7, mul vl]
	str	z26, [sp, #6, mul vl]
	str	z27, [sp, #5, mul vl]
	str	z28, [sp, #4, mul vl]
	str	z29, [sp, #3, mul vl]
	str	z30, [sp, #2, mul vl]
	str	z31, [sp, #1, mul vl]
.Lcfi525:                               // cfa = SP + 0 + VG * 200
	.cfi_escape 0x0f, 0x0e, 0x11, 0xc8, 0x01, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi526:                               // cfi(Z8) = SP + 0 + VG * 192
	.cfi_escape 0x10, 0x68, 0x0e, 0x11, 0xc0, 0x01, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi527:                               // cfi(Z9) = SP + 0 + VG * 184
	.cfi_escape 0x10, 0x69, 0x0e, 0x11, 0xb8, 0x01, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi528:                               // cfi(Z10) = SP + 0 + VG * 176
	.cfi_escape 0x10, 0x6a, 0x0e, 0x11, 0xb0, 0x01, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi529:                               // cfi(Z11) = SP + 0 + VG * 168
	.cfi_escape 0x10, 0x6b, 0x0e, 0x11, 0xa8, 0x01, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi530:                               // cfi(Z12) = SP + 0 + VG * 160
	.cfi_escape 0x10, 0x6c, 0x0e, 0x11, 0xa0, 0x01, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi531:                               // cfi(Z13) = SP + 0 + VG * 152
	.cfi_escape 0x10, 0x6d, 0x0e, 0x11, 0x98, 0x01, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi532:                               // cfi(Z14) = SP + 0 + VG * 144
	.cfi_escape 0x10, 0x6e, 0x0e, 0x11, 0x90, 0x01, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi533:                               // cfi(Z15) = SP + 0 + VG * 136
	.cfi_escape 0x10, 0x6f, 0x0e, 0x11, 0x88, 0x01, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi534:                               // cfi(Z16) = SP + 0 + VG * 128
	.cfi_escape 0x10, 0x70, 0x0e, 0x11, 0x80, 0x01, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi535:                               // cfi(Z17) = SP + 0 + VG * 120
	.cfi_escape 0x10, 0x71, 0x0e, 0x11, 0xf8, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi536:                               // cfi(Z18) = SP + 0 + VG * 112
	.cfi_escape 0x10, 0x72, 0x0e, 0x11, 0xf0, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi537:                               // cfi(Z19) = SP + 0 + VG * 104
	.cfi_escape 0x10, 0x73, 0x0e, 0x11, 0xe8, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi538:                               // cfi(Z20) = SP + 0 + VG * 96
	.cfi_escape 0x10, 0x74, 0x0e, 0x11, 0xe0, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi539:                               // cfi(Z21) = SP + 0 + VG * 88
	.cfi_escape 0x10, 0x75, 0x0e, 0x11, 0xd8, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi540:                               // cfi(Z22) = SP + 0 + VG * 80
	.cfi_escape 0x10, 0x76, 0x0e, 0x11, 0xd0, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi541:                               // cfi(Z23) = SP + 0 + VG * 72
	.cfi_escape 0x10, 0x77, 0x0e, 0x11, 0xc8, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi542:                               // cfi(Z24) = SP + 0 + VG * 64
	.cfi_escape 0x10, 0x78, 0x0e, 0x11, 0xc0, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi543:                               // cfi(Z25) = SP + 0 + VG * 56
	.cfi_escape 0x10, 0x79, 0x0d, 0x11, 0x38, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi544:                               // cfi(Z26) = SP + 0 + VG * 48
	.cfi_escape 0x10, 0x7a, 0x0d, 0x11, 0x30, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi545:                               // cfi(Z27) = SP + 0 + VG * 40
	.cfi_escape 0x10, 0x7b, 0x0d, 0x11, 0x28, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi546:                               // cfi(Z28) = SP + 0 + VG * 32
	.cfi_escape 0x10, 0x7c, 0x0d, 0x11, 0x20, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi547:                               // cfi(Z29) = SP + 0 + VG * 24
	.cfi_escape 0x10, 0x7d, 0x0d, 0x11, 0x18, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi548:                               // cfi(Z30) = SP + 0 + VG * 16
	.cfi_escape 0x10, 0x7e, 0x0d, 0x11, 0x10, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi549:                               // cfi(Z31) = SP + 0 + VG * 8
	.cfi_escape 0x10, 0x7f, 0x0d, 0x11, 0x08, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
	adrp	x8, .LCPI67_0
	mov	z2.d, z0.d
	ldr	d0, [x8, :lo12:.LCPI67_0]
	adrp	x8, .LCPI67_1
	ldr	d1, [x8, :lo12:.LCPI67_1]
	adrp	x8, .LCPI67_2
	str	z2, [sp]                // 16-byte Folded Spill
	mov	z10.d, d0
	ldr	d0, [x8, :lo12:.LCPI67_2]
	adrp	x8, .LCPI67_3
	mov	z8.d, d1
	ldr	d1, [x8, :lo12:.LCPI67_3]
	adrp	x8, .LCPI67_4
	mov	z9.d, d0
	ldr	d0, [x8, :lo12:.LCPI67_4]
	adrp	x8, .LCPI67_5
	mov	z3.d, d1
	ldr	d1, [x8, :lo12:.LCPI67_5]
	adrp	x8, .LCPI67_6
	mov	z11.d, d0
	ldr	d0, [x8, :lo12:.LCPI67_6]
	adrp	x8, .LCPI67_7
	mov	z13.d, d1
	ldr	d1, [x8, :lo12:.LCPI67_7]
	adrp	x8, .LCPI67_8
	mov	z4.d, d0
	ldr	d0, [x8, :lo12:.LCPI67_8]
	adrp	x8, .LCPI67_9
	mov	z12.d, d1
	ldr	d1, [x8, :lo12:.LCPI67_9]
	adrp	x8, .LCPI67_10
	mov	z14.d, d0
	ldr	d0, [x8, :lo12:.LCPI67_10]
	adrp	x8, .LCPI67_11
	mov	z5.d, d1
	ldr	d1, [x8, :lo12:.LCPI67_11]
	adrp	x8, .LCPI67_12
	mov	z15.d, d0
	ldr	d0, [x8, :lo12:.LCPI67_12]
	adrp	x8, .LCPI67_13
	mov	z17.d, d1
	ldr	d1, [x8, :lo12:.LCPI67_13]
	adrp	x8, .LCPI67_14
	mov	z6.d, d0
	ldr	d0, [x8, :lo12:.LCPI67_14]
	adrp	x8, .LCPI67_15
	mov	z16.d, d1
	ldr	d1, [x8, :lo12:.LCPI67_15]
	adrp	x8, .LCPI67_16
	mov	z18.d, d0
	ldr	d0, [x8, :lo12:.LCPI67_16]
	adrp	x8, .LCPI67_17
	mov	z7.d, d1
	ldr	d1, [x8, :lo12:.LCPI67_17]
	adrp	x8, .LCPI67_19
	mov	z19.d, d0
	ldr	d0, [x8, :lo12:.LCPI67_19]
	adrp	x8, .LCPI67_20
	mov	z20.d, d1
	ldr	d1, [x8, :lo12:.LCPI67_20]
	adrp	x8, .LCPI67_22
	mov	z21.d, d0
	ldr	d0, [x8, :lo12:.LCPI67_22]
	adrp	x8, .LCPI67_23
	mov	z22.d, d1
	ldr	d1, [x8, :lo12:.LCPI67_23]
	adrp	x8, .LCPI67_25
	mov	z23.d, d0
	ldr	d0, [x8, :lo12:.LCPI67_25]
	adrp	x8, .LCPI67_26
	mov	z24.d, d1
	ldr	d1, [x8, :lo12:.LCPI67_26]
	adrp	x8, .LCPI67_28
	mov	z25.d, d0
	ldr	d0, [x8, :lo12:.LCPI67_28]
	adrp	x8, .LCPI67_29
	mov	z26.d, d1
	ldr	d1, [x8, :lo12:.LCPI67_29]
	adrp	x8, .LCPI67_31
	mov	z27.d, d0
	ldr	d0, [x8, :lo12:.LCPI67_31]
	adrp	x8, .LCPI67_32
	mov	z28.d, d1
	ldr	d1, [x8, :lo12:.LCPI67_32]
	adrp	x8, .LCPI67_34
	ptrue	p0.b
	mov	z29.d, d0
	ldr	d0, [x8, :lo12:.LCPI67_34]
	adrp	x8, .LCPI67_35
	fabs	z2.d, p0/m, z2.d
	mov	z30.d, d1
	ldr	d1, [x8, :lo12:.LCPI67_35]
	adrp	x8, .LCPI67_37
	fcmgt	p1.d, p0/z, z10.d, z2.d
	ldr	d10, [x8, :lo12:.LCPI67_37]
	adrp	x8, .LCPI67_38
	mov	z8.d, p1/m, z9.d
	sel	z9.d, p1, z13.d, z11.d
	ldr	d11, [x8, :lo12:.LCPI67_38]
	adrp	x8, .LCPI67_40
	mov	z31.d, d0
	mov	z0.d, d1
	mov	z1.d, d10
	sel	z10.d, p1, z14.d, z12.d
	ldr	d12, [x8, :lo12:.LCPI67_40]
	adrp	x8, .LCPI67_41
	ldr	d13, [x8, :lo12:.LCPI67_41]
	adrp	x8, .LCPI67_43
	mov	z14.d, d11
	sel	z11.d, p1, z17.d, z15.d
	ldr	d15, [x8, :lo12:.LCPI67_43]
	adrp	x8, .LCPI67_44
	mov	z17.d, d12
	sel	z12.d, p1, z18.d, z16.d
	ldr	d18, [x8, :lo12:.LCPI67_44]
	adrp	x8, .LCPI67_46
	mov	z16.d, d13
	sel	z13.d, p1, z20.d, z19.d
	ldr	d20, [x8, :lo12:.LCPI67_46]
	adrp	x8, .LCPI67_47
	mov	z19.d, d15
	sel	z15.d, p1, z22.d, z21.d
	ldr	d21, [x8, :lo12:.LCPI67_47]
	adrp	x8, .LCPI67_49
	ldr	d22, [x8, :lo12:.LCPI67_49]
	adrp	x8, .LCPI67_50
	mov	z18.d, d18
	sel	z24.d, p1, z24.d, z23.d
	mov	z20.d, d20
	sel	z23.d, p1, z26.d, z25.d
	mov	z26.d, d21
	ldr	d21, [x8, :lo12:.LCPI67_50]
	adrp	x8, .LCPI67_52
	mov	z27.d, p1/m, z28.d
	mov	z28.d, d22
	ldr	d22, [x8, :lo12:.LCPI67_52]
	adrp	x8, .LCPI67_53
	sel	z25.d, p1, z30.d, z29.d
	ldr	d30, [x8, :lo12:.LCPI67_53]
	adrp	x8, .LCPI67_55
	mov	z29.d, d21
	sel	z21.d, p1, z14.d, z1.d
	ldr	d1, [x8, :lo12:.LCPI67_55]
	adrp	x8, .LCPI67_56
	sel	z0.d, p1, z0.d, z31.d
	mov	z31.d, d22
	sel	z22.d, p1, z16.d, z17.d
	ldr	d16, [x8, :lo12:.LCPI67_56]
	adrp	x8, .LCPI67_58
	sel	z17.d, p1, z18.d, z19.d
	ldr	d18, [x8, :lo12:.LCPI67_58]
	adrp	x8, .LCPI67_59
	sel	z19.d, p1, z26.d, z20.d
	ldr	d20, [x8, :lo12:.LCPI67_59]
	adrp	x8, .LCPI67_61
	mov	z14.d, d30
	sel	z26.d, p1, z29.d, z28.d
	ldr	d28, [x8, :lo12:.LCPI67_61]
	adrp	x8, .LCPI67_62
	mov	z1.d, d1
	mov	z16.d, d16
	sel	z29.d, p1, z14.d, z31.d
	ldr	d14, [x8, :lo12:.LCPI67_62]
	adrp	x8, .LCPI67_64
	mov	z18.d, d18
	mov	z20.d, d20
	mov	z1.d, p1/m, z16.d
	ldr	d16, [x8, :lo12:.LCPI67_64]
	adrp	x8, .LCPI67_65
	mov	z18.d, p1/m, z20.d
	ldr	d20, [x8, :lo12:.LCPI67_65]
	mov	z28.d, d28
	mov	z14.d, d14
	adrp	x8, .LCPI67_18
	mov	z16.d, d16
	mov	z28.d, p1/m, z14.d
	ldr	d30, [x8, :lo12:.LCPI67_18]
	adrp	x8, .LCPI67_21
	mov	z14.d, d20
	fmov	z31.d, #1.00000000
	sel	z14.d, p1, z14.d, z16.d
	ldr	d16, [x8, :lo12:.LCPI67_21]
	adrp	x8, .LCPI67_24
	fcmgt	p1.d, p0/z, z31.d, z2.d
	mov	z8.d, p1/m, z3.d
	ldr	d3, [x8, :lo12:.LCPI67_24]
	adrp	x8, .LCPI67_27
	mov	z9.d, p1/m, z4.d
	ldr	d4, [x8, :lo12:.LCPI67_27]
	adrp	x8, .LCPI67_30
	mov	z10.d, p1/m, z5.d
	ldr	d5, [x8, :lo12:.LCPI67_30]
	adrp	x8, .LCPI67_33
	mov	z11.d, p1/m, z6.d
	ldr	d6, [x8, :lo12:.LCPI67_33]
	adrp	x8, .LCPI67_36
	mov	z20.d, d30
	sel	z7.d, p1, z7.d, z12.d
	ldr	d12, [x8, :lo12:.LCPI67_36]
	adrp	x8, .LCPI67_39
	mov	z16.d, d16
	mov	z13.d, p1/m, z20.d
	ldr	d20, [x8, :lo12:.LCPI67_39]
	adrp	x8, .LCPI67_42
	mov	z3.d, d3
	mov	z15.d, p1/m, z16.d
	ldr	d16, [x8, :lo12:.LCPI67_42]
	adrp	x8, .LCPI67_45
	mov	z4.d, d4
	mov	z24.d, p1/m, z3.d
	ldr	d3, [x8, :lo12:.LCPI67_45]
	adrp	x8, .LCPI67_48
	mov	z5.d, d5
	mov	z23.d, p1/m, z4.d
	ldr	d4, [x8, :lo12:.LCPI67_48]
	adrp	x8, .LCPI67_51
	mov	z6.d, d6
	mov	z27.d, p1/m, z5.d
	ldr	d5, [x8, :lo12:.LCPI67_51]
	adrp	x8, .LCPI67_54
	mov	z25.d, p1/m, z6.d
	ldr	d6, [x8, :lo12:.LCPI67_54]
	mov	z12.d, d12
	adrp	x8, .LCPI67_57
	mov	z20.d, d20
	mov	z16.d, d16
	mov	z3.d, d3
	mov	z4.d, d4
	mov	z5.d, d5
	mov	z0.d, p1/m, z12.d
	mov	z12.d, d6
	ldr	d6, [x8, :lo12:.LCPI67_57]
	adrp	x8, .LCPI67_60
	sel	z20.d, p1, z20.d, z21.d
	mov	z17.d, p1/m, z3.d
	mov	z21.d, d6
	ldr	d6, [x8, :lo12:.LCPI67_60]
	adrp	x8, .LCPI67_63
	ldr	d3, [x8, :lo12:.LCPI67_63]
	sel	z16.d, p1, z16.d, z22.d
	mov	z22.d, d6
	sel	z6.d, p1, z5.d, z26.d
	mov	z5.d, d3
	sel	z3.d, p1, z21.d, z1.d
	mov	z21.d, z2.d
	fmul	z21.d, p0/m, z21.d, z21.d
	adrp	x8, .LCPI67_66
	sel	z21.d, p1, z21.d, z2.d
	mov	z19.d, p1/m, z4.d
	sel	z4.d, p1, z12.d, z29.d
	ldr	d12, [x8, :lo12:.LCPI67_66]
	adrp	x8, .LCPI67_67
	fmad	z8.d, p0/m, z21.d, z9.d
	sel	z1.d, p1, z22.d, z18.d
	ldr	d18, [x8, :lo12:.LCPI67_67]
	adrp	x8, .LCPI67_68
	fmad	z8.d, p0/m, z21.d, z10.d
	ldr	d9, [x8, :lo12:.LCPI67_68]
	fmad	z8.d, p0/m, z21.d, z11.d
	adrp	x8, .LCPI67_69
	fmad	z8.d, p0/m, z21.d, z7.d
	ldr	d7, [x8, :lo12:.LCPI67_69]
	adrp	x8, .LCPI67_70
	mov	z12.d, d12
	mov	z10.d, d18
	mov	z11.d, d9
	fmad	z8.d, p0/m, z21.d, z13.d
	mov	z13.d, d7
	ldr	d7, [x8, :lo12:.LCPI67_70]
	fmad	z8.d, p0/m, z21.d, z15.d
	fmad	z8.d, p0/m, z21.d, z24.d
	adrp	x8, .LCPI67_71
	fmad	z8.d, p0/m, z21.d, z23.d
	mov	z15.d, d7
	ldr	d7, [x8, :lo12:.LCPI67_71]
	fmad	z8.d, p0/m, z21.d, z27.d
	fmad	z8.d, p0/m, z21.d, z25.d
	adrp	x8, .LCPI67_72
	fmad	z8.d, p0/m, z21.d, z0.d
	mov	z9.d, d7
	ldr	d7, [x8, :lo12:.LCPI67_72]
	fmad	z8.d, p0/m, z21.d, z20.d
	fmad	z8.d, p0/m, z21.d, z16.d
	fmad	z8.d, p0/m, z21.d, z17.d
	adrp	x8, .LCPI67_73
	fmad	z8.d, p0/m, z21.d, z19.d
	mov	z0.d, d7
	ldr	d7, [x8, :lo12:.LCPI67_73]
	fmad	z8.d, p0/m, z21.d, z6.d
	fmad	z8.d, p0/m, z21.d, z4.d
	fmad	z8.d, p0/m, z21.d, z3.d
	adrp	x8, .LCPI67_74
	fmad	z8.d, p0/m, z21.d, z1.d
	mov	z16.d, d7
	ldr	d7, [x8, :lo12:.LCPI67_74]
	adrp	x8, .LCPI67_75
	mov	z3.d, z8.d
	ldr	d6, [x8, :lo12:.LCPI67_75]
	fmul	z3.d, p0/m, z3.d, z21.d
	sel	z5.d, p1, z5.d, z28.d
	mov	z4.d, z3.d
	sel	z1.d, p1, z12.d, z14.d
	fnmsb	z8.d, p0/m, z21.d, z3.d
	fadd	z4.d, p0/m, z4.d, z5.d
	adrp	x8, .LCPI67_76
	fadd	z8.d, p0/m, z8.d, z1.d
	mov	z1.d, z4.d
	mov	z17.d, d7
	mov	z18.d, d6
	ldr	d6, [x8, :lo12:.LCPI67_76]
	mov	z7.d, z4.d
	fsub	z1.d, p0/m, z1.d, z3.d
	fsub	z7.d, p0/m, z7.d, z1.d
	fsub	z5.d, p0/m, z5.d, z1.d
	fsub	z3.d, p0/m, z3.d, z7.d
	fadd	z3.d, p0/m, z3.d, z5.d
	mov	z1.d, d6
	mov	z6.d, z4.d
	fadd	z3.d, p0/m, z3.d, z8.d
	fadd	z6.d, p0/m, z6.d, z3.d
	fmul	z6.d, p0/m, z6.d, z10.d
	frinta	z8.d, p0/m, z6.d
	mov	z10.d, z8.d
	adrp	x8, .LCPI67_77
	mov	z5.d, z4.d
	fmul	z10.d, p0/m, z10.d, z11.d
	ldr	d12, [x8, :lo12:.LCPI67_77]
	fadd	z5.d, p0/m, z5.d, z10.d
	mov	z6.d, z5.d
	mov	z11.d, z5.d
	fsub	z6.d, p0/m, z6.d, z4.d
	adrp	x8, .LCPI67_78
	frinta	z7.d, p0/m, z8.d
	fmul	z8.d, p0/m, z8.d, z13.d
	fsub	z11.d, p0/m, z11.d, z6.d
	fsub	z10.d, p0/m, z10.d, z6.d
	mov	z6.d, z5.d
	mov	z13.d, z4.d
	fadd	z6.d, p0/m, z6.d, z8.d
	fsub	z13.d, p0/m, z13.d, z11.d
	mov	z11.d, d12
	ldr	d12, [x8, :lo12:.LCPI67_78]
	fmad	z9.d, p0/m, z6.d, z15.d
	fmad	z9.d, p0/m, z6.d, z0.d
	mov	z0.d, z6.d
	fadd	z13.d, p0/m, z13.d, z10.d
	mov	z10.d, z6.d
	fsub	z0.d, p0/m, z0.d, z5.d
	adrp	x8, .LCPI67_79
	fmad	z9.d, p0/m, z6.d, z16.d
	fsub	z10.d, p0/m, z10.d, z0.d
	fsub	z8.d, p0/m, z8.d, z0.d
	mov	z0.d, d12
	ldr	d12, [x8, :lo12:.LCPI67_79]
	fmad	z9.d, p0/m, z6.d, z17.d
	fmad	z9.d, p0/m, z6.d, z18.d
	adrp	x8, .LCPI67_80
	fmad	z9.d, p0/m, z6.d, z1.d
	fsub	z5.d, p0/m, z5.d, z10.d
	ldr	d14, [x8, :lo12:.LCPI67_80]
	fmad	z9.d, p0/m, z6.d, z11.d
	mov	z12.d, d12
	fadd	z5.d, p0/m, z5.d, z8.d
	fadd	z13.d, p0/m, z13.d, z3.d
	fmad	z9.d, p0/m, z6.d, z0.d
	fadd	z5.d, p0/m, z5.d, z13.d
	mov	z13.d, z6.d
	fmad	z9.d, p0/m, z6.d, z12.d
	fmul	z13.d, p0/m, z13.d, z9.d
	mov	z14.d, d14
	mov	z8.d, z13.d
	mov	z1.d, z6.d
	mov	z11.d, z6.d
	fadd	z8.d, p0/m, z8.d, z14.d
	mov	z0.d, z6.d
	mov	z15.d, z5.d
	fnmsb	z1.d, p0/m, z9.d, z13.d
	fmul	z11.d, p0/m, z11.d, z8.d
	fmad	z15.d, p0/m, z9.d, z1.d
	mov	z1.d, z5.d
	fnmsb	z0.d, p0/m, z8.d, z11.d
	fmad	z1.d, p0/m, z8.d, z0.d
	mov	z0.d, z8.d
	fsub	z8.d, p0/m, z8.d, z13.d
	fsub	z0.d, p0/m, z0.d, z8.d
	fsub	z14.d, p0/m, z14.d, z8.d
	fsub	z13.d, p0/m, z13.d, z0.d
	fadd	z13.d, p0/m, z13.d, z14.d
	mov	z12.d, z6.d
	mov	z8.d, z6.d
	fadd	z13.d, p0/m, z13.d, z15.d
	fmul	z8.d, p0/m, z8.d, z8.d
	fmad	z12.d, p0/m, z13.d, z1.d
	mov	z13.d, z11.d
	mov	z0.d, z6.d
	mov	z14.d, z6.d
	mov	z9.d, z8.d
	fadd	z13.d, p0/m, z13.d, #0.5
	fadd	z0.d, p0/m, z0.d, z0.d
	fnmsb	z14.d, p0/m, z14.d, z8.d
	mov	z1.d, z8.d
	fmul	z9.d, p0/m, z9.d, z13.d
	fmad	z0.d, p0/m, z5.d, z14.d
	fnmsb	z1.d, p0/m, z13.d, z9.d
	fmad	z0.d, p0/m, z13.d, z1.d
	mov	z1.d, z13.d
	fsub	z13.d, p0/m, z13.d, z11.d
	fmov	z10.d, #0.50000000
	fsub	z1.d, p0/m, z1.d, z13.d
	fsub	z10.d, p0/m, z10.d, z13.d
	fsub	z11.d, p0/m, z11.d, z1.d
	adrp	x8, .LCPI67_81
	fadd	z11.d, p0/m, z11.d, z10.d
	ldr	d10, [x8, :lo12:.LCPI67_81]
	orr	w8, wzr, #0x3ff
	fadd	z11.d, p0/m, z11.d, z12.d
	fcvtzs	z7.s, p0/m, z7.d
	mov	z10.d, d10
	fmov	z1.d, #6.00000000
	fmad	z8.d, p0/m, z11.d, z0.d
	mov	z11.s, w8
	fcmgt	p3.d, p0/z, z10.d, z4.d
	mov	z10.d, z7.d
	fcmgt	p2.d, p0/z, z1.d, z2.d
	mov	z1.d, z11.d
	asr	z10.s, p0/m, z10.s, #1
	mov	z13.d, z31.d
	add	z1.s, p0/m, z1.s, z10.s
	sub	z7.s, p0/m, z7.s, z10.s
	mov	z10.d, z6.d
	mov	z12.d, z13.d
	fadd	z10.d, p0/m, z10.d, z9.d
	mov	z0.d, z13.d
	fadd	z12.d, p0/m, z12.d, z10.d
	fsub	z0.d, p0/m, z0.d, z12.d
	add	z11.s, p0/m, z11.s, z7.s
	mov	z7.d, z10.d
	fadd	z0.d, p0/m, z0.d, z10.d
	fsub	z10.d, p0/m, z10.d, z6.d
	fsub	z7.d, p0/m, z7.d, z10.d
	fsub	z9.d, p0/m, z9.d, z10.d
	fsub	z6.d, p0/m, z6.d, z7.d
	fadd	z6.d, p0/m, z6.d, z9.d
	fadd	z5.d, p0/m, z5.d, z8.d
	lsl	z1.d, p0/m, z1.d, #32
	fadd	z6.d, p0/m, z6.d, z5.d
	lsl	z1.s, p0/m, z1.s, #20
	lsl	z11.d, p0/m, z11.d, #32
	lsl	z11.s, p0/m, z11.s, #20
	fmul	z12.d, p0/m, z12.d, z1.d
	fadd	z0.d, p0/m, z0.d, z6.d
	mov	z10.d, #0               // =0x0
	fmul	z12.d, p0/m, z12.d, z11.d
	fmul	z0.d, p0/m, z0.d, z1.d
	mov	z1.d, z4.d
	fmul	z4.d, p0/m, z4.d, z2.d
	adrp	x8, .LCPI67_82
	mov	z12.d, p3/m, z10.d
	fnmsb	z1.d, p0/m, z2.d, z4.d
	ldr	d7, [x8, :lo12:.LCPI67_82]
	mov	z9.d, z13.d
	fmad	z3.d, p0/m, z2.d, z1.d
	fneg	z1.d, p0/m, z12.d
	mov	z8.d, z13.d
	fmul	z0.d, p0/m, z0.d, z11.d
	fadd	z9.d, p0/m, z9.d, z1.d
	adrp	x8, .LCPI67_83
	mov	z0.d, p3/m, z10.d
	fsub	z8.d, p0/m, z8.d, z9.d
	ldr	d5, [x8, :lo12:.LCPI67_83]
	fadd	z8.d, p0/m, z8.d, z1.d
	fneg	z0.d, p0/m, z0.d
	mov	z7.d, d7
	ldr	z6, [sp]                // 16-byte Folded Reload
	fadd	z8.d, p0/m, z8.d, z0.d
	fcmne	p3.d, p0/z, z2.d, z2.d
	sel	z2.d, p1, z4.d, z9.d
	sel	z0.d, p1, z3.d, z8.d
	fadd	z2.d, p0/m, z2.d, z0.d
	sel	z0.d, p2, z2.d, z13.d
	mov	z1.d, d5
	ldr	z8, [sp, #24, mul vl]
	ldr	z9, [sp, #23, mul vl]
	ldr	z10, [sp, #22, mul vl]
	ldr	z11, [sp, #21, mul vl]
	ldr	z12, [sp, #20, mul vl]
	ldr	z13, [sp, #19, mul vl]
	ldr	z14, [sp, #18, mul vl]
	ldr	z15, [sp, #17, mul vl]
	ldr	z16, [sp, #16, mul vl]
	ldr	z17, [sp, #15, mul vl]
	ldr	z18, [sp, #14, mul vl]
	ldr	z19, [sp, #13, mul vl]
	ldr	z20, [sp, #12, mul vl]
	ldr	z21, [sp, #11, mul vl]
	ldr	z22, [sp, #10, mul vl]
	ldr	z23, [sp, #9, mul vl]
	ldr	z24, [sp, #8, mul vl]
	ldr	z25, [sp, #7, mul vl]
	ldr	z26, [sp, #6, mul vl]
	ldr	z27, [sp, #5, mul vl]
	ldr	z28, [sp, #4, mul vl]
	ldr	z29, [sp, #3, mul vl]
	ldr	z30, [sp, #2, mul vl]
	ldr	z31, [sp, #1, mul vl]
	and	z6.s, p0/m, z6.s, z7.s
	eor	z0.s, p0/m, z0.s, z6.s
	mov	z0.d, p3/m, z1.d
	addvl	sp, sp, #25
	ret
.Lfunc_end67:
	.size	xerf_u1, .Lfunc_end67-xerf_u1
	.cfi_endproc
                                        // -- End function
	.section	.rodata.cst8,"aM",@progbits,8
	.p2align	3               // -- Begin function xerfc_u15
.LCPI68_0:
	.xword	4612136378390124954     // double 2.2000000000000002
.LCPI68_1:
	.xword	4616414798036126925     // double 4.2000000000000002
.LCPI68_2:
	.xword	4628377484546329805     // double 27.300000000000001
.LCPI68_3:
	.xword	4672145550755510697     // double 23342.497296387013
.LCPI68_4:
	.xword	-4590071808945685518    // double -57.578195364207104
.LCPI68_5:
	.xword	4420337315874365988     // double 3.4380103413625853E-13
.LCPI68_6:
	.xword	4305457732057471127     // double 6.8010724013953861E-21
.LCPI68_7:
	.xword	-4546685555872823013    // double -46956.610449331078
.LCPI68_8:
	.xword	4646921917421330636     // double 466.92896544981045
.LCPI68_9:
	.xword	-4779669613603495354    // double -1.2370211881605983E-11
.LCPI68_10:
	.xword	-4895440368529554446    // double -2.1617662475700557E-19
.LCPI68_11:
	.xword	4674452198000057955     // double 31734.031087486434
.LCPI68_12:
	.xword	-4567756879049267051    // double -1796.3298794613559
.LCPI68_13:
	.xword	4462253592325120512     // double 2.1179858398776279E-10
.LCPI68_14:
	.xword	4347565692378024979     // double 4.6959191733015957E-18
.LCPI68_15:
	.xword	4659349809639601308     // double 3242.9827869595738
.LCPI68_16:
	.xword	4661511368817404256     // double 4355.8921936995757
.LCPI68_17:
	.xword	-4745759370378507284    // double -2.2905609291773695E-9
.LCPI68_18:
	.xword	-4856546062657850519    // double -9.0491404198880071E-17
.LCPI68_19:
	.xword	-4552104808230376685    // double -20147.179997603478
.LCPI68_20:
	.xword	-4558451778809954973    // double -7456.258884965765
.LCPI68_21:
	.xword	4490871050346542461     // double 1.7489316216981495E-8
.LCPI68_22:
	.xword	4385784297979637412     // double 1.6340189035574107E-15
.LCPI68_23:
	.xword	4669768857999579897     // double 15540.069709671183
.LCPI68_24:
	.xword	4666477968926869995     // double 9553.9773581670215
.LCPI68_25:
	.xword	-4721256612509777572    // double -9.9566026066232492E-8
.LCPI68_26:
	.xword	-4819037581971740849    // double -2.7834857863334517E-14
.LCPI68_27:
	.xword	-4559887064460171024    // double -6150.8741905635543
.LCPI68_28:
	.xword	-4556940224025659395    // double -9470.0199054442292
.LCPI68_29:
	.xword	4511778785462848883     // double 4.3300102406403271E-7
.LCPI68_30:
	.xword	4422367955339444993     // double 4.4632212767864158E-13
.LCPI68_31:
	.xword	4653168603195604384     // double 1240.0477656348157
.LCPI68_32:
	.xword	4664844485681351789     // double 7387.3443218498551
.LCPI68_33:
	.xword	-4703988375370193372    // double -1.4350506009917633E-6
.LCPI68_34:
	.xword	-4783521734061458056    // double -6.7113666228501366E-12
.LCPI68_35:
	.xword	-4587894116987719928    // double -82.103254757526997
.LCPI68_36:
	.xword	-4561638763654560540    // double -4557.7130541663828
.LCPI68_37:
	.xword	4525280449604985718     // double 3.4601394796506957E-6
.LCPI68_38:
	.xword	4456846938535063607     // double 9.4227590502326622E-11
.LCPI68_39:
	.xword	4629760151388724535     // double 32.424438808399309
.LCPI68_40:
	.xword	4657073565880099004     // double 2207.8669673540553
.LCPI68_41:
	.xword	-4695868147780214079    // double -4.9889081806328982E-6
.LCPI68_42:
	.xword	-4749857858646930528    // double -1.2290555301002291E-9
.LCPI68_43:
	.xword	-4594450126606517599    // double -29.234188638331606
.LCPI68_44:
	.xword	-4572932213201046631    // double -821.79756586217547
.LCPI68_45:
	.xword	-4704584690425350255    // double -1.308775976326352E-6
.LCPI68_46:
	.xword	4490032028089190698     // double 1.4807192815850865E-8
.LCPI68_47:
	.xword	4599900029266526162     // double 0.34574617328143831
.LCPI68_48:
	.xword	4642186152505300383     // double 226.86594835079174
.LCPI68_49:
	.xword	4538959408879542508     // double 2.8250865408503101E-5
.LCPI68_50:
	.xword	-4718093167796951620    // double -1.6365844691233998E-7
.LCPI68_51:
	.xword	4617866905098565847     // double 5.489730155952393
.LCPI68_52:
	.xword	-4591654343281075303    // double -46.333612603185607
.LCPI68_53:
	.xword	-4679025736869540480    // double -6.3939137130699861E-5
.LCPI68_54:
	.xword	4520380840337101213     // double 1.6462114365889236E-6
.LCPI68_55:
	.xword	4564836749326312905     // double 0.0015599341322512941
.LCPI68_56:
	.xword	4621569944750244198     // double 9.557380123733946
.LCPI68_57:
	.xword	-4685176028109176313    // double -2.5664365146950789E-5
.LCPI68_58:
	.xword	-4688443862473981214    // double -1.4925650358406235E-5
.LCPI68_59:
	.xword	-4613749830936244855    // double -1.5417415668315206
.LCPI68_60:
	.xword	-4609527827436295698    // double -2.9584293319396613
.LCPI68_61:
	.xword	4558577131924847343     // double 5.8957923756594404E-4
.LCPI68_62:
	.xword	4548523690078996930     // double 1.2055332981789679E-4
.LCPI68_63:
	.xword	4523776405987421236     // double 2.8231522305583642E-6
.LCPI68_64:
	.xword	4595186016570721442     // double 0.16703295080927655
.LCPI68_65:
	.xword	-4657909106128175634    // double -0.0016957155791635886
.LCPI68_66:
	.xword	-4662348373540205693    // double -8.54832702345085E-4
.LCPI68_67:
	.xword	4603804718344678026     // double 0.62499991841953428
.LCPI68_68:
	.xword	4603666562766314201     // double 0.60966156801154192
.LCPI68_69:
	.xword	4551839503259853236     // double 2.0891164349180551E-4
.LCPI68_70:
	.xword	4572672858297640255     // double 0.0052239776254421879
.LCPI68_71:
	.xword	4475993413714712797     // double 1.7417494164087013E-9
.LCPI68_72:
	.xword	4562527578113761931     // double 0.0010592124431935436
.LCPI68_73:
	.xword	4581170653307152942     // double 0.019128559495849178
.LCPI68_74:
	.xword	-4639971168975549615    // double -0.026866170645131252
.LCPI68_75:
	.xword	-4620693217681896110    // double -0.50000000002584444
.LCPI68_76:
	.xword	-4620692751066513464    // double -0.50005180473999022
.LCPI68_77:
	.xword	-4631302067493596768    // double -0.10277263343147647
.LCPI68_78:
	.xword	4592795249457507298     // double 0.11283791670955126
.LCPI68_79:
	.xword	-4861888811672852701    // double -4.0074044712386992E-17
.LCPI68_80:
	.xword	4359032243768704779     // double 2.6362140569041996E-17
.LCPI68_81:
	.xword	-4873809968337108562    // double -6.23387140834049E-18
.LCPI68_82:
	.xword	-4876686893134147881    // double -4.0175691625932118E-18
.LCPI68_83:
	.xword	4418234178496584292     // double 2.3761973137523365E-13
.LCPI68_84:
	.xword	4520167837228732544     // double 1.6011062739249634E-6
.LCPI68_85:
	.xword	-4619462656214758046    // double -0.6366197674291636
.LCPI68_86:
	.xword	-4622924726274917913    // double -0.37612638903183754
.LCPI68_87:
	.xword	-5049214336336393802    // double -1.1670076950531027E-29
.LCPI68_88:
	.xword	4264050731252470341     // double 1.1974001857764477E-23
.LCPI68_89:
	.xword	4350927157762777355     // double 7.6321019159085725E-18
.LCPI68_90:
	.xword	4354665478636623150     // double 1.3391897206042552E-17
.LCPI68_91:
	.xword	-4620041412222148154    // double -0.57236494292470108
.LCPI68_92:
	.xword	-4620041412010238000    // double -0.57236496645145429
.LCPI68_93:
	.xword	-4615611449683970584    // double -1.1283791674717296
.LCPI68_94:
	.xword	4607760587169110893     // double 1.1283791670955126
.LCPI68_95:
	.xword	-4865111429525883754    // double -2.3984352208056898E-17
.LCPI68_96:
	.xword	4359962938272308903     // double 3.0704553245872027E-17
.LCPI68_97:
	.xword	4366047571301963085     // double 8.0896847755965377E-17
.LCPI68_98:
	.xword	4355453881213250925     // double 1.5335459613165823E-17
.LCPI68_99:
	.xword	4609176140021203710     // double 1.4426950408889634
.LCPI68_100:
	.xword	-4618953502541336576    // double -0.69314718055966296
.LCPI68_101:
	.xword	-4804251826558276378    // double -2.8235290563031577E-13
.LCPI68_102:
	.xword	4477133192604166620     // double 2.092255183563157E-9
.LCPI68_103:
	.xword	4460259295602612556     // double 1.6024722197099321E-10
.LCPI68_104:
	.xword	4493156822010575542     // double 2.5052300237826445E-8
.LCPI68_105:
	.xword	4508805044344813148     // double 2.7557248009021353E-7
.LCPI68_106:
	.xword	4523617214214796886     // double 2.7557318923860444E-6
.LCPI68_107:
	.xword	4537941361687982263     // double 2.4801587356058151E-5
.LCPI68_108:
	.xword	4551452160554094594     // double 1.9841269841480719E-4
.LCPI68_109:
	.xword	4564047942368970188     // double 0.0013888888888867633
.LCPI68_110:
	.xword	4575957461383581977     // double 0.008333333333333347
.LCPI68_111:
	.xword	4586165620538955098     // double 0.041666666666666699
.LCPI68_112:
	.xword	4595172819793696085     // double 0.16666666666666666
.LCPI68_113:
	.xword	-4571364728013586432    // double -1000
.LCPI68_114:
	.xword	-9223372036854775808    // double -0
.LCPI68_115:
	.xword	9221120237041090560     // double NaN
	.text
	.globl	xerfc_u15
	.p2align	2
	.type	xerfc_u15,@function
xerfc_u15:                              // @xerfc_u15
	.cfi_startproc
// BB#0:
	addvl	sp, sp, #-28
	str	z8, [sp, #27, mul vl]
	str	z9, [sp, #26, mul vl]
	str	z10, [sp, #25, mul vl]
	str	z11, [sp, #24, mul vl]
	str	z12, [sp, #23, mul vl]
	str	z13, [sp, #22, mul vl]
	str	z14, [sp, #21, mul vl]
	str	z15, [sp, #20, mul vl]
	str	z16, [sp, #19, mul vl]
	str	z17, [sp, #18, mul vl]
	str	z18, [sp, #17, mul vl]
	str	z19, [sp, #16, mul vl]
	str	z20, [sp, #15, mul vl]
	str	z21, [sp, #14, mul vl]
	str	z22, [sp, #13, mul vl]
	str	z23, [sp, #12, mul vl]
	str	z24, [sp, #11, mul vl]
	str	z25, [sp, #10, mul vl]
	str	z26, [sp, #9, mul vl]
	str	z27, [sp, #8, mul vl]
	str	z28, [sp, #7, mul vl]
	str	z29, [sp, #6, mul vl]
	str	z30, [sp, #5, mul vl]
	str	z31, [sp, #4, mul vl]
	addvl	sp, sp, #-1
	str	p4, [sp, #7, mul vl]
.Lcfi550:                               // cfa = SP + 0 + VG * 232
	.cfi_escape 0x0f, 0x0e, 0x11, 0xe8, 0x01, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi551:                               // cfi(Z8) = SP + 0 + VG * 224
	.cfi_escape 0x10, 0x68, 0x0e, 0x11, 0xe0, 0x01, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi552:                               // cfi(Z9) = SP + 0 + VG * 216
	.cfi_escape 0x10, 0x69, 0x0e, 0x11, 0xd8, 0x01, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi553:                               // cfi(Z10) = SP + 0 + VG * 208
	.cfi_escape 0x10, 0x6a, 0x0e, 0x11, 0xd0, 0x01, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi554:                               // cfi(Z11) = SP + 0 + VG * 200
	.cfi_escape 0x10, 0x6b, 0x0e, 0x11, 0xc8, 0x01, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi555:                               // cfi(Z12) = SP + 0 + VG * 192
	.cfi_escape 0x10, 0x6c, 0x0e, 0x11, 0xc0, 0x01, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi556:                               // cfi(Z13) = SP + 0 + VG * 184
	.cfi_escape 0x10, 0x6d, 0x0e, 0x11, 0xb8, 0x01, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi557:                               // cfi(Z14) = SP + 0 + VG * 176
	.cfi_escape 0x10, 0x6e, 0x0e, 0x11, 0xb0, 0x01, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi558:                               // cfi(Z15) = SP + 0 + VG * 168
	.cfi_escape 0x10, 0x6f, 0x0e, 0x11, 0xa8, 0x01, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi559:                               // cfi(Z16) = SP + 0 + VG * 160
	.cfi_escape 0x10, 0x70, 0x0e, 0x11, 0xa0, 0x01, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi560:                               // cfi(Z17) = SP + 0 + VG * 152
	.cfi_escape 0x10, 0x71, 0x0e, 0x11, 0x98, 0x01, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi561:                               // cfi(Z18) = SP + 0 + VG * 144
	.cfi_escape 0x10, 0x72, 0x0e, 0x11, 0x90, 0x01, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi562:                               // cfi(Z19) = SP + 0 + VG * 136
	.cfi_escape 0x10, 0x73, 0x0e, 0x11, 0x88, 0x01, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi563:                               // cfi(Z20) = SP + 0 + VG * 128
	.cfi_escape 0x10, 0x74, 0x0e, 0x11, 0x80, 0x01, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi564:                               // cfi(Z21) = SP + 0 + VG * 120
	.cfi_escape 0x10, 0x75, 0x0e, 0x11, 0xf8, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi565:                               // cfi(Z22) = SP + 0 + VG * 112
	.cfi_escape 0x10, 0x76, 0x0e, 0x11, 0xf0, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi566:                               // cfi(Z23) = SP + 0 + VG * 104
	.cfi_escape 0x10, 0x77, 0x0e, 0x11, 0xe8, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi567:                               // cfi(Z24) = SP + 0 + VG * 96
	.cfi_escape 0x10, 0x78, 0x0e, 0x11, 0xe0, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi568:                               // cfi(Z25) = SP + 0 + VG * 88
	.cfi_escape 0x10, 0x79, 0x0e, 0x11, 0xd8, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi569:                               // cfi(Z26) = SP + 0 + VG * 80
	.cfi_escape 0x10, 0x7a, 0x0e, 0x11, 0xd0, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi570:                               // cfi(Z27) = SP + 0 + VG * 72
	.cfi_escape 0x10, 0x7b, 0x0e, 0x11, 0xc8, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi571:                               // cfi(Z28) = SP + 0 + VG * 64
	.cfi_escape 0x10, 0x7c, 0x0e, 0x11, 0xc0, 0x00, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi572:                               // cfi(Z29) = SP + 0 + VG * 56
	.cfi_escape 0x10, 0x7d, 0x0d, 0x11, 0x38, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi573:                               // cfi(Z30) = SP + 0 + VG * 48
	.cfi_escape 0x10, 0x7e, 0x0d, 0x11, 0x30, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi574:                               // cfi(Z31) = SP + 0 + VG * 40
	.cfi_escape 0x10, 0x7f, 0x0d, 0x11, 0x28, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
.Lcfi575:                               // cfi(P4) = SP + 0 + VG * 7
	.cfi_escape 0x10, 0x34, 0x0d, 0x11, 0x07, 0x92, 0x2e, 0x00, 0x1e, 0x11, 0x00, 0x22, 0x92, 0x1f, 0x00, 0x22
	adrp	x8, .LCPI68_0
	mov	z2.d, z0.d
	ldr	d0, [x8, :lo12:.LCPI68_0]
	adrp	x8, .LCPI68_1
	ldr	d3, [x8, :lo12:.LCPI68_1]
	adrp	x8, .LCPI68_3
	str	z2, [sp, #1, mul vl]    // 16-byte Folded Spill
	mov	z14.d, d0
	ldr	d0, [x8, :lo12:.LCPI68_3]
	adrp	x8, .LCPI68_4
	mov	z11.d, d3
	ldr	d3, [x8, :lo12:.LCPI68_4]
	adrp	x8, .LCPI68_5
	mov	z4.d, d0
	ldr	d0, [x8, :lo12:.LCPI68_5]
	adrp	x8, .LCPI68_6
	mov	z10.d, d3
	ldr	d3, [x8, :lo12:.LCPI68_6]
	adrp	x8, .LCPI68_7
	mov	z5.d, d0
	ldr	d0, [x8, :lo12:.LCPI68_7]
	adrp	x8, .LCPI68_8
	mov	z6.d, d3
	ldr	d3, [x8, :lo12:.LCPI68_8]
	adrp	x8, .LCPI68_9
	mov	z12.d, d0
	ldr	d0, [x8, :lo12:.LCPI68_9]
	adrp	x8, .LCPI68_10
	mov	z13.d, d3
	ldr	d3, [x8, :lo12:.LCPI68_10]
	adrp	x8, .LCPI68_11
	mov	z8.d, d0
	ldr	d0, [x8, :lo12:.LCPI68_11]
	adrp	x8, .LCPI68_12
	mov	z7.d, d3
	ldr	d3, [x8, :lo12:.LCPI68_12]
	adrp	x8, .LCPI68_15
	mov	z15.d, d0
	ldr	d0, [x8, :lo12:.LCPI68_15]
	adrp	x8, .LCPI68_16
	mov	z16.d, d3
	ldr	d3, [x8, :lo12:.LCPI68_16]
	adrp	x8, .LCPI68_19
	mov	z17.d, d0
	ldr	d0, [x8, :lo12:.LCPI68_19]
	adrp	x8, .LCPI68_20
	mov	z18.d, d3
	ldr	d3, [x8, :lo12:.LCPI68_20]
	adrp	x8, .LCPI68_23
	mov	z19.d, d0
	ldr	d0, [x8, :lo12:.LCPI68_23]
	adrp	x8, .LCPI68_24
	mov	z20.d, d3
	ldr	d3, [x8, :lo12:.LCPI68_24]
	adrp	x8, .LCPI68_27
	mov	z21.d, d0
	ldr	d0, [x8, :lo12:.LCPI68_27]
	adrp	x8, .LCPI68_28
	mov	z22.d, d3
	ldr	d3, [x8, :lo12:.LCPI68_28]
	adrp	x8, .LCPI68_31
	mov	z23.d, d0
	ldr	d0, [x8, :lo12:.LCPI68_31]
	ptrue	p0.b
	mov	z27.d, #0               // =0x0
	adrp	x8, .LCPI68_32
	mov	z24.d, d3
	fabs	z3.d, p0/m, z2.d
	fmov	z1.d, #1.00000000
	ldr	d26, [x8, :lo12:.LCPI68_32]
	adrp	x8, .LCPI68_35
	mov	z29.d, z27.d
	mov	z30.d, z27.d
	mov	z2.d, z27.d
	mov	z27.d, z3.d
	mov	z25.d, d0
	ldr	d0, [x8, :lo12:.LCPI68_35]
	mov	z9.d, z1.d
	fdivr	z27.d, p0/m, z27.d, z1.d
	mov	z28.d, z3.d
	fmul	z9.d, p0/m, z9.d, z27.d
	mov	z31.d, z27.d
	adrp	x8, .LCPI68_36
	fmsb	z28.d, p0/m, z27.d, z1.d
	fnmsb	z31.d, p0/m, z1.d, z9.d
	fmsb	z29.d, p0/m, z27.d, z28.d
	fmad	z30.d, p0/m, z27.d, z31.d
	ldr	d27, [x8, :lo12:.LCPI68_36]
	adrp	x8, .LCPI68_39
	mov	z28.d, d26
	mov	z26.d, d0
	ldr	d0, [x8, :lo12:.LCPI68_39]
	adrp	x8, .LCPI68_40
	fcmgt	p1.d, p0/z, z14.d, z3.d
	sel	z14.d, p1, z3.d, z9.d
	fmad	z9.d, p0/m, z29.d, z30.d
	ldr	d30, [x8, :lo12:.LCPI68_40]
	adrp	x8, .LCPI68_43
	mov	z27.d, d27
	mov	z29.d, d0
	ldr	d0, [x8, :lo12:.LCPI68_43]
	adrp	x8, .LCPI68_44
	fcmgt	p3.d, p0/z, z11.d, z3.d
	ldr	d11, [x8, :lo12:.LCPI68_44]
	adrp	x8, .LCPI68_47
	mov	z30.d, d30
	mov	z31.d, d0
	ldr	d0, [x8, :lo12:.LCPI68_47]
	adrp	x8, .LCPI68_48
	sel	z10.d, p3, z10.d, z4.d
	mov	z4.d, d11
	sel	z11.d, p3, z13.d, z12.d
	ldr	d13, [x8, :lo12:.LCPI68_48]
	adrp	x8, .LCPI68_51
	sel	z12.d, p3, z16.d, z15.d
	ldr	d16, [x8, :lo12:.LCPI68_51]
	adrp	x8, .LCPI68_52
	mov	z0.d, d0
	mov	z15.d, d13
	sel	z13.d, p3, z18.d, z17.d
	ldr	d17, [x8, :lo12:.LCPI68_52]
	adrp	x8, .LCPI68_55
	ldr	d18, [x8, :lo12:.LCPI68_55]
	adrp	x8, .LCPI68_56
	mov	z21.d, p3/m, z22.d
	ldr	d22, [x8, :lo12:.LCPI68_56]
	adrp	x8, .LCPI68_59
	mov	z23.d, p3/m, z24.d
	ldr	d24, [x8, :lo12:.LCPI68_59]
	adrp	x8, .LCPI68_60
	mov	z16.d, d16
	mov	z19.d, p3/m, z20.d
	mov	z20.d, d17
	mov	z17.d, d18
	sel	z18.d, p3, z28.d, z25.d
	ldr	d25, [x8, :lo12:.LCPI68_60]
	adrp	x8, .LCPI68_63
	mov	z26.d, p3/m, z27.d
	ldr	d27, [x8, :lo12:.LCPI68_63]
	adrp	x8, .LCPI68_64
	sel	z28.d, p3, z30.d, z29.d
	ldr	d29, [x8, :lo12:.LCPI68_64]
	adrp	x8, .LCPI68_67
	sel	z30.d, p3, z4.d, z31.d
	ldr	d4, [x8, :lo12:.LCPI68_67]
	adrp	x8, .LCPI68_68
	mov	z0.d, p3/m, z15.d
	ldr	d15, [x8, :lo12:.LCPI68_68]
	adrp	x8, .LCPI68_71
	mov	z22.d, d22
	mov	z16.d, p3/m, z20.d
	ldr	d20, [x8, :lo12:.LCPI68_71]
	adrp	x8, .LCPI68_72
	mov	z17.d, p3/m, z22.d
	ldr	d22, [x8, :lo12:.LCPI68_72]
	mov	z24.d, d24
	mov	z25.d, d25
	mov	z27.d, d27
	mov	z29.d, d29
	mov	z4.d, d4
	mov	z15.d, d15
	adrp	x8, .LCPI68_13
	mov	z20.d, d20
	mov	z24.d, p3/m, z25.d
	ldr	d25, [x8, :lo12:.LCPI68_13]
	adrp	x8, .LCPI68_14
	mov	z22.d, d22
	sel	z15.d, p3, z15.d, z4.d
	mov	z4.d, z3.d
	mov	z27.d, p3/m, z29.d
	ldr	d29, [x8, :lo12:.LCPI68_14]
	adrp	x8, .LCPI68_17
	fcmgt	p2.d, p0/z, z1.d, z3.d
	mov	z20.d, p3/m, z22.d
	mov	z22.d, z3.d
	fmul	z4.d, p0/m, z4.d, z4.d
	fnmsb	z22.d, p0/m, z22.d, z4.d
	sel	z4.d, p2, z4.d, z14.d
	ldr	d14, [x8, :lo12:.LCPI68_17]
	adrp	x8, .LCPI68_18
	mov	z10.d, p1/m, z5.d
	ldr	d5, [x8, :lo12:.LCPI68_18]
	adrp	x8, .LCPI68_21
	sel	z8.d, p1, z8.d, z11.d
	ldr	d11, [x8, :lo12:.LCPI68_21]
	adrp	x8, .LCPI68_22
	str	z3, [sp, #2, mul vl]    // 16-byte Folded Spill
	mov	z25.d, d25
	mov	z29.d, d29
	mov	z14.d, d14
	mov	z31.d, d5
	ldr	d5, [x8, :lo12:.LCPI68_22]
	adrp	x8, .LCPI68_25
	mov	z13.d, p1/m, z14.d
	ldr	d14, [x8, :lo12:.LCPI68_25]
	adrp	x8, .LCPI68_29
	mov	z12.d, p1/m, z25.d
	mov	z11.d, d11
	mov	z25.d, d5
	ldr	d5, [x8, :lo12:.LCPI68_29]
	adrp	x8, .LCPI68_33
	sel	z11.d, p1, z11.d, z19.d
	ldr	d19, [x8, :lo12:.LCPI68_33]
	mov	z14.d, d14
	adrp	x8, .LCPI68_37
	mov	z5.d, d5
	sel	z14.d, p1, z14.d, z21.d
	sel	z21.d, p1, z5.d, z23.d
	ldr	d5, [x8, :lo12:.LCPI68_37]
	adrp	x8, .LCPI68_41
	mov	z19.d, d19
	mov	z18.d, p1/m, z19.d
	ldr	d19, [x8, :lo12:.LCPI68_41]
	adrp	x8, .LCPI68_45
	mov	z5.d, d5
	sel	z23.d, p1, z5.d, z26.d
	ldr	d5, [x8, :lo12:.LCPI68_45]
	adrp	x8, .LCPI68_49
	mov	z19.d, d19
	sel	z26.d, p1, z19.d, z28.d
	ldr	d19, [x8, :lo12:.LCPI68_49]
	adrp	x8, .LCPI68_53
	mov	z5.d, d5
	sel	z28.d, p1, z5.d, z30.d
	ldr	d5, [x8, :lo12:.LCPI68_53]
	adrp	x8, .LCPI68_57
	mov	z19.d, d19
	sel	z1.d, p1, z19.d, z0.d
	ldr	d19, [x8, :lo12:.LCPI68_57]
	adrp	x8, .LCPI68_61
	mov	z5.d, d5
	mov	z16.d, p1/m, z5.d
	ldr	d5, [x8, :lo12:.LCPI68_61]
	adrp	x8, .LCPI68_65
	mov	z19.d, d19
	mov	z17.d, p1/m, z19.d
	ldr	d19, [x8, :lo12:.LCPI68_65]
	adrp	x8, .LCPI68_69
	mov	z5.d, d5
	mov	z24.d, p1/m, z5.d
	ldr	d5, [x8, :lo12:.LCPI68_69]
	adrp	x8, .LCPI68_73
	mov	z19.d, d19
	mov	z27.d, p1/m, z19.d
	ldr	d19, [x8, :lo12:.LCPI68_73]
	adrp	x8, .LCPI68_26
	mov	z5.d, d5
	mov	z15.d, p1/m, z5.d
	ldr	d5, [x8, :lo12:.LCPI68_26]
	adrp	x8, .LCPI68_30
	mov	z19.d, d19
	mov	z20.d, p1/m, z19.d
	ldr	d19, [x8, :lo12:.LCPI68_30]
	adrp	x8, .LCPI68_34
	mov	z30.d, d5
	sel	z5.d, p1, z2.d, z9.d
	sel	z0.d, p2, z22.d, z5.d
	ldr	d9, [x8, :lo12:.LCPI68_34]
	adrp	x8, .LCPI68_38
	str	z0, [sp, #4, mul vl]    // 16-byte Folded Spill
	mov	z22.d, d19
	sel	z19.d, p2, z6.d, z10.d
	ldr	d6, [x8, :lo12:.LCPI68_38]
	adrp	x8, .LCPI68_42
	sel	z2.d, p2, z7.d, z8.d
	ldr	d7, [x8, :lo12:.LCPI68_42]
	adrp	x8, .LCPI68_46
	ldr	d8, [x8, :lo12:.LCPI68_46]
	adrp	x8, .LCPI68_50
	ldr	d10, [x8, :lo12:.LCPI68_50]
	adrp	x8, .LCPI68_54
	sel	z25.d, p2, z25.d, z11.d
	ldr	d11, [x8, :lo12:.LCPI68_54]
	adrp	x8, .LCPI68_58
	sel	z3.d, p2, z31.d, z13.d
	ldr	d13, [x8, :lo12:.LCPI68_58]
	adrp	x8, .LCPI68_62
	mov	z9.d, d9
	sel	z5.d, p2, z30.d, z14.d
	ldr	d14, [x8, :lo12:.LCPI68_62]
	adrp	x8, .LCPI68_66
	mov	z18.d, p2/m, z9.d
	ldr	d9, [x8, :lo12:.LCPI68_66]
	adrp	x8, .LCPI68_70
	mov	z6.d, d6
	mov	z7.d, d7
	mov	z21.d, p2/m, z22.d
	ldr	d22, [x8, :lo12:.LCPI68_70]
	adrp	x8, .LCPI68_74
	mov	z8.d, d8
	mov	z10.d, d10
	mov	z11.d, d11
	mov	z13.d, d13
	mov	z14.d, d14
	mov	z30.d, d9
	sel	z9.d, p2, z7.d, z26.d
	ldr	d7, [x8, :lo12:.LCPI68_74]
	adrp	x8, .LCPI68_75
	mov	z28.d, p2/m, z8.d
	ldr	d8, [x8, :lo12:.LCPI68_75]
	adrp	x8, .LCPI68_76
	mov	z12.d, p2/m, z29.d
	sel	z29.d, p2, z10.d, z1.d
	ldr	d1, [x8, :lo12:.LCPI68_76]
	adrp	x8, .LCPI68_77
	ldr	d10, [x8, :lo12:.LCPI68_77]
	adrp	x8, .LCPI68_78
	mov	z26.d, d22
	mov	z0.d, d7
	mov	z7.d, d8
	mov	z8.d, d1
	ldr	d1, [x8, :lo12:.LCPI68_78]
	adrp	x8, .LCPI68_79
	sel	z6.d, p2, z6.d, z23.d
	sel	z23.d, p2, z13.d, z17.d
	mov	z13.d, d10
	ldr	d10, [x8, :lo12:.LCPI68_79]
	adrp	x8, .LCPI68_80
	mov	z1.d, d1
	str	z1, [sp, #3, mul vl]    // 16-byte Folded Spill
	ldr	d1, [x8, :lo12:.LCPI68_80]
	adrp	x8, .LCPI68_81
	sel	z22.d, p2, z11.d, z16.d
	mov	z11.d, d10
	ldr	d10, [x8, :lo12:.LCPI68_81]
	adrp	x8, .LCPI68_82
	sel	z30.d, p2, z30.d, z27.d
	sel	z27.d, p2, z0.d, z20.d
	ldr	d0, [x8, :lo12:.LCPI68_82]
	adrp	x8, .LCPI68_83
	mov	z17.d, d1
	ldr	d1, [x8, :lo12:.LCPI68_83]
	adrp	x8, .LCPI68_84
	sel	z31.d, p2, z14.d, z24.d
	mov	z10.d, d10
	mov	z14.d, d0
	ldr	d0, [x8, :lo12:.LCPI68_84]
	adrp	x8, .LCPI68_85
	fmad	z19.d, p0/m, z4.d, z2.d
	ldr	d2, [x8, :lo12:.LCPI68_85]
	adrp	x8, .LCPI68_86
	mov	z15.d, p2/m, z26.d
	fmad	z19.d, p0/m, z4.d, z12.d
	mov	z1.d, d1
	mov	z26.d, d0
	ldr	d0, [x8, :lo12:.LCPI68_86]
	adrp	x8, .LCPI68_87
	fmad	z19.d, p0/m, z4.d, z3.d
	ldr	d3, [x8, :lo12:.LCPI68_87]
	fmad	z19.d, p0/m, z4.d, z25.d
	adrp	x8, .LCPI68_88
	mov	z12.d, d2
	fmad	z19.d, p0/m, z4.d, z5.d
	mov	z2.d, d0
	ldr	d0, [x8, :lo12:.LCPI68_88]
	adrp	x8, .LCPI68_89
	fmad	z19.d, p0/m, z4.d, z21.d
	mov	z21.d, d3
	ldr	d3, [x8, :lo12:.LCPI68_89]
	adrp	x8, .LCPI68_90
	mov	z24.d, d0
	ldr	d0, [x8, :lo12:.LCPI68_90]
	adrp	x8, .LCPI68_91
	fmad	z19.d, p0/m, z4.d, z18.d
	mov	z18.d, d3
	ldr	d3, [x8, :lo12:.LCPI68_91]
	fmad	z19.d, p0/m, z4.d, z6.d
	adrp	x8, .LCPI68_92
	fmad	z19.d, p0/m, z4.d, z9.d
	mov	z16.d, d0
	ldr	d0, [x8, :lo12:.LCPI68_92]
	adrp	x8, .LCPI68_93
	fmad	z19.d, p0/m, z4.d, z28.d
	mov	z28.d, d3
	ldr	d3, [x8, :lo12:.LCPI68_93]
	adrp	x8, .LCPI68_94
	fmad	z19.d, p0/m, z4.d, z29.d
	mov	z29.d, d0
	ldr	d0, [x8, :lo12:.LCPI68_94]
	adrp	x8, .LCPI68_95
	fmad	z19.d, p0/m, z4.d, z22.d
	mov	z22.d, d3
	ldr	d3, [x8, :lo12:.LCPI68_95]
	fmad	z19.d, p0/m, z4.d, z23.d
	fmad	z19.d, p0/m, z4.d, z31.d
	mov	z20.d, d0
	mov	z31.d, d3
	fmad	z19.d, p0/m, z4.d, z30.d
	ldr	z25, [sp, #4, mul vl]   // 16-byte Folded Reload
	adrp	x8, .LCPI68_96
	fmad	z19.d, p0/m, z4.d, z15.d
	ldr	d0, [x8, :lo12:.LCPI68_96]
	mov	z6.d, z4.d
	fmad	z19.d, p0/m, z4.d, z27.d
	mov	z3.d, z4.d
	fmul	z6.d, p0/m, z6.d, z19.d
	adrp	x8, .LCPI68_97
	mov	z23.d, z25.d
	fnmsb	z3.d, p0/m, z19.d, z6.d
	fmad	z23.d, p0/m, z19.d, z3.d
	ldr	d3, [x8, :lo12:.LCPI68_97]
	adrp	x8, .LCPI68_98
	mov	z19.d, d0
	ldr	d0, [x8, :lo12:.LCPI68_98]
	adrp	x8, .LCPI68_99
	sel	z5.d, p3, z8.d, z7.d
	ldr	d7, [x8, :lo12:.LCPI68_99]
	adrp	x8, .LCPI68_100
	ldr	d8, [x8, :lo12:.LCPI68_100]
	adrp	x8, .LCPI68_101
	sel	z9.d, p3, z17.d, z11.d
	ldr	d11, [x8, :lo12:.LCPI68_101]
	adrp	x8, .LCPI68_102
	sel	z15.d, p3, z24.d, z21.d
	ldr	d21, [x8, :lo12:.LCPI68_102]
	adrp	x8, .LCPI68_103
	mov	z1.d, p3/m, z26.d
	mov	z5.d, p1/m, z13.d
	sel	z13.d, p1, z10.d, z9.d
	ldr	d9, [x8, :lo12:.LCPI68_103]
	adrp	x8, .LCPI68_104
	mov	z1.d, p1/m, z12.d
	ldr	d12, [x8, :lo12:.LCPI68_104]
	mov	z3.d, d3
	sel	z19.d, p3, z19.d, z31.d
	mov	z0.d, d0
	mov	z7.d, d7
	mov	z8.d, d8
	mov	z11.d, d11
	mov	z10.d, d21
	mov	z9.d, d9
	sel	z3.d, p1, z3.d, z19.d
	mov	z12.d, d12
	ldr	z19, [sp, #3, mul vl]   // 16-byte Folded Reload
	sel	z17.d, p3, z29.d, z28.d
	adrp	x8, .LCPI68_105
	mov	z15.d, p1/m, z18.d
	mov	z17.d, p1/m, z22.d
	ldr	d18, [x8, :lo12:.LCPI68_105]
	mov	z5.d, p2/m, z19.d
	sel	z19.d, p2, z16.d, z15.d
	sel	z16.d, p2, z20.d, z17.d
	mov	z20.d, z6.d
	sel	z21.d, p2, z14.d, z13.d
	fadd	z20.d, p0/m, z20.d, z5.d
	sel	z15.d, p2, z0.d, z3.d
	mov	z0.d, z20.d
	fadd	z23.d, p0/m, z23.d, z21.d
	mov	z21.d, z20.d
	mov	z13.d, d18
	sel	z18.d, p2, z2.d, z1.d
	mov	z1.d, z20.d
	fsub	z0.d, p0/m, z0.d, z6.d
	fmul	z21.d, p0/m, z21.d, z4.d
	fsub	z1.d, p0/m, z1.d, z0.d
	mov	z17.d, z21.d
	adrp	x8, .LCPI68_106
	fsub	z5.d, p0/m, z5.d, z0.d
	fsub	z6.d, p0/m, z6.d, z1.d
	fadd	z17.d, p0/m, z17.d, z18.d
	ldr	d14, [x8, :lo12:.LCPI68_106]
	adrp	x8, .LCPI68_107
	fadd	z6.d, p0/m, z6.d, z5.d
	mov	z1.d, z17.d
	ldr	d22, [x8, :lo12:.LCPI68_107]
	fadd	z6.d, p0/m, z6.d, z23.d
	mov	z23.d, z17.d
	fsub	z1.d, p0/m, z1.d, z21.d
	adrp	x8, .LCPI68_113
	mov	z0.d, z20.d
	fsub	z23.d, p0/m, z23.d, z1.d
	fsub	z18.d, p0/m, z18.d, z1.d
	ldr	d1, [x8, :lo12:.LCPI68_113]
	fnmsb	z0.d, p0/m, z4.d, z21.d
	mov	z2.d, z17.d
	fmad	z6.d, p0/m, z4.d, z0.d
	mov	z24.d, z25.d
	fmul	z2.d, p0/m, z2.d, z4.d
	fmad	z20.d, p0/m, z24.d, z6.d
	fsub	z21.d, p0/m, z21.d, z23.d
	mov	z5.d, z2.d
	mov	z14.d, d14
	mov	z0.d, d22
	fadd	z21.d, p0/m, z21.d, z18.d
	mov	z3.d, z17.d
	fadd	z20.d, p0/m, z20.d, z19.d
	fadd	z5.d, p0/m, z5.d, z16.d
	mov	z1.d, d1
	ldr	z19, [sp, #2, mul vl]   // 16-byte Folded Reload
	fnmsb	z3.d, p0/m, z4.d, z2.d
	fadd	z21.d, p0/m, z21.d, z20.d
	mov	z6.d, z5.d
	fmad	z21.d, p0/m, z4.d, z3.d
	mov	z3.d, z5.d
	fsub	z6.d, p0/m, z6.d, z2.d
	fsub	z3.d, p0/m, z3.d, z6.d
	fsub	z2.d, p0/m, z2.d, z3.d
	fneg	z3.d, p0/m, z19.d
	mov	z3.d, p1/m, z5.d
	mov	z18.d, z3.d
	fmad	z17.d, p0/m, z24.d, z21.d
	fmul	z18.d, p0/m, z18.d, z19.d
	fsub	z16.d, p0/m, z16.d, z6.d
	fadd	z17.d, p0/m, z17.d, z15.d
	mov	z15.d, z18.d
	fadd	z2.d, p0/m, z2.d, z16.d
	fadd	z15.d, p0/m, z15.d, z5.d
	fadd	z2.d, p0/m, z2.d, z17.d
	sel	z17.d, p1, z18.d, z15.d
	mov	z22.d, #0               // =0x0
	fnmsb	z3.d, p0/m, z19.d, z18.d
	fcmgt	p3.d, p0/z, z1.d, z17.d
	sel	z1.d, p1, z2.d, z22.d
	fmad	z1.d, p0/m, z19.d, z3.d
	mov	z3.d, z15.d
	fsub	z15.d, p0/m, z15.d, z18.d
	fsub	z3.d, p0/m, z3.d, z15.d
	fsub	z5.d, p0/m, z5.d, z15.d
	fsub	z18.d, p0/m, z18.d, z3.d
	mov	z3.d, z1.d
	fadd	z18.d, p0/m, z18.d, z5.d
	fadd	z3.d, p0/m, z3.d, z2.d
	fadd	z18.d, p0/m, z18.d, z3.d
	mov	z2.d, z17.d
	sel	z15.d, p1, z1.d, z18.d
	fadd	z2.d, p0/m, z2.d, z15.d
	adrp	x8, .LCPI68_108
	fmul	z2.d, p0/m, z2.d, z7.d
	ldr	d6, [x8, :lo12:.LCPI68_108]
	frinta	z1.d, p0/m, z2.d
	mov	z3.d, z1.d
	mov	z16.d, z17.d
	fmul	z3.d, p0/m, z3.d, z8.d
	fmov	z23.d, #1.00000000
	fadd	z16.d, p0/m, z16.d, z3.d
	mov	z21.d, z19.d
	mov	z19.d, d6
	mov	z6.d, z23.d
	mov	z5.d, z16.d
	frinta	z2.d, p0/m, z1.d
	fmul	z1.d, p0/m, z1.d, z11.d
	mov	z11.d, z16.d
	fsub	z5.d, p0/m, z5.d, z17.d
	mov	z8.d, z16.d
	mov	z7.d, z23.d
	fsub	z6.d, p0/m, z6.d, z17.d
	adrp	x8, .LCPI68_109
	fsub	z11.d, p0/m, z11.d, z5.d
	fadd	z8.d, p0/m, z8.d, z1.d
	fsub	z7.d, p0/m, z7.d, z6.d
	ldr	d20, [x8, :lo12:.LCPI68_109]
	adrp	x8, .LCPI68_110
	fsub	z3.d, p0/m, z3.d, z5.d
	fsub	z7.d, p0/m, z7.d, z17.d
	fsub	z17.d, p0/m, z17.d, z11.d
	mov	z11.d, z8.d
	fmad	z9.d, p0/m, z8.d, z10.d
	ldr	d10, [x8, :lo12:.LCPI68_110]
	fadd	z17.d, p0/m, z17.d, z3.d
	mov	z3.d, z8.d
	fsub	z11.d, p0/m, z11.d, z16.d
	adrp	x8, .LCPI68_111
	fsub	z3.d, p0/m, z3.d, z11.d
	fsub	z1.d, p0/m, z1.d, z11.d
	ldr	d11, [x8, :lo12:.LCPI68_111]
	fmad	z9.d, p0/m, z8.d, z12.d
	fmad	z9.d, p0/m, z8.d, z13.d
	adrp	x8, .LCPI68_112
	fmad	z9.d, p0/m, z8.d, z14.d
	mov	z5.d, d20
	mov	z10.d, d10
	fsub	z16.d, p0/m, z16.d, z3.d
	mov	z3.d, d11
	ldr	d11, [x8, :lo12:.LCPI68_112]
	fmad	z9.d, p0/m, z8.d, z0.d
	fmad	z9.d, p0/m, z8.d, z19.d
	fmad	z9.d, p0/m, z8.d, z5.d
	fmad	z9.d, p0/m, z8.d, z10.d
	fadd	z16.d, p0/m, z16.d, z1.d
	mov	z1.d, d11
	fadd	z17.d, p0/m, z17.d, z15.d
	mov	z11.d, z8.d
	fmad	z9.d, p0/m, z8.d, z3.d
	fadd	z16.d, p0/m, z16.d, z17.d
	mov	z12.d, z8.d
	fmul	z11.d, p0/m, z11.d, z9.d
	mov	z3.d, z16.d
	fnmsb	z12.d, p0/m, z9.d, z11.d
	fmad	z3.d, p0/m, z9.d, z12.d
	mov	z12.d, z11.d
	mov	z5.d, z8.d
	fadd	z12.d, p0/m, z12.d, z1.d
	mov	z10.d, z8.d
	fmul	z5.d, p0/m, z5.d, z12.d
	mov	z9.d, z16.d
	fnmsb	z10.d, p0/m, z12.d, z5.d
	fmad	z9.d, p0/m, z12.d, z10.d
	mov	z10.d, z12.d
	fsub	z12.d, p0/m, z12.d, z11.d
	fsub	z10.d, p0/m, z10.d, z12.d
	fsub	z1.d, p0/m, z1.d, z12.d
	fsub	z11.d, p0/m, z11.d, z10.d
	mov	z10.d, z8.d
	fadd	z11.d, p0/m, z11.d, z1.d
	mov	z1.d, z8.d
	fadd	z11.d, p0/m, z11.d, z3.d
	mov	z3.d, z8.d
	fmul	z10.d, p0/m, z10.d, z10.d
	fadd	z1.d, p0/m, z1.d, z1.d
	fnmsb	z3.d, p0/m, z3.d, z10.d
	mov	z12.d, z8.d
	fmad	z1.d, p0/m, z16.d, z3.d
	mov	z3.d, z5.d
	fmad	z12.d, p0/m, z11.d, z9.d
	mov	z9.d, z10.d
	fadd	z3.d, p0/m, z3.d, #0.5
	mov	z11.d, z10.d
	fmul	z9.d, p0/m, z9.d, z3.d
	fnmsb	z11.d, p0/m, z3.d, z9.d
	fmad	z1.d, p0/m, z3.d, z11.d
	mov	z11.d, z3.d
	fsub	z3.d, p0/m, z3.d, z5.d
	fmov	z0.d, #0.50000000
	fsub	z11.d, p0/m, z11.d, z3.d
	fsub	z0.d, p0/m, z0.d, z3.d
	fsub	z5.d, p0/m, z5.d, z11.d
	adrp	x8, .LCPI68_2
	fadd	z5.d, p0/m, z5.d, z0.d
	ldr	d3, [x8, :lo12:.LCPI68_2]
	orr	w8, wzr, #0x3ff
	fadd	z5.d, p0/m, z5.d, z12.d
	fcvtzs	z2.s, p0/m, z2.d
	mov	z11.s, w8
	fmad	z10.d, p0/m, z5.d, z1.d
	mov	z5.d, z2.d
	mov	z1.d, z11.d
	asr	z5.s, p0/m, z5.s, #1
	mov	z13.d, z23.d
	add	z1.s, p0/m, z1.s, z5.s
	sub	z2.s, p0/m, z2.s, z5.s
	mov	z5.d, z8.d
	mov	z0.d, z13.d
	fadd	z5.d, p0/m, z5.d, z9.d
	fadd	z0.d, p0/m, z0.d, z5.d
	fsub	z13.d, p0/m, z13.d, z0.d
	add	z11.s, p0/m, z11.s, z2.s
	mov	z2.d, z5.d
	fadd	z13.d, p0/m, z13.d, z5.d
	fsub	z5.d, p0/m, z5.d, z8.d
	fsub	z2.d, p0/m, z2.d, z5.d
	fsub	z9.d, p0/m, z9.d, z5.d
	fsub	z8.d, p0/m, z8.d, z2.d
	adrp	x8, .LCPI68_114
	lsl	z1.d, p0/m, z1.d, #32
	mov	z2.d, d3
	fadd	z8.d, p0/m, z8.d, z9.d
	ldr	d3, [x8, :lo12:.LCPI68_114]
	fadd	z16.d, p0/m, z16.d, z10.d
	lsl	z1.s, p0/m, z1.s, #20
	lsl	z11.d, p0/m, z11.d, #32
	ldr	z9, [sp, #1, mul vl]    // 16-byte Folded Reload
	fadd	z8.d, p0/m, z8.d, z16.d
	lsl	z11.s, p0/m, z11.s, #20
	fmul	z0.d, p0/m, z0.d, z1.d
	fmul	z0.d, p0/m, z0.d, z11.d
	mov	z12.d, z22.d
	fadd	z13.d, p0/m, z13.d, z8.d
	mov	z0.d, p3/m, z12.d
	fmul	z13.d, p0/m, z13.d, z1.d
	mov	z3.d, d3
	fmul	z13.d, p0/m, z13.d, z11.d
	fadd	z7.d, p0/m, z7.d, z12.d
	mov	z0.d, p2/m, z6.d
	fcmne	p4.d, p0/z, z9.d, z9.d
	sel	z1.d, p3, z12.d, z13.d
	fcmgt	p3.d, p0/z, z2.d, z21.d
	and	z9.s, p0/m, z9.s, z3.s
	fsub	z7.d, p0/m, z7.d, z15.d
	mov	z2.d, z0.d
	mov	z1.d, p2/m, z7.d
	cmpeq	p2.d, p0/z, z9.d, z3.d
	mov	z3.d, z0.d
	fmul	z2.d, p0/m, z2.d, z4.d
	fnmsb	z3.d, p0/m, z4.d, z2.d
	mov	z6.d, z1.d
	fmad	z6.d, p0/m, z4.d, z3.d
	adrp	x8, .LCPI68_115
	mov	z2.d, p1/m, z0.d
	fmad	z0.d, p0/m, z24.d, z6.d
	ldr	d10, [x8, :lo12:.LCPI68_115]
	mov	z0.d, p1/m, z1.d
	fadd	z2.d, p0/m, z2.d, z0.d
	fmov	z5.d, #2.00000000
	sel	z0.d, p3, z2.d, z12.d
	fsub	z5.d, p0/m, z5.d, z0.d
	mov	z0.d, p2/m, z5.d
	mov	z1.d, d10
	mov	z0.d, p4/m, z1.d
	ldr	p4, [sp, #7, mul vl]
	ldr	z8, [sp, #28, mul vl]
	ldr	z9, [sp, #27, mul vl]
	ldr	z10, [sp, #26, mul vl]
	ldr	z11, [sp, #25, mul vl]
	ldr	z12, [sp, #24, mul vl]
	ldr	z13, [sp, #23, mul vl]
	ldr	z14, [sp, #22, mul vl]
	ldr	z15, [sp, #21, mul vl]
	ldr	z16, [sp, #20, mul vl]
	ldr	z17, [sp, #19, mul vl]
	ldr	z18, [sp, #18, mul vl]
	ldr	z19, [sp, #17, mul vl]
	ldr	z20, [sp, #16, mul vl]
	ldr	z21, [sp, #15, mul vl]
	ldr	z22, [sp, #14, mul vl]
	ldr	z23, [sp, #13, mul vl]
	ldr	z24, [sp, #12, mul vl]
	ldr	z25, [sp, #11, mul vl]
	ldr	z26, [sp, #10, mul vl]
	ldr	z27, [sp, #9, mul vl]
	ldr	z28, [sp, #8, mul vl]
	ldr	z29, [sp, #7, mul vl]
	ldr	z30, [sp, #6, mul vl]
	ldr	z31, [sp, #5, mul vl]
	addvl	sp, sp, #29
	ret
.Lfunc_end68:
	.size	xerfc_u15, .Lfunc_end68-xerfc_u15
	.cfi_endproc
                                        // -- End function
	.globl	xgetInt                 // -- Begin function xgetInt
	.p2align	2
	.type	xgetInt,@function
xgetInt:                                // @xgetInt
	.cfi_startproc
// BB#0:
	sub	w8, w0, #1              // =1
	cmp	w8, #10                 // =10
	orr	w8, wzr, #0x3
	csel	w0, w8, wzr, lo
	ret
.Lfunc_end69:
	.size	xgetInt, .Lfunc_end69-xgetInt
	.cfi_endproc
                                        // -- End function
	.globl	xgetPtr                 // -- Begin function xgetPtr
	.p2align	2
	.type	xgetPtr,@function
xgetPtr:                                // @xgetPtr
	.cfi_startproc
// BB#0:
	adrp	x8, .L.str
	add	x8, x8, :lo12:.L.str
	cmp	w0, #0                  // =0
	csel	x0, x8, xzr, eq
	ret
.Lfunc_end70:
	.size	xgetPtr, .Lfunc_end70-xgetPtr
	.cfi_endproc
                                        // -- End function
	.type	.L.str,@object          // @.str
	.section	.rodata.str1.1,"aMS",@progbits,1
.L.str:
	.asciz	"AArch64 SVE"
	.size	.L.str, 12


	.ident	"Arm C/C++/Fortran Compiler version 18.3 (build number 24) (based on LLVM 5.0.1)"
	.section	".note.GNU-stack","",@progbits
