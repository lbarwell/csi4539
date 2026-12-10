	.file	"limite_debit.adb"
	.text
.Ltext0:
	.cfi_sections	.debug_frame
	.file 0 "C:/Users/18199/Documents/School/CEG4799/Projet/files/lab3/lab3/obj/development/gnatprove/data_representation" "C:/Users/18199/Documents/School/CEG4799/Projet/files/lab3/lab3/src/limite_debit.adb"
	.section	.text$limite_debit__etat_clientIP,"x"
	.align 2
	.globl	limite_debit__etat_clientIP
	.def	limite_debit__etat_clientIP;	.scl	2;	.type	32;	.endef
	.seh_proc	limite_debit__etat_clientIP
limite_debit__etat_clientIP:
.LFB2:
	.cfi_startproc
	.seh_endprologue
	nop
	ret
	.cfi_endproc
.LFE2:
	.seh_endproc
	.section	.text$limite_debit__Ttable_clientsBIP,"x"
	.align 2
	.globl	limite_debit__Ttable_clientsBIP
	.def	limite_debit__Ttable_clientsBIP;	.scl	2;	.type	32;	.endef
	.seh_proc	limite_debit__Ttable_clientsBIP
limite_debit__Ttable_clientsBIP:
.LFB3:
	.cfi_startproc
	.seh_endprologue
	nop
	ret
	.cfi_endproc
.LFE3:
	.seh_endproc
	.section	.text$limite_debit__initialiser,"x"
	.align 2
	.globl	limite_debit__initialiser
	.def	limite_debit__initialiser;	.scl	2;	.type	32;	.endef
	.seh_proc	limite_debit__initialiser
limite_debit__initialiser:
.LVL0:
.LFB4:
	.file 1 "C:/Users/18199/Documents/School/CEG4799/Projet/files/lab3/lab3/src/limite_debit.adb"
	.loc 1 6 4 view -0
	.cfi_startproc
	.loc 1 6 4 is_stmt 0 view .LVU1
	.seh_endprologue
.LBB2:
	.loc 1 8 16 is_stmt 1 view .LVU2
	movl	$1, %edx
.L5:
	.loc 1 8 16 is_stmt 0 discriminator 3 view .LVU3
	cmpb	$64, %dl
	jg	.L3
	.loc 1 8 16 discriminator 2 view .LVU4
	movsbq	%dl, %rax
	subq	$1, %rax
	salq	$4, %rax
	addq	%rcx, %rax
	movq	$0, (%rax)
	movb	$0, 8(%rax)
	movb	$0, 9(%rax)
	addl	$1, %edx
	.loc 1 8 16 view .LVU5
	jmp	.L5
.L3:
	.loc 1 8 16 view .LVU6
.LBE2:
	.loc 1 11 8 is_stmt 1 view .LVU7
	nop
	ret
	.cfi_endproc
.LFE4:
	.seh_endproc
	.section .rdata,"dr"
.LC0:
	.ascii "limite_debit.adb"
	.space 1
	.section	.text$limite_debit__verifier_et_compter,"x"
	.align 2
	.globl	limite_debit__verifier_et_compter
	.def	limite_debit__verifier_et_compter;	.scl	2;	.type	32;	.endef
	.seh_proc	limite_debit__verifier_et_compter
limite_debit__verifier_et_compter:
.LVL1:
.LFB5:
	.loc 1 13 4 view -0
	.cfi_startproc
	.loc 1 13 4 is_stmt 0 view .LVU9
	subq	$40, %rsp
	.seh_stackalloc	40
	.cfi_def_cfa_offset 48
	.seh_endprologue
	movq	%rcx, %rax
.LBB3:
	.loc 1 20 21 is_stmt 1 view .LVU10
	leal	-1(%rdx), %ecx
.LVL2:
	.loc 1 20 21 is_stmt 0 view .LVU11
	cmpb	$63, %cl
	ja	.L17
	.loc 1 20 28 is_stmt 1 discriminator 2 view .LVU12
	movsbq	%dl, %rdx
	.loc 1 20 28 is_stmt 0 discriminator 2 view .LVU13
	leaq	-1(%rdx), %rcx
	salq	$4, %rcx
	movzbl	9(%rax,%rcx), %ecx
	cmpb	$1, %cl
	ja	.L18
	.loc 1 20 7 is_stmt 1 discriminator 4 view .LVU14
	testb	%cl, %cl
	je	.L9
	.loc 1 21 18 discriminator 2 view .LVU15
	testq	%r8, %r8
	js	.L19
	.loc 1 21 49 discriminator 4 view .LVU16
	leaq	-1(%rdx), %rcx
	salq	$4, %rcx
	movq	(%rax,%rcx), %rcx
	testq	%rcx, %rcx
	js	.L20
	.loc 1 21 10 discriminator 6 view .LVU17
	cmpq	%rcx, %r8
	jle	.L12
.L9:
	.loc 1 23 25 discriminator 2 view .LVU18
	subq	$1, %rdx
.LVL3:
	.loc 1 23 25 is_stmt 0 discriminator 2 view .LVU19
	salq	$4, %rdx
.LVL4:
	.loc 1 23 25 discriminator 2 view .LVU20
	addq	%rax, %rdx
	movq	%r8, (%rdx)
	movb	$1, 8(%rdx)
	movb	$1, 9(%rdx)
.LVL5:
	.loc 1 26 19 is_stmt 1 view .LVU21
	movl	$1, %eax
.LVL6:
.L6:
	.loc 1 26 19 is_stmt 0 view .LVU22
.LBE3:
	.loc 1 33 8 is_stmt 1 view .LVU23
	nop
	addq	$40, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.LVL7:
.L17:
	.cfi_restore_state
.LBB4:
	.loc 1 20 21 discriminator 1 view .LVU24
	movl	$20, %edx
.LVL8:
	.loc 1 20 21 is_stmt 0 discriminator 1 view .LVU25
	leaq	.LC0(%rip), %rcx
	call	__gnat_rcheck_CE_Invalid_Data
.LVL9:
.L18:
	.loc 1 20 28 is_stmt 1 discriminator 3 view .LVU26
	movl	$20, %edx
	leaq	.LC0(%rip), %rcx
	call	__gnat_rcheck_CE_Invalid_Data
.LVL10:
.L19:
	.loc 1 21 18 discriminator 3 view .LVU27
	movl	$21, %edx
	leaq	.LC0(%rip), %rcx
	call	__gnat_rcheck_CE_Invalid_Data
.LVL11:
.L20:
	.loc 1 21 49 discriminator 5 view .LVU28
	movl	$21, %edx
	leaq	.LC0(%rip), %rcx
	call	__gnat_rcheck_CE_Invalid_Data
.LVL12:
.L12:
	.loc 1 27 27 discriminator 2 view .LVU29
	leaq	-1(%rdx), %rcx
	salq	$4, %rcx
	movzbl	8(%rax,%rcx), %ecx
	cmpb	$10, %cl
	ja	.L21
	.loc 1 27 7 discriminator 4 view .LVU30
	cmpb	$9, %cl
	jg	.L16
	.loc 1 28 69 discriminator 6 view .LVU31
	addl	$1, %ecx
	cmpb	$10, %cl
	ja	.L22
	.loc 1 28 38 discriminator 8 view .LVU32
	subq	$1, %rdx
	salq	$4, %rdx
	movb	%cl, 8(%rax,%rdx)
.LVL13:
	.loc 1 29 19 view .LVU33
	movl	$1, %eax
.LVL14:
	.loc 1 29 19 is_stmt 0 view .LVU34
	jmp	.L6
.LVL15:
.L21:
	.loc 1 27 27 is_stmt 1 discriminator 3 view .LVU35
	movl	$27, %edx
	leaq	.LC0(%rip), %rcx
	call	__gnat_rcheck_CE_Invalid_Data
.LVL16:
.L22:
	.loc 1 28 69 discriminator 7 view .LVU36
	movl	$28, %edx
	leaq	.LC0(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.LVL17:
.L16:
	.loc 1 31 19 view .LVU37
	movl	$0, %eax
.LVL18:
	.loc 1 31 19 is_stmt 0 view .LVU38
.LBE4:
	.loc 1 33 8 is_stmt 1 view .LVU39
	jmp	.L6
	.cfi_endproc
.LFE5:
	.seh_endproc
	.globl	limite_debit_E
	.section	.data$limite_debit_E,"w"
	.align 2
limite_debit_E:
	.space 2
	.text
.Letext0:
	.file 2 "C:/Users/18199/Documents/School/CEG4799/Projet/files/lab3/lab3/src/limite_debit.ads"
	.section	.debug_info,"dr"
.Ldebug_info0:
	.long	0x5a2
	.word	0x5
	.byte	0x1
	.byte	0x8
	.secrel32	.Ldebug_abbrev0
	.uleb128 0xb
	.ascii "GNU Ada 14.1.0 -Og -gnatA -ffunction-sections -fdata-sections -g -gnatwa -gnatw.X -gnatVa -gnaty3 -gnatya -gnatyA -gnatyB -gnatyb -gnatyc -gnaty-d -gnatye -gnatyf -gnatyh -gnatyi -gnatyI -gnatyk -gnatyl -gnatym -gnatyn -gnatyO -gnatyp -gnatyr -gnatyS -gnatyt -gnatyu -gnatyx -gnatW8 -gnatR2js -gnatws -gnatec=C:\\Users\\18199\\AppData\\Local\\Temp\\GPR.17468\\GNAT-TEMP-000003.TMP -gnatem=C:\\Users\\18199\\AppData\\Local\\Temp\\GPR.17468\\GNAT-TEMP-000004.TMP -mtune=generic -march=x86-64\0"
	.byte	0xd
	.secrel32	.LASF0
	.secrel32	.LASF1
	.secrel32	.LLRL4
	.quad	0
	.secrel32	.Ldebug_line0
	.uleb128 0xc
	.sleb128 64
	.ascii "limite_debit__id_client\0"
	.long	0x226
	.uleb128 0x6
	.long	0x202
	.uleb128 0x3
	.byte	0x1
	.ascii "limite_debit__Tid_clientB\0"
	.uleb128 0x7
	.sleb128 9223372036854775807
	.ascii "limite_debit__temps_secondes\0"
	.long	0x273
	.uleb128 0x6
	.long	0x242
	.uleb128 0x3
	.byte	0x8
	.ascii "limite_debit__Ttemps_secondesB\0"
	.uleb128 0x7
	.sleb128 10
	.ascii "limite_debit__compteur_debit\0"
	.long	0x2b7
	.uleb128 0x3
	.byte	0x1
	.ascii "limite_debit__Tcompteur_debitB\0"
	.uleb128 0xd
	.ascii "limite_debit__etat_client\0"
	.byte	0x10
	.byte	0x2
	.byte	0xd
	.byte	0x9
	.long	0x338
	.uleb128 0x4
	.ascii "seconde_active\0"
	.byte	0xe
	.long	0x242
	.byte	0
	.uleb128 0x4
	.ascii "requetes_sec\0"
	.byte	0xf
	.long	0x294
	.byte	0x8
	.uleb128 0x4
	.ascii "initialise\0"
	.byte	0x10
	.long	0x338
	.byte	0x9
	.byte	0
	.uleb128 0xe
	.byte	0x1
	.byte	0x2
	.ascii "boolean\0"
	.uleb128 0xf
	.ascii "limite_debit__table_clients\0"
	.long	0x2d8
	.long	0x370
	.uleb128 0x10
	.long	0x226
	.sleb128 64
	.byte	0
	.uleb128 0x8
	.ascii "limite_debit__max_clients\0"
	.byte	0x6
	.long	0x3aa
	.byte	0x40
	.uleb128 0x3
	.byte	0x10
	.ascii "universal_integer\0"
	.uleb128 0x9
	.long	0x391
	.uleb128 0x9
	.long	0x391
	.uleb128 0x8
	.ascii "limite_debit__max_req_par_sec\0"
	.byte	0x7
	.long	0x3a5
	.byte	0xa
	.uleb128 0x11
	.ascii "limite_debit__verifier_et_compter\0"
	.byte	0x1
	.byte	0xd
	.byte	0x4
	.long	0x338
	.quad	.LFB5
	.quad	.LFE5-.LFB5
	.uleb128 0x1
	.byte	0x9c
	.long	0x548
	.uleb128 0x5
	.ascii "table\0"
	.byte	0x1f
	.long	0x548
	.secrel32	.LLST0
	.secrel32	.LVUS0
	.uleb128 0x5
	.ascii "client\0"
	.byte	0x20
	.long	0x221
	.secrel32	.LLST1
	.secrel32	.LVUS1
	.uleb128 0x5
	.ascii "maintenant_sec\0"
	.byte	0x21
	.long	0x26e
	.secrel32	.LLST2
	.secrel32	.LVUS2
	.uleb128 0x12
	.ascii "autorise\0"
	.byte	0x2
	.byte	0x22
	.byte	0x7
	.long	0x338
	.secrel32	.LLST3
	.secrel32	.LVUS3
	.uleb128 0x2
	.quad	.LVL9
	.long	0x593
	.long	0x497
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x9
	.byte	0x3
	.quad	.LC0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x1
	.byte	0x44
	.byte	0
	.uleb128 0x2
	.quad	.LVL10
	.long	0x593
	.long	0x4bb
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x9
	.byte	0x3
	.quad	.LC0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x1
	.byte	0x44
	.byte	0
	.uleb128 0x2
	.quad	.LVL11
	.long	0x593
	.long	0x4df
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x9
	.byte	0x3
	.quad	.LC0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x1
	.byte	0x45
	.byte	0
	.uleb128 0x2
	.quad	.LVL12
	.long	0x593
	.long	0x503
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x9
	.byte	0x3
	.quad	.LC0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x1
	.byte	0x45
	.byte	0
	.uleb128 0x2
	.quad	.LVL16
	.long	0x593
	.long	0x527
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x9
	.byte	0x3
	.quad	.LC0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x1
	.byte	0x4b
	.byte	0
	.uleb128 0x13
	.quad	.LVL17
	.long	0x59c
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x9
	.byte	0x3
	.quad	.LC0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x1
	.byte	0x4c
	.byte	0
	.byte	0
	.uleb128 0x14
	.byte	0x8
	.long	0x343
	.uleb128 0x15
	.ascii "limite_debit__initialiser\0"
	.byte	0x1
	.byte	0x6
	.byte	0x4
	.quad	.LFB4
	.quad	.LFE4-.LFB4
	.uleb128 0x1
	.byte	0x9c
	.long	0x593
	.uleb128 0x16
	.ascii "table\0"
	.byte	0x2
	.byte	0x15
	.byte	0x1b
	.long	0x548
	.uleb128 0x1
	.byte	0x52
	.byte	0
	.uleb128 0xa
	.secrel32	.LASF2
	.secrel32	.LASF2
	.uleb128 0xa
	.secrel32	.LASF3
	.secrel32	.LASF3
	.byte	0
	.section	.debug_abbrev,"dr"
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
	.uleb128 0x4
	.uleb128 0xd
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 2
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0x21
	.sleb128 7
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x38
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x5
	.uleb128 0x5
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 2
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0x21
	.sleb128 7
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x17
	.uleb128 0x2137
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0x6
	.uleb128 0x26
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x7
	.uleb128 0x21
	.byte	0
	.uleb128 0x22
	.uleb128 0x21
	.sleb128 0
	.uleb128 0x2f
	.uleb128 0xd
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x8
	.uleb128 0x27
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 2
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0x21
	.sleb128 4
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x1c
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x9
	.uleb128 0x26
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x34
	.uleb128 0x19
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
	.uleb128 0x21
	.byte	0
	.uleb128 0x2f
	.uleb128 0xd
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xd
	.uleb128 0x13
	.byte	0x1
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xe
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
	.uleb128 0xf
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
	.uleb128 0x10
	.uleb128 0x21
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2f
	.uleb128 0xd
	.byte	0
	.byte	0
	.uleb128 0x11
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
	.uleb128 0x12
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
	.uleb128 0x13
	.uleb128 0x48
	.byte	0x1
	.uleb128 0x7d
	.uleb128 0x1
	.uleb128 0x7f
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x14
	.uleb128 0x10
	.byte	0
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x15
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
	.uleb128 0x16
	.uleb128 0x5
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
	.uleb128 0x18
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
.LVUS0:
	.uleb128 0
	.uleb128 .LVU11
	.uleb128 .LVU11
	.uleb128 .LVU22
	.uleb128 .LVU22
	.uleb128 .LVU24
	.uleb128 .LVU24
	.uleb128 .LVU26
	.uleb128 .LVU26
	.uleb128 .LVU26
	.uleb128 .LVU26
	.uleb128 .LVU27
	.uleb128 .LVU27
	.uleb128 .LVU27
	.uleb128 .LVU27
	.uleb128 .LVU28
	.uleb128 .LVU28
	.uleb128 .LVU28
	.uleb128 .LVU28
	.uleb128 .LVU29
	.uleb128 .LVU29
	.uleb128 .LVU29
	.uleb128 .LVU29
	.uleb128 .LVU34
	.uleb128 .LVU34
	.uleb128 .LVU35
	.uleb128 .LVU35
	.uleb128 .LVU36
	.uleb128 .LVU36
	.uleb128 .LVU36
	.uleb128 .LVU36
	.uleb128 .LVU37
	.uleb128 .LVU37
	.uleb128 .LVU37
	.uleb128 .LVU37
	.uleb128 .LVU38
	.uleb128 .LVU38
	.uleb128 0
.LLST0:
	.byte	0x6
	.quad	.LVL1
	.byte	0x4
	.uleb128 .LVL1-.LVL1
	.uleb128 .LVL2-.LVL1
	.uleb128 0x1
	.byte	0x52
	.byte	0x4
	.uleb128 .LVL2-.LVL1
	.uleb128 .LVL6-.LVL1
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL6-.LVL1
	.uleb128 .LVL7-.LVL1
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x52
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL7-.LVL1
	.uleb128 .LVL9-1-.LVL1
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL9-1-.LVL1
	.uleb128 .LVL9-.LVL1
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x52
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL9-.LVL1
	.uleb128 .LVL10-1-.LVL1
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL10-1-.LVL1
	.uleb128 .LVL10-.LVL1
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x52
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL10-.LVL1
	.uleb128 .LVL11-1-.LVL1
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL11-1-.LVL1
	.uleb128 .LVL11-.LVL1
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x52
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL11-.LVL1
	.uleb128 .LVL12-1-.LVL1
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL12-1-.LVL1
	.uleb128 .LVL12-.LVL1
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x52
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL12-.LVL1
	.uleb128 .LVL14-.LVL1
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL14-.LVL1
	.uleb128 .LVL15-.LVL1
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x52
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL15-.LVL1
	.uleb128 .LVL16-1-.LVL1
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL16-1-.LVL1
	.uleb128 .LVL16-.LVL1
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x52
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL16-.LVL1
	.uleb128 .LVL17-1-.LVL1
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL17-1-.LVL1
	.uleb128 .LVL17-.LVL1
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x52
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL17-.LVL1
	.uleb128 .LVL18-.LVL1
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL18-.LVL1
	.uleb128 .LFE5-.LVL1
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x52
	.byte	0x9f
	.byte	0
.LVUS1:
	.uleb128 0
	.uleb128 .LVU19
	.uleb128 .LVU19
	.uleb128 .LVU20
	.uleb128 .LVU20
	.uleb128 .LVU24
	.uleb128 .LVU24
	.uleb128 .LVU25
	.uleb128 .LVU25
	.uleb128 0
.LLST1:
	.byte	0x6
	.quad	.LVL1
	.byte	0x4
	.uleb128 .LVL1-.LVL1
	.uleb128 .LVL3-.LVL1
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL3-.LVL1
	.uleb128 .LVL4-.LVL1
	.uleb128 0x3
	.byte	0x71
	.sleb128 1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL4-.LVL1
	.uleb128 .LVL7-.LVL1
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x51
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL7-.LVL1
	.uleb128 .LVL8-.LVL1
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL8-.LVL1
	.uleb128 .LFE5-.LVL1
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x51
	.byte	0x9f
	.byte	0
.LVUS2:
	.uleb128 0
	.uleb128 .LVU26
	.uleb128 .LVU26
	.uleb128 .LVU26
	.uleb128 .LVU26
	.uleb128 .LVU27
	.uleb128 .LVU27
	.uleb128 .LVU27
	.uleb128 .LVU27
	.uleb128 .LVU28
	.uleb128 .LVU28
	.uleb128 .LVU28
	.uleb128 .LVU28
	.uleb128 .LVU29
	.uleb128 .LVU29
	.uleb128 .LVU29
	.uleb128 .LVU29
	.uleb128 .LVU36
	.uleb128 .LVU36
	.uleb128 .LVU36
	.uleb128 .LVU36
	.uleb128 .LVU37
	.uleb128 .LVU37
	.uleb128 .LVU37
	.uleb128 .LVU37
	.uleb128 0
.LLST2:
	.byte	0x6
	.quad	.LVL1
	.byte	0x4
	.uleb128 .LVL1-.LVL1
	.uleb128 .LVL9-1-.LVL1
	.uleb128 0x1
	.byte	0x58
	.byte	0x4
	.uleb128 .LVL9-1-.LVL1
	.uleb128 .LVL9-.LVL1
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x58
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL9-.LVL1
	.uleb128 .LVL10-1-.LVL1
	.uleb128 0x1
	.byte	0x58
	.byte	0x4
	.uleb128 .LVL10-1-.LVL1
	.uleb128 .LVL10-.LVL1
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x58
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL10-.LVL1
	.uleb128 .LVL11-1-.LVL1
	.uleb128 0x1
	.byte	0x58
	.byte	0x4
	.uleb128 .LVL11-1-.LVL1
	.uleb128 .LVL11-.LVL1
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x58
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL11-.LVL1
	.uleb128 .LVL12-1-.LVL1
	.uleb128 0x1
	.byte	0x58
	.byte	0x4
	.uleb128 .LVL12-1-.LVL1
	.uleb128 .LVL12-.LVL1
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x58
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL12-.LVL1
	.uleb128 .LVL16-1-.LVL1
	.uleb128 0x1
	.byte	0x58
	.byte	0x4
	.uleb128 .LVL16-1-.LVL1
	.uleb128 .LVL16-.LVL1
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x58
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL16-.LVL1
	.uleb128 .LVL17-1-.LVL1
	.uleb128 0x1
	.byte	0x58
	.byte	0x4
	.uleb128 .LVL17-1-.LVL1
	.uleb128 .LVL17-.LVL1
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x58
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL17-.LVL1
	.uleb128 .LFE5-.LVL1
	.uleb128 0x1
	.byte	0x58
	.byte	0
.LVUS3:
	.uleb128 .LVU21
	.uleb128 .LVU22
	.uleb128 .LVU33
	.uleb128 .LVU35
	.uleb128 .LVU38
	.uleb128 0
.LLST3:
	.byte	0x6
	.quad	.LVL5
	.byte	0x4
	.uleb128 .LVL5-.LVL5
	.uleb128 .LVL6-.LVL5
	.uleb128 0x2
	.byte	0x31
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL13-.LVL5
	.uleb128 .LVL15-.LVL5
	.uleb128 0x2
	.byte	0x31
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL18-.LVL5
	.uleb128 .LFE5-.LVL5
	.uleb128 0x2
	.byte	0x30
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
	.quad	.LFB4
	.quad	.LFE4-.LFB4
	.quad	.LFB5
	.quad	.LFE5-.LFB5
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
.LLRL4:
	.byte	0x7
	.quad	.LFB4
	.uleb128 .LFE4-.LFB4
	.byte	0x7
	.quad	.LFB5
	.uleb128 .LFE5-.LFB5
	.byte	0
.Ldebug_ranges3:
	.section	.debug_line,"dr"
.Ldebug_line0:
	.section	.debug_str,"dr"
.LASF3:
	.ascii "__gnat_rcheck_CE_Range_Check\0"
.LASF2:
	.ascii "__gnat_rcheck_CE_Invalid_Data\0"
	.section	.debug_line_str,"dr"
.LASF0:
	.ascii "C:\\Users\\18199\\Documents\\School\\CEG4799\\Projet\\files\\lab3\\lab3\\src\\limite_debit.adb\0"
.LASF1:
	.ascii "C:\\Users\\18199\\Documents\\School\\CEG4799\\Projet\\files\\lab3\\lab3\\obj\\development\\gnatprove\\data_representation\0"
	.ident	"GCC: (GNU) 14.1.0"
	.def	__gnat_rcheck_CE_Invalid_Data;	.scl	2;	.type	32;	.endef
	.def	__gnat_rcheck_CE_Range_Check;	.scl	2;	.type	32;	.endef
