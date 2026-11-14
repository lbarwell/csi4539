	.file	"validation.adb"
	.text
.Ltext0:
	.file 0 "/home/seed/lab3/obj/development/gnatprove/data_representation" "/home/seed/lab3/src/validation.adb"
	.section	.text.validation__validate_input,"ax",@progbits
	.align 2
	.globl	validation__validate_input
	.type	validation__validate_input, @function
validation__validate_input:
.LVL0:
.LFB2:
	.file 1 "/home/seed/lab3/src/validation.adb"
	.loc 1 4 4 view -0
	.cfi_startproc
	.loc 1 6 24 view .LVU1
	testl	%edi, %edi
	jg	.L9
	.loc 1 6 24 is_stmt 0 discriminator 4 view .LVU2
	movl	$0, %eax
	.loc 1 7 8 is_stmt 1 view .LVU3
	ret
.L9:
	.loc 1 4 4 view .LVU4
	subq	$8, %rsp
	.cfi_def_cfa_offset 16
	.loc 1 6 33 discriminator 1 view .LVU5
	call	raw_hardware_check
.LVL1:
	.loc 1 6 24 discriminator 1 view .LVU6
	testl	%eax, %eax
	je	.L4
	.loc 1 6 24 is_stmt 0 discriminator 3 view .LVU7
	movl	$1, %eax
.L1:
	.loc 1 7 8 is_stmt 1 view .LVU8
	addq	$8, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L4:
	.cfi_restore_state
	.loc 1 6 24 discriminator 4 view .LVU9
	movl	$0, %eax
	.loc 1 6 7 view .LVU10
	jmp	.L1
	.cfi_endproc
.LFE2:
	.size	validation__validate_input, .-validation__validate_input
	.globl	validation_E
	.section	.data.validation_E,"aw"
	.align 2
	.type	validation_E, @object
	.size	validation_E, 2
validation_E:
	.zero	2
	.text
.Letext0:
	.file 2 "/home/seed/lab3/src/validation.ads"
	.section	.debug_info,"",@progbits
.Ldebug_info0:
	.long	0x98
	.value	0x5
	.byte	0x1
	.byte	0x8
	.long	.Ldebug_abbrev0
	.uleb128 0x1
	.long	.LASF2
	.byte	0xd
	.long	.LASF0
	.long	.LASF1
	.long	.LLRL1
	.quad	0
	.long	.Ldebug_line0
	.uleb128 0x2
	.long	.LASF3
	.byte	0x2
	.byte	0xb
	.byte	0xd
	.long	.LASF4
	.long	0x44
	.long	0x44
	.uleb128 0x3
	.long	0x44
	.byte	0
	.uleb128 0x4
	.byte	0x4
	.byte	0x5
	.long	.LASF5
	.uleb128 0x5
	.long	0x44
	.uleb128 0x6
	.long	.LASF6
	.byte	0x1
	.byte	0x4
	.byte	0x4
	.long	0x94
	.quad	.LFB2
	.quad	.LFE2-.LFB2
	.uleb128 0x1
	.byte	0x9c
	.long	0x94
	.uleb128 0x7
	.long	.LASF7
	.byte	0x2
	.byte	0x6
	.byte	0x1e
	.long	0x4b
	.long	.LLST0
	.long	.LVUS0
	.uleb128 0x8
	.quad	.LVL1
	.long	0x2a
	.byte	0
	.uleb128 0x9
	.byte	0x1
	.byte	0x2
	.long	.LASF8
	.byte	0
	.section	.debug_abbrev,"",@progbits
.Ldebug_abbrev0:
	.uleb128 0x1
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
	.uleb128 0x2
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
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x3c
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x3
	.uleb128 0x5
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x4
	.uleb128 0x24
	.byte	0
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x3e
	.uleb128 0xb
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x34
	.uleb128 0x19
	.byte	0
	.byte	0
	.uleb128 0x5
	.uleb128 0x26
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x34
	.uleb128 0x19
	.byte	0
	.byte	0
	.uleb128 0x6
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
	.uleb128 0x7
	.uleb128 0x5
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
	.uleb128 0x8
	.uleb128 0x48
	.byte	0
	.uleb128 0x7d
	.uleb128 0x1
	.uleb128 0x7f
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x9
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
	.uleb128 0
	.uleb128 .LVU6
	.uleb128 .LVU6
	.uleb128 0
.LLST0:
	.byte	0x6
	.quad	.LVL0
	.byte	0x4
	.uleb128 .LVL0-.LVL0
	.uleb128 .LVL1-1-.LVL0
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL1-1-.LVL0
	.uleb128 .LFE2-.LVL0
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x55
	.byte	0x9f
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
	.quad	.LFB2
	.quad	.LFE2-.LFB2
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
	.quad	.LFB2
	.uleb128 .LFE2-.LFB2
	.byte	0
.Ldebug_ranges3:
	.section	.debug_line,"",@progbits
.Ldebug_line0:
	.section	.debug_str,"MS",@progbits,1
.LASF4:
	.string	"raw_hardware_check"
.LASF5:
	.string	"integer"
.LASF7:
	.string	"value"
.LASF6:
	.string	"validation__validate_input"
.LASF3:
	.string	"validation__raw_hardware_check"
.LASF8:
	.string	"boolean"
.LASF2:
	.ascii	"GNU Ada 14.1.0 -Og -gnatA -ffunction-sections -fdata-section"
	.ascii	"s -g -gnatwa -gnatw.X -gnatVa -gnaty3 -gnatya -gnatyA -gnaty"
	.ascii	"B -gnatyb -gnatyc -gnaty-d -gnatye -gna"
	.string	"tyf -gnatyh -gnatyi -gnatyI -gnatyk -gnatyl -gnatym -gnatyn -gnatyO -gnatyp -gnatyr -gnatyS -gnatyt -gnatyu -gnatyx -gnatW8 -gnatR2js -gnatws -gnatec=/tmp/GPR.4924/GNAT-TEMP-000003.TMP -gnatem=/tmp/GPR.4924/GNAT-TEMP-000004.TMP -mtune=generic -march=x86-64"
	.section	.debug_line_str,"MS",@progbits,1
.LASF1:
	.string	"/home/seed/lab3/obj/development/gnatprove/data_representation"
.LASF0:
	.string	"/home/seed/lab3/src/validation.adb"
	.ident	"GCC: (GNU) 14.1.0"
	.section	.note.GNU-stack,"",@progbits
