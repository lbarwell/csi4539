	.file	"validation.adb"
	.text
.Ltext0:
	.cfi_sections	.debug_frame
	.file 0 "C:/Users/18199/Documents/School/CEG4799/Projet/files/lab3/lab3/obj/development/gnatprove/data_representation" "C:/Users/18199/Documents/School/CEG4799/Projet/files/lab3/lab3/src/validation.adb"
	.section	.text$validation__validate_input,"x"
	.align 2
	.globl	validation__validate_input
	.def	validation__validate_input;	.scl	2;	.type	32;	.endef
	.seh_proc	validation__validate_input
validation__validate_input:
.LVL0:
.LFB2:
	.file 1 "C:/Users/18199/Documents/School/CEG4799/Projet/files/lab3/lab3/src/validation.adb"
	.loc 1 4 4 view -0
	.cfi_startproc
	.loc 1 4 4 is_stmt 0 view .LVU1
	subq	$40, %rsp
	.seh_stackalloc	40
	.cfi_def_cfa_offset 48
	.seh_endprologue
	.loc 1 6 24 is_stmt 1 view .LVU2
	testl	%ecx, %ecx
	jg	.L5
	.loc 1 6 24 is_stmt 0 discriminator 4 view .LVU3
	movl	$0, %eax
.LVL1:
.L1:
	.loc 1 7 8 is_stmt 1 view .LVU4
	nop
	addq	$40, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.LVL2:
.L5:
	.cfi_restore_state
	.loc 1 6 33 discriminator 1 view .LVU5
	call	raw_hardware_check
.LVL3:
	.loc 1 6 24 discriminator 1 view .LVU6
	testl	%eax, %eax
	je	.L4
	.loc 1 6 24 is_stmt 0 discriminator 3 view .LVU7
	movl	$1, %eax
	jmp	.L1
.L4:
	.loc 1 6 24 discriminator 4 view .LVU8
	movl	$0, %eax
	.loc 1 6 7 is_stmt 1 view .LVU9
	jmp	.L1
	.cfi_endproc
.LFE2:
	.seh_endproc
	.section .rdata,"dr"
.LC0:
	.ascii "validation.adb"
	.space 1
	.section	.text$validation__validate_buffer,"x"
	.align 2
	.globl	validation__validate_buffer
	.def	validation__validate_buffer;	.scl	2;	.type	32;	.endef
	.seh_proc	validation__validate_buffer
validation__validate_buffer:
.LVL4:
.LFB3:
	.loc 1 9 4 view -0
	.cfi_startproc
	.loc 1 9 4 is_stmt 0 view .LVU11
	subq	$40, %rsp
	.seh_stackalloc	40
	.cfi_def_cfa_offset 48
	.seh_endprologue
	movq	(%rcx), %r9
.LVL5:
	.loc 1 9 4 view .LVU12
	movq	8(%rcx), %rax
.LVL6:
	.loc 1 9 4 is_stmt 1 view .LVU13
	movl	(%rax), %r10d
	movslq	%r10d, %r8
	movl	4(%rax), %ecx
	.loc 1 11 7 view .LVU14
	cmpl	%ecx, %r10d
	jg	.L10
	.loc 1 11 50 discriminator 1 view .LVU15
	movq	%r8, %rax
.LVL7:
	.loc 1 11 50 is_stmt 0 discriminator 1 view .LVU16
	addq	$255, %rax
	movslq	%ecx, %rdx
	.loc 1 11 28 is_stmt 1 discriminator 1 view .LVU17
	cmpq	%rdx, %rax
	jl	.L11
.LBB2:
	.loc 1 15 11 view .LVU18
	leal	-1(%r10), %eax
.L9:
	.loc 1 15 11 is_stmt 0 discriminator 1 view .LVU19
	cmpl	%eax, %ecx
	jle	.L8
	.loc 1 15 11 discriminator 2 view .LVU20
	addl	$1, %eax
.LBB3:
	movslq	%eax, %rdx
.LVL8:
	.loc 1 17 31 is_stmt 1 view .LVU21
	subq	%r8, %rdx
.LVL9:
	.loc 1 17 31 is_stmt 0 view .LVU22
	movzbl	(%r9,%rdx), %edx
	subl	$32, %edx
	.loc 1 17 10 is_stmt 1 view .LVU23
	cmpb	$94, %dl
	jbe	.L9
	.loc 1 18 13 view .LVU24
	movl	$0, %eax
.LVL10:
	.loc 1 18 13 is_stmt 0 view .LVU25
	jmp	.L6
.LVL11:
.L8:
	.loc 1 18 13 view .LVU26
.LBE3:
.LBE2:
	.loc 1 22 36 is_stmt 1 discriminator 1 view .LVU27
	subl	%r10d, %ecx
	addl	$1, %ecx
	.loc 1 22 14 discriminator 4 view .LVU28
	call	validation__validate_input
.LVL12:
	.loc 1 22 14 is_stmt 0 discriminator 1 view .LVU29
	cmpb	$1, %al
	jbe	.L6
	.loc 1 22 14 discriminator 5 view .LVU30
	movl	$22, %edx
	leaq	.LC0(%rip), %rcx
	call	__gnat_rcheck_CE_Invalid_Data
.LVL13:
.L10:
	.loc 1 12 10 is_stmt 1 view .LVU31
	movl	$0, %eax
.LVL14:
.L6:
	.loc 1 23 8 view .LVU32
	nop
	addq	$40, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L11:
	.cfi_restore_state
	.loc 1 12 10 view .LVU33
	movl	$0, %eax
	jmp	.L6
	.cfi_endproc
.LFE3:
	.seh_endproc
	.globl	validation_E
	.section	.data$validation_E,"w"
	.align 2
validation_E:
	.space 2
	.text
.Letext0:
	.file 2 "<built-in>"
	.file 3 "C:/Users/18199/Documents/School/CEG4799/Projet/files/lab3/lab3/src/validation.ads"
	.section	.debug_info,"dr"
.Ldebug_info0:
	.long	0x462
	.word	0x5
	.byte	0x1
	.byte	0x8
	.secrel32	.Ldebug_abbrev0
	.uleb128 0xb
	.ascii "GNU Ada 14.1.0 -Og -gnatA -ffunction-sections -fdata-sections -g -gnatwa -gnatw.X -gnatVa -gnaty3 -gnatya -gnatyA -gnatyB -gnatyb -gnatyc -gnaty-d -gnatye -gnatyf -gnatyh -gnatyi -gnatyI -gnatyk -gnatyl -gnatym -gnatyn -gnatyO -gnatyp -gnatyr -gnatyS -gnatyt -gnatyu -gnatyx -gnatW8 -gnatR2js -gnatws -gnatec=C:\\Users\\18199\\AppData\\Local\\Temp\\GPR.17468\\GNAT-TEMP-000003.TMP -gnatem=C:\\Users\\18199\\AppData\\Local\\Temp\\GPR.17468\\GNAT-TEMP-000004.TMP -mtune=generic -march=x86-64\0"
	.byte	0xd
	.secrel32	.LASF0
	.secrel32	.LASF1
	.secrel32	.LLRL3
	.quad	0
	.secrel32	.Ldebug_line0
	.uleb128 0xc
	.ascii "validation__max_buffer_size\0"
	.byte	0x3
	.byte	0x6
	.byte	0x4
	.long	0x23c
	.word	0x100
	.uleb128 0x4
	.byte	0x10
	.ascii "universal_integer\0"
	.uleb128 0x2
	.long	0x228
	.uleb128 0xd
	.ascii "validation__raw_hardware_check\0"
	.byte	0x3
	.byte	0x12
	.byte	0xd
	.ascii "raw_hardware_check\0"
	.long	0x285
	.long	0x285
	.uleb128 0xe
	.long	0x285
	.byte	0
	.uleb128 0x4
	.byte	0x4
	.ascii "integer\0"
	.uleb128 0x2
	.long	0x285
	.uleb128 0x5
	.ascii "validation__validate_buffer\0"
	.byte	0x9
	.long	0x338
	.quad	.LFB3
	.quad	.LFE3-.LFB3
	.uleb128 0x1
	.byte	0x9c
	.long	0x338
	.uleb128 0x6
	.ascii "buffer\0"
	.byte	0xd
	.byte	0x1e
	.long	0x373
	.secrel32	.LLST1
	.secrel32	.LVUS1
	.uleb128 0xf
	.quad	.LBB3
	.quad	.LBE3-.LBB3
	.long	0x30a
	.uleb128 0x10
	.ascii "c\0"
	.byte	0x1
	.byte	0xf
	.byte	0xb
	.long	0x3fc
	.secrel32	.LLST2
	.secrel32	.LVUS2
	.byte	0
	.uleb128 0x7
	.quad	.LVL12
	.long	0x402
	.uleb128 0x11
	.quad	.LVL13
	.long	0x45c
	.uleb128 0x8
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x9
	.byte	0x3
	.quad	.LC0
	.uleb128 0x8
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x1
	.byte	0x46
	.byte	0
	.byte	0
	.uleb128 0x3
	.byte	0x1
	.byte	0x2
	.ascii "boolean\0"
	.uleb128 0x9
	.ascii "string\0"
	.byte	0x10
	.long	0x373
	.uleb128 0x1
	.ascii "P_ARRAY\0"
	.long	0x35e
	.byte	0
	.uleb128 0xa
	.long	0x378
	.uleb128 0x1
	.ascii "P_BOUNDS\0"
	.long	0x3f7
	.byte	0x8
	.byte	0
	.uleb128 0x2
	.long	0x343
	.uleb128 0x12
	.ascii "string___XUA\0"
	.long	0x3af
	.long	0x3a4
	.uleb128 0x13
	.long	0x3a4
	.uleb128 0x6
	.byte	0x97
	.byte	0x23
	.uleb128 0x8
	.byte	0x6
	.byte	0x94
	.byte	0x4
	.uleb128 0x8
	.byte	0x97
	.byte	0x23
	.uleb128 0x8
	.byte	0x6
	.byte	0x23
	.uleb128 0x4
	.byte	0x94
	.byte	0x4
	.byte	0
	.uleb128 0x3
	.byte	0x4
	.byte	0x5
	.ascii "integer\0"
	.uleb128 0x3
	.byte	0x1
	.byte	0x8
	.ascii "character\0"
	.uleb128 0x9
	.ascii "string___XUB\0"
	.byte	0x8
	.long	0x3f7
	.uleb128 0x1
	.ascii "LB0\0"
	.long	0x3d9
	.byte	0
	.uleb128 0x14
	.sleb128 2147483647
	.ascii "positive\0"
	.long	0x3a4
	.uleb128 0x1
	.ascii "UB0\0"
	.long	0x3d9
	.byte	0x4
	.byte	0
	.uleb128 0xa
	.long	0x3bc
	.uleb128 0x15
	.byte	0x8
	.long	0x3af
	.uleb128 0x5
	.ascii "validation__validate_input\0"
	.byte	0x4
	.long	0x338
	.quad	.LFB2
	.quad	.LFE2-.LFB2
	.uleb128 0x1
	.byte	0x9c
	.long	0x45c
	.uleb128 0x6
	.ascii "value\0"
	.byte	0x8
	.byte	0x1d
	.long	0x28f
	.secrel32	.LLST0
	.secrel32	.LVUS0
	.uleb128 0x7
	.quad	.LVL3
	.long	0x241
	.byte	0
	.uleb128 0x16
	.secrel32	.LASF2
	.secrel32	.LASF2
	.byte	0
	.section	.debug_abbrev,"dr"
.Ldebug_abbrev0:
	.uleb128 0x1
	.uleb128 0xd
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 2
	.uleb128 0x3b
	.uleb128 0x21
	.sleb128 0
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x38
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x2
	.uleb128 0x26
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x34
	.uleb128 0x19
	.byte	0
	.byte	0
	.uleb128 0x3
	.uleb128 0x24
	.byte	0
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x3e
	.uleb128 0xb
	.uleb128 0x3
	.uleb128 0x8
	.byte	0
	.byte	0
	.uleb128 0x4
	.uleb128 0x24
	.byte	0
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x3e
	.uleb128 0x21
	.sleb128 5
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x34
	.uleb128 0x19
	.byte	0
	.byte	0
	.uleb128 0x5
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0x21
	.sleb128 4
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x7
	.uleb128 0x40
	.uleb128 0x18
	.uleb128 0x7a
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x6
	.uleb128 0x5
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 3
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x17
	.uleb128 0x2137
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0x7
	.uleb128 0x48
	.byte	0
	.uleb128 0x7d
	.uleb128 0x1
	.uleb128 0x7f
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x8
	.uleb128 0x49
	.byte	0
	.uleb128 0x2
	.uleb128 0x18
	.uleb128 0x7e
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x9
	.uleb128 0x13
	.byte	0x1
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 2
	.uleb128 0x3b
	.uleb128 0x21
	.sleb128 0
	.uleb128 0x34
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xa
	.uleb128 0xf
	.byte	0
	.uleb128 0xb
	.uleb128 0x21
	.sleb128 8
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xb
	.uleb128 0x11
	.byte	0x1
	.uleb128 0x25
	.uleb128 0x8
	.uleb128 0x13
	.uleb128 0xb
	.uleb128 0x3
	.uleb128 0x1f
	.uleb128 0x1b
	.uleb128 0x1f
	.uleb128 0x55
	.uleb128 0x17
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x10
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0xc
	.uleb128 0x27
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x1c
	.uleb128 0x5
	.byte	0
	.byte	0
	.uleb128 0xd
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x6e
	.uleb128 0x8
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x3c
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xe
	.uleb128 0x5
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xf
	.uleb128 0xb
	.byte	0x1
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x7
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x10
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x17
	.uleb128 0x2137
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0x11
	.uleb128 0x48
	.byte	0x1
	.uleb128 0x7d
	.uleb128 0x1
	.uleb128 0x7f
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x12
	.uleb128 0x1
	.byte	0x1
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x13
	.uleb128 0x21
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x22
	.uleb128 0x18
	.uleb128 0x2f
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x14
	.uleb128 0x21
	.byte	0
	.uleb128 0x2f
	.uleb128 0xd
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x34
	.uleb128 0x19
	.byte	0
	.byte	0
	.uleb128 0x15
	.uleb128 0x10
	.byte	0
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x16
	.uleb128 0x2e
	.byte	0
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3c
	.uleb128 0x19
	.uleb128 0x6e
	.uleb128 0xe
	.uleb128 0x3
	.uleb128 0xe
	.byte	0
	.byte	0
	.byte	0
	.section	.debug_loclists,"dr"
	.long	.Ldebug_loc3-.Ldebug_loc2
.Ldebug_loc2:
	.word	0x5
	.byte	0x8
	.byte	0
	.long	0
.Ldebug_loc0:
.LVUS1:
	.uleb128 0
	.uleb128 .LVU12
	.uleb128 .LVU12
	.uleb128 .LVU13
	.uleb128 .LVU13
	.uleb128 .LVU16
	.uleb128 .LVU31
	.uleb128 .LVU32
.LLST1:
	.byte	0x6
	.quad	.LVL4
	.byte	0x4
	.uleb128 .LVL4-.LVL4
	.uleb128 .LVL5-.LVL4
	.uleb128 0x2
	.byte	0x72
	.sleb128 0
	.byte	0x4
	.uleb128 .LVL5-.LVL4
	.uleb128 .LVL6-.LVL4
	.uleb128 0x9
	.byte	0x59
	.byte	0xf0
	.byte	0x93
	.uleb128 0x8
	.byte	0x72
	.sleb128 8
	.byte	0xf0
	.byte	0x93
	.uleb128 0x8
	.byte	0x4
	.uleb128 .LVL6-.LVL4
	.uleb128 .LVL7-.LVL4
	.uleb128 0x6
	.byte	0x59
	.byte	0x93
	.uleb128 0x8
	.byte	0x50
	.byte	0x93
	.uleb128 0x8
	.byte	0x4
	.uleb128 .LVL13-.LVL4
	.uleb128 .LVL14-.LVL4
	.uleb128 0x6
	.byte	0x59
	.byte	0x93
	.uleb128 0x8
	.byte	0x50
	.byte	0x93
	.uleb128 0x8
	.byte	0
.LVUS2:
	.uleb128 .LVU21
	.uleb128 .LVU22
	.uleb128 .LVU22
	.uleb128 .LVU25
.LLST2:
	.byte	0x6
	.quad	.LVL8
	.byte	0x4
	.uleb128 .LVL8-.LVL8
	.uleb128 .LVL9-.LVL8
	.uleb128 0x9
	.byte	0x79
	.sleb128 0
	.byte	0x78
	.sleb128 0
	.byte	0x1c
	.byte	0x71
	.sleb128 0
	.byte	0x22
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL9-.LVL8
	.uleb128 .LVL10-.LVL8
	.uleb128 0xf
	.byte	0x70
	.sleb128 0
	.byte	0x8
	.byte	0x20
	.byte	0x24
	.byte	0x8
	.byte	0x20
	.byte	0x26
	.byte	0x78
	.sleb128 0
	.byte	0x1c
	.byte	0x79
	.sleb128 0
	.byte	0x22
	.byte	0x9f
	.byte	0
.LVUS0:
	.uleb128 0
	.uleb128 .LVU4
	.uleb128 .LVU4
	.uleb128 .LVU5
	.uleb128 .LVU5
	.uleb128 .LVU6
	.uleb128 .LVU6
	.uleb128 0
.LLST0:
	.byte	0x6
	.quad	.LVL0
	.byte	0x4
	.uleb128 .LVL0-.LVL0
	.uleb128 .LVL1-.LVL0
	.uleb128 0x1
	.byte	0x52
	.byte	0x4
	.uleb128 .LVL1-.LVL0
	.uleb128 .LVL2-.LVL0
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x52
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL2-.LVL0
	.uleb128 .LVL3-1-.LVL0
	.uleb128 0x1
	.byte	0x52
	.byte	0x4
	.uleb128 .LVL3-1-.LVL0
	.uleb128 .LFE2-.LVL0
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x52
	.byte	0x9f
	.byte	0
.Ldebug_loc3:
	.section	.debug_aranges,"dr"
	.long	0x3c
	.word	0x2
	.secrel32	.Ldebug_info0
	.byte	0x8
	.byte	0
	.word	0
	.word	0
	.quad	.LFB2
	.quad	.LFE2-.LFB2
	.quad	.LFB3
	.quad	.LFE3-.LFB3
	.quad	0
	.quad	0
	.section	.debug_rnglists,"dr"
.Ldebug_ranges0:
	.long	.Ldebug_ranges3-.Ldebug_ranges2
.Ldebug_ranges2:
	.word	0x5
	.byte	0x8
	.byte	0
	.long	0
.LLRL3:
	.byte	0x7
	.quad	.LFB2
	.uleb128 .LFE2-.LFB2
	.byte	0x7
	.quad	.LFB3
	.uleb128 .LFE3-.LFB3
	.byte	0
.Ldebug_ranges3:
	.section	.debug_line,"dr"
.Ldebug_line0:
	.section	.debug_str,"dr"
.LASF2:
	.ascii "__gnat_rcheck_CE_Invalid_Data\0"
	.section	.debug_line_str,"dr"
.LASF1:
	.ascii "C:\\Users\\18199\\Documents\\School\\CEG4799\\Projet\\files\\lab3\\lab3\\obj\\development\\gnatprove\\data_representation\0"
.LASF0:
	.ascii "C:\\Users\\18199\\Documents\\School\\CEG4799\\Projet\\files\\lab3\\lab3\\src\\validation.adb\0"
	.ident	"GCC: (GNU) 14.1.0"
	.def	raw_hardware_check;	.scl	2;	.type	32;	.endef
	.def	__gnat_rcheck_CE_Invalid_Data;	.scl	2;	.type	32;	.endef
