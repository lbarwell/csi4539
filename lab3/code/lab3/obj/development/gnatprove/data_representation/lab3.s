	.file	"lab3.adb"
	.text
.Ltext0:
	.file 0 "/home/seed/lab3/obj/development/gnatprove/data_representation" "/home/seed/lab3/src/lab3.adb"
	.section	.rodata
.LC2:
	.ascii	"lab3.adb"
	.zero	1
	.section	.rodata._ada_lab3.str1.1,"aMS",@progbits,1
.LC3:
	.string	"Validation successful"
.LC4:
	.string	"Validation failed"
	.section	.rodata
	.align 8
.LC0:
	.long	1
	.long	21
	.align 8
.LC1:
	.long	1
	.long	17
	.section	.text._ada_lab3,"ax",@progbits
	.align 2
	.globl	_ada_lab3
	.type	_ada_lab3, @function
_ada_lab3:
.LFB1:
	.file 1 "/home/seed/lab3/src/lab3.adb"
	.loc 1 4 1 view -0
	.cfi_startproc
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	.loc 1 7 24 view .LVU1
	movl	$42, %edi
	call	validation__validate_input
.LVL0:
	.loc 1 7 24 is_stmt 0 discriminator 1 view .LVU2
	cmpb	$1, %al
	ja	.L6
.LVL1:
	.loc 1 8 4 is_stmt 1 view .LVU3
	testb	%al, %al
	je	.L3
.LBB2:
	.loc 1 9 18 view .LVU4
	movl	$.LC3, %edi
	movl	$.LC0, %esi
	call	ada__text_io__put_line__2
.LVL2:
.L1:
	.loc 1 9 18 is_stmt 0 view .LVU5
.LBE2:
	.loc 1 13 5 is_stmt 1 view .LVU6
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.LVL3:
.L6:
	.cfi_restore_state
	.loc 1 7 24 discriminator 1 view .LVU7
	movl	$7, %esi
	movl	$.LC2, %edi
	call	__gnat_rcheck_CE_Invalid_Data
.LVL4:
.L3:
.LBB3:
	.loc 1 11 18 view .LVU8
	movl	$.LC4, %edi
	movl	$.LC1, %esi
	call	ada__text_io__put_line__2
.LVL5:
	.loc 1 11 18 is_stmt 0 view .LVU9
.LBE3:
	.loc 1 13 5 is_stmt 1 view .LVU10
	jmp	.L1
	.cfi_endproc
.LFE1:
	.size	_ada_lab3, .-_ada_lab3
	.text
.Letext0:
	.file 2 "/home/seed/lab3/src/validation.ads"
	.file 3 "/home/seed/.local/share/alire/releases/gnatprove_14.1.1_f6ca6f8c/libexec/spark/lib/gcc/x86_64-pc-linux-gnu/14.1.0/adainclude/a-textio.ads"
	.section	.debug_info,"",@progbits
.Ldebug_info0:
	.long	0xdd
	.value	0x5
	.byte	0x1
	.byte	0x8
	.long	.Ldebug_abbrev0
	.uleb128 0x4
	.long	.LASF4
	.byte	0xd
	.long	.LASF0
	.long	.LASF1
	.long	.LLRL1
	.quad	0
	.long	.Ldebug_line0
	.uleb128 0x5
	.long	.LASF5
	.byte	0x1
	.byte	0x4
	.byte	0x1
	.long	.LASF6
	.quad	.LFB1
	.quad	.LFE1-.LFB1
	.uleb128 0x1
	.byte	0x9c
	.long	0xb7
	.uleb128 0x6
	.long	.LASF7
	.byte	0x1
	.byte	0x5
	.byte	0x4
	.long	0xb7
	.long	.LLST0
	.long	.LVUS0
	.uleb128 0x2
	.quad	.LVL0
	.long	0xbe
	.long	0x78
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x2
	.byte	0x8
	.byte	0x2a
	.byte	0
	.uleb128 0x3
	.quad	.LVL2
	.long	0xca
	.uleb128 0x2
	.quad	.LVL4
	.long	0xd7
	.long	0xa9
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x55
	.uleb128 0x9
	.byte	0x3
	.quad	.LC2
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x54
	.uleb128 0x1
	.byte	0x37
	.byte	0
	.uleb128 0x3
	.quad	.LVL5
	.long	0xca
	.byte	0
	.uleb128 0x7
	.byte	0x1
	.byte	0x2
	.long	.LASF8
	.uleb128 0x8
	.long	.LASF2
	.long	.LASF2
	.byte	0x2
	.byte	0x6
	.byte	0xe
	.uleb128 0x9
	.long	.LASF3
	.long	.LASF3
	.byte	0x3
	.value	0x235
	.byte	0xe
	.uleb128 0xa
	.long	.LASF9
	.long	.LASF9
	.byte	0
	.section	.debug_abbrev,"",@progbits
.Ldebug_abbrev0:
	.uleb128 0x1
	.uleb128 0x49
	.byte	0
	.uleb128 0x2
	.uleb128 0x18
	.uleb128 0x7e
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x2
	.uleb128 0x48
	.byte	0x1
	.uleb128 0x7d
	.uleb128 0x1
	.uleb128 0x7f
	.uleb128 0x13
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x3
	.uleb128 0x48
	.byte	0
	.uleb128 0x7d
	.uleb128 0x1
	.uleb128 0x7f
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x4
	.uleb128 0x11
	.byte	0x1
	.uleb128 0x25
	.uleb128 0xe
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
	.uleb128 0x5
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x6e
	.uleb128 0xe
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
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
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
	.uleb128 0x7
	.uleb128 0x24
	.byte	0
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x3e
	.uleb128 0xb
	.uleb128 0x3
	.uleb128 0xe
	.byte	0
	.byte	0
	.uleb128 0x8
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
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x9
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
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x39
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0xa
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
	.section	.debug_loclists,"",@progbits
	.long	.Ldebug_loc3-.Ldebug_loc2
.Ldebug_loc2:
	.value	0x5
	.byte	0x8
	.byte	0
	.long	0
.Ldebug_loc0:
.LVUS0:
	.uleb128 .LVU3
	.uleb128 .LVU5
	.uleb128 .LVU8
	.uleb128 .LVU9
.LLST0:
	.byte	0x6
	.quad	.LVL1
	.byte	0x4
	.uleb128 .LVL1-.LVL1
	.uleb128 .LVL2-1-.LVL1
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL4-.LVL1
	.uleb128 .LVL5-1-.LVL1
	.uleb128 0x1
	.byte	0x50
	.byte	0
.Ldebug_loc3:
	.section	.debug_aranges,"",@progbits
	.long	0x2c
	.value	0x2
	.long	.Ldebug_info0
	.byte	0x8
	.byte	0
	.value	0
	.value	0
	.quad	.LFB1
	.quad	.LFE1-.LFB1
	.quad	0
	.quad	0
	.section	.debug_rnglists,"",@progbits
.Ldebug_ranges0:
	.long	.Ldebug_ranges3-.Ldebug_ranges2
.Ldebug_ranges2:
	.value	0x5
	.byte	0x8
	.byte	0
	.long	0
.LLRL1:
	.byte	0x7
	.quad	.LFB1
	.uleb128 .LFE1-.LFB1
	.byte	0
.Ldebug_ranges3:
	.section	.debug_line,"",@progbits
.Ldebug_line0:
	.section	.debug_str,"MS",@progbits,1
.LASF6:
	.string	"_ada_lab3"
.LASF2:
	.string	"validation__validate_input"
.LASF7:
	.string	"result"
.LASF9:
	.string	"__gnat_rcheck_CE_Invalid_Data"
.LASF5:
	.string	"lab3"
.LASF3:
	.string	"ada__text_io__put_line__2"
.LASF8:
	.string	"boolean"
.LASF4:
	.ascii	"GNU Ada 14.1.0 -Og -gnatA -ffunction-sections -fdata-section"
	.ascii	"s -g -gnatwa -gnatw.X -gnatVa -gnaty3 -gnatya -gnatyA -gnaty"
	.ascii	"B -gnatyb -gnatyc -gnaty-d -gnatye -gna"
	.string	"tyf -gnatyh -gnatyi -gnatyI -gnatyk -gnatyl -gnatym -gnatyn -gnatyO -gnatyp -gnatyr -gnatyS -gnatyt -gnatyu -gnatyx -gnatW8 -gnatR2js -gnatws -gnatec=/tmp/GPR.4924/GNAT-TEMP-000003.TMP -gnatem=/tmp/GPR.4924/GNAT-TEMP-000004.TMP -mtune=generic -march=x86-64"
	.section	.debug_line_str,"MS",@progbits,1
.LASF1:
	.string	"/home/seed/lab3/obj/development/gnatprove/data_representation"
.LASF0:
	.string	"/home/seed/lab3/src/lab3.adb"
	.ident	"GCC: (GNU) 14.1.0"
	.section	.note.GNU-stack,"",@progbits
