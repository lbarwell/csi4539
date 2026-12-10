	.file	"journal_audit.adb"
	.text
.Ltext0:
	.cfi_sections	.debug_frame
	.file 0 "C:/Users/18199/Documents/School/CEG4799/Projet/files/lab3/lab3/obj/development/gnatprove/data_representation" "C:/Users/18199/Documents/School/CEG4799/Projet/files/lab3/lab3/src/journal_audit.adb"
	.section	.text$journal_audit__motif_decisionH,"x"
	.align 2
	.globl	journal_audit__motif_decisionH
	.def	journal_audit__motif_decisionH;	.scl	2;	.type	32;	.endef
	.seh_proc	journal_audit__motif_decisionH
journal_audit__motif_decisionH:
.LFB2:
	.cfi_startproc
	pushq	%rdi
	.seh_pushreg	%rdi
	.cfi_def_cfa_offset 16
	.cfi_offset 5, -16
	pushq	%rsi
	.seh_pushreg	%rsi
	.cfi_def_cfa_offset 24
	.cfi_offset 4, -24
	pushq	%rbx
	.seh_pushreg	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	.seh_endprologue
	movq	(%rcx), %rbx
	movq	8(%rcx), %rax
	movl	(%rax), %r10d
	movslq	%r10d, %r11
	movl	4(%rax), %ecx
	cmpl	%ecx, %r10d
	jg	.L5
	subl	%r10d, %ecx
	addl	$1, %ecx
.L2:
	movl	$0, %r9d
	movl	$0, %edx
	movl	$0, %eax
.L4:
	testl	%r9d, %r9d
	jg	.L3
	cmpl	$12, %ecx
	jle	.L3
	leal	12(%r10), %r8d
	movslq	%r8d, %r8
	subq	%r11, %r8
	movzbl	(%rbx,%r8), %r8d
	leal	(%rax,%r8,4), %esi
	movslq	%esi, %rax
	imulq	$954437177, %rax, %rax
	sarq	$33, %rax
	movl	%esi, %edi
	sarl	$31, %edi
	subl	%edi, %eax
	leal	(%rax,%rax,8), %edi
	movl	%esi, %eax
	subl	%edi, %eax
	leal	(%r8,%r8,2), %r8d
	leal	(%rdx,%r8,2), %r8d
	movslq	%r8d, %rdx
	imulq	$954437177, %rdx, %rdx
	sarq	$33, %rdx
	movl	%r8d, %esi
	sarl	$31, %esi
	subl	%esi, %edx
	leal	(%rdx,%rdx,8), %esi
	movl	%r8d, %edx
	subl	%esi, %edx
	addl	$1, %r9d
	jmp	.L4
.L5:
	movl	$0, %ecx
	jmp	.L2
.L3:
	leaq	motif_decisionG.0(%rip), %rcx
	cltq
	movslq	%edx, %rdx
	movzbl	(%rcx,%rdx), %edx
	addb	(%rcx,%rax), %dl
	movl	%edx, %eax
	andl	$3, %eax
	nop
	popq	%rbx
	.cfi_restore 3
	.cfi_def_cfa_offset 24
	popq	%rsi
	.cfi_restore 4
	.cfi_def_cfa_offset 16
	popq	%rdi
	.cfi_restore 5
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE2:
	.seh_endproc
	.section	.text$journal_audit__entree_auditIP,"x"
	.align 2
	.globl	journal_audit__entree_auditIP
	.def	journal_audit__entree_auditIP;	.scl	2;	.type	32;	.endef
	.seh_proc	journal_audit__entree_auditIP
journal_audit__entree_auditIP:
.LFB3:
	.cfi_startproc
	.seh_endprologue
	nop
	ret
	.cfi_endproc
.LFE3:
	.seh_endproc
	.section	.text$journal_audit__Ttableau_auditBIP,"x"
	.align 2
	.globl	journal_audit__Ttableau_auditBIP
	.def	journal_audit__Ttableau_auditBIP;	.scl	2;	.type	32;	.endef
	.seh_proc	journal_audit__Ttableau_auditBIP
journal_audit__Ttableau_auditBIP:
.LFB4:
	.cfi_startproc
	.seh_endprologue
	nop
	ret
	.cfi_endproc
.LFE4:
	.seh_endproc
	.section	.text$journal_audit__file_auditIP,"x"
	.align 2
	.globl	journal_audit__file_auditIP
	.def	journal_audit__file_auditIP;	.scl	2;	.type	32;	.endef
	.seh_proc	journal_audit__file_auditIP
journal_audit__file_auditIP:
.LFB5:
	.cfi_startproc
	.seh_endprologue
	nop
	ret
	.cfi_endproc
.LFE5:
	.seh_endproc
	.section	.text$journal_audit__initialiser,"x"
	.align 2
	.globl	journal_audit__initialiser
	.def	journal_audit__initialiser;	.scl	2;	.type	32;	.endef
	.seh_proc	journal_audit__initialiser
journal_audit__initialiser:
.LVL0:
.LFB6:
	.file 1 "C:/Users/18199/Documents/School/CEG4799/Projet/files/lab3/lab3/src/journal_audit.adb"
	.loc 1 6 4 view -0
	.cfi_startproc
	.loc 1 6 4 is_stmt 0 view .LVU1
	.seh_endprologue
.LBB4:
	.loc 1 9 33 is_stmt 1 discriminator 1 view .LVU2
	movl	$0, %edx
.L11:
	.loc 1 9 33 is_stmt 0 discriminator 5 view .LVU3
	movzbl	%dl, %eax
	salq	$4, %rax
	addq	%rcx, %rax
	movq	$0, (%rax)
	movb	$0, 8(%rax)
	movb	$2, 9(%rax)
	movb	$0, 10(%rax)
	movb	$0, 11(%rax)
	movb	$0, 12(%rax)
	cmpb	$-1, %dl
	je	.L10
	.loc 1 9 33 discriminator 4 view .LVU4
	addl	$1, %edx
	.loc 1 9 33 view .LVU5
	jmp	.L11
.L10:
.LBE4:
	.loc 1 9 9 is_stmt 1 discriminator 2 view .LVU6
	movb	$0, 4096(%rcx)
	movb	$0, 4097(%rcx)
	movw	$0, 4098(%rcx)
	movq	$0, 4104(%rcx)
	movb	$0, 4112(%rcx)
	movq	$0, 4120(%rcx)
	.loc 1 16 8 view .LVU7
	nop
	ret
	.cfi_endproc
.LFE6:
	.seh_endproc
	.section .rdata,"dr"
.LC0:
	.ascii "journal_audit.adb"
	.space 1
	.section	.text$journal_audit__enregistrer_decision,"x"
	.align 2
	.globl	journal_audit__enregistrer_decision
	.def	journal_audit__enregistrer_decision;	.scl	2;	.type	32;	.endef
	.seh_proc	journal_audit__enregistrer_decision
journal_audit__enregistrer_decision:
.LVL1:
.LFB7:
	.loc 1 18 4 view -0
	.cfi_startproc
	.loc 1 18 4 is_stmt 0 view .LVU9
	pushq	%rdi
	.seh_pushreg	%rdi
	.cfi_def_cfa_offset 16
	.cfi_offset 5, -16
	pushq	%rsi
	.seh_pushreg	%rsi
	.cfi_def_cfa_offset 24
	.cfi_offset 4, -24
	pushq	%rbx
	.seh_pushreg	%rbx
	.cfi_def_cfa_offset 32
	.cfi_offset 3, -32
	subq	$32, %rsp
	.seh_stackalloc	32
	.cfi_def_cfa_offset 64
	.seh_endprologue
	movl	96(%rsp), %edi
	movl	104(%rsp), %r11d
	movl	%edx, %esi
.LBB5:
	.loc 1 29 14 is_stmt 1 view .LVU10
	movzwl	4098(%rcx), %r10d
	cmpw	$256, %r10w
	ja	.L21
	.loc 1 29 7 discriminator 2 view .LVU11
	je	.L22
	.loc 1 36 35 view .LVU12
	movq	4104(%rcx), %rax
	testq	%rax, %rax
	js	.L23
	.loc 1 36 52 discriminator 2 view .LVU13
	movabsq	$9223372036854775807, %rdx
.LVL2:
	.loc 1 36 52 is_stmt 0 discriminator 2 view .LVU14
	cmpq	%rdx, %rax
	je	.L24
	.loc 1 36 52 discriminator 4 view .LVU15
	addq	$1, %rax
	.loc 1 36 28 is_stmt 1 discriminator 6 view .LVU16
	movq	%rax, 4104(%rcx)
	.loc 1 38 16 view .LVU17
	movl	$0, %edx
.LVL3:
	.loc 1 38 16 is_stmt 0 view .LVU18
	movb	%sil, %dl
	.loc 1 38 16 view .LVU19
	movq	%r8, %rbx
	movb	%bl, %dh
	.loc 1 38 16 view .LVU20
	movzbl	%r9b, %r9d
	.loc 1 38 16 view .LVU21
	salq	$16, %r9
.LVL4:
	.loc 1 38 16 view .LVU22
	movq	%rdx, %r8
.LVL5:
	.loc 1 38 16 view .LVU23
	andq	$-16711681, %r8
	orq	%r9, %r8
	movzbl	%dil, %ebx
.LVL6:
	.loc 1 38 16 view .LVU24
	salq	$24, %rbx
	movabsq	$-4278190081, %r9
	andq	%r9, %r8
	orq	%rbx, %r8
	movzbl	%r11b, %r11d
	salq	$32, %r11
	movabsq	$-1095216660481, %r9
	andq	%r9, %r8
	orq	%r11, %r8
	.loc 1 46 32 is_stmt 1 view .LVU25
	movzbl	4097(%rcx), %r9d
	movzbl	%r9b, %r11d
	salq	$4, %r11
.LVL7:
	.loc 1 46 32 is_stmt 0 view .LVU26
	movq	%rax, (%rcx,%r11)
	movq	%r8, 8(%rcx,%r11)
	.loc 1 47 46 is_stmt 1 view .LVU27
	addl	$1, %r9d
	.loc 1 47 32 view .LVU28
	movb	%r9b, 4097(%rcx)
	.loc 1 48 47 discriminator 2 view .LVU29
	addl	$1, %r10d
	cmpw	$256, %r10w
	jg	.L25
	.loc 1 48 32 discriminator 4 view .LVU30
	movw	%r10w, 4098(%rcx)
.LVL8:
	.loc 1 49 32 view .LVU31
	movl	$1, %eax
.LVL9:
.L17:
	.loc 1 49 32 is_stmt 0 view .LVU32
.LBE5:
	.loc 1 50 8 is_stmt 1 view .LVU33
	nop
	addq	$32, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 32
	popq	%rbx
	.cfi_restore 3
	.cfi_def_cfa_offset 24
	popq	%rsi
	.cfi_restore 4
	.cfi_def_cfa_offset 16
.LVL10:
	.loc 1 50 8 is_stmt 0 view .LVU34
	popq	%rdi
	.cfi_restore 5
	.cfi_def_cfa_offset 8
	ret
.LVL11:
.L21:
	.cfi_restore_state
.LBB6:
	.loc 1 29 14 is_stmt 1 discriminator 1 view .LVU35
	movl	$29, %edx
.LVL12:
	.loc 1 29 14 is_stmt 0 discriminator 1 view .LVU36
	leaq	.LC0(%rip), %rcx
.LVL13:
	.loc 1 29 14 discriminator 1 view .LVU37
	call	__gnat_rcheck_CE_Invalid_Data
.LVL14:
.L22:
	.loc 1 30 35 is_stmt 1 view .LVU38
	movb	$1, 4112(%rcx)
	.loc 1 31 42 view .LVU39
	movq	4120(%rcx), %rax
	testq	%rax, %rax
	js	.L26
	.loc 1 31 59 discriminator 2 view .LVU40
	movabsq	$9223372036854775807, %rdx
.LVL15:
	.loc 1 31 59 is_stmt 0 discriminator 2 view .LVU41
	cmpq	%rdx, %rax
	je	.L27
	.loc 1 31 59 discriminator 4 view .LVU42
	addq	$1, %rax
	.loc 1 31 35 is_stmt 1 discriminator 6 view .LVU43
	movq	%rax, 4120(%rcx)
.LVL16:
	.loc 1 32 35 view .LVU44
	movl	$0, %eax
	.loc 1 33 10 view .LVU45
	jmp	.L17
.LVL17:
.L26:
	.loc 1 31 42 discriminator 1 view .LVU46
	movl	$31, %edx
.LVL18:
	.loc 1 31 42 is_stmt 0 discriminator 1 view .LVU47
	leaq	.LC0(%rip), %rcx
.LVL19:
	.loc 1 31 42 discriminator 1 view .LVU48
	call	__gnat_rcheck_CE_Invalid_Data
.LVL20:
.L27:
	.loc 1 31 59 is_stmt 1 discriminator 3 view .LVU49
	movl	$31, %edx
	leaq	.LC0(%rip), %rcx
.LVL21:
	.loc 1 31 59 is_stmt 0 discriminator 3 view .LVU50
	call	__gnat_rcheck_CE_Overflow_Check
.LVL22:
.L23:
	.loc 1 36 35 is_stmt 1 discriminator 1 view .LVU51
	movl	$36, %edx
.LVL23:
	.loc 1 36 35 is_stmt 0 discriminator 1 view .LVU52
	leaq	.LC0(%rip), %rcx
.LVL24:
	.loc 1 36 35 discriminator 1 view .LVU53
	call	__gnat_rcheck_CE_Invalid_Data
.LVL25:
.L24:
	.loc 1 36 52 is_stmt 1 discriminator 3 view .LVU54
	movl	$36, %edx
	leaq	.LC0(%rip), %rcx
.LVL26:
	.loc 1 36 52 is_stmt 0 discriminator 3 view .LVU55
	call	__gnat_rcheck_CE_Overflow_Check
.LVL27:
.L25:
	.loc 1 48 47 is_stmt 1 discriminator 3 view .LVU56
	movl	$48, %edx
.LVL28:
	.loc 1 48 47 is_stmt 0 discriminator 3 view .LVU57
	leaq	.LC0(%rip), %rcx
.LVL29:
	.loc 1 48 47 discriminator 3 view .LVU58
	call	__gnat_rcheck_CE_Range_Check
	nop
.LVL30:
	.loc 1 48 47 discriminator 3 view .LVU59
.LBE6:
	.cfi_endproc
.LFE7:
	.seh_endproc
	.section	.text$journal_audit__depiler,"x"
	.align 2
	.globl	journal_audit__depiler
	.def	journal_audit__depiler;	.scl	2;	.type	32;	.endef
	.seh_proc	journal_audit__depiler
journal_audit__depiler:
.LVL31:
.LFB8:
	.loc 1 52 4 is_stmt 1 view -0
	.cfi_startproc
	.loc 1 52 4 is_stmt 0 view .LVU61
	subq	$40, %rsp
	.seh_stackalloc	40
	.cfi_def_cfa_offset 48
	.seh_endprologue
.LBB7:
	.loc 1 58 14 is_stmt 1 view .LVU62
	movzwl	4098(%rcx), %eax
	cmpw	$256, %ax
	ja	.L34
	.loc 1 58 7 discriminator 2 view .LVU63
	testw	%ax, %ax
	jne	.L30
	.loc 1 59 21 view .LVU64
	movq	$0, (%rdx)
	movb	$0, 8(%rdx)
	movb	$2, 9(%rdx)
	movb	$0, 10(%rdx)
	movb	$0, 11(%rdx)
	movb	$0, 12(%rdx)
.LVL32:
.L28:
	.loc 1 59 21 is_stmt 0 view .LVU65
.LBE7:
	.loc 1 68 8 is_stmt 1 view .LVU66
	nop
	addq	$40, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 8
	ret
.L34:
	.cfi_restore_state
.LBB8:
	.loc 1 58 14 discriminator 1 view .LVU67
	movl	$58, %edx
.LVL33:
	.loc 1 58 14 is_stmt 0 discriminator 1 view .LVU68
	leaq	.LC0(%rip), %rcx
.LVL34:
	.loc 1 58 14 discriminator 1 view .LVU69
	call	__gnat_rcheck_CE_Invalid_Data
.LVL35:
.L30:
	.loc 1 64 18 is_stmt 1 view .LVU70
	movzbl	4096(%rcx), %eax
	salq	$4, %rax
	movq	(%rcx,%rax), %r8
	movq	8(%rcx,%rax), %r9
	movq	%r8, (%rdx)
	movq	%r9, 8(%rdx)
	.loc 1 65 31 view .LVU71
	movzbl	4096(%rcx), %eax
	addl	$1, %eax
	.loc 1 65 18 view .LVU72
	movb	%al, 4096(%rcx)
	.loc 1 66 26 view .LVU73
	movzwl	4098(%rcx), %eax
	cmpw	$256, %ax
	ja	.L35
	.loc 1 66 34 discriminator 2 view .LVU74
	subw	$1, %ax
	js	.L36
	.loc 1 66 19 discriminator 4 view .LVU75
	movw	%ax, 4098(%rcx)
.LVL36:
	.loc 1 67 18 view .LVU76
	movl	$1, %eax
	.loc 1 67 18 is_stmt 0 view .LVU77
.LBE8:
	.loc 1 68 8 is_stmt 1 view .LVU78
	jmp	.L28
.LVL37:
.L35:
.LBB9:
	.loc 1 66 26 discriminator 1 view .LVU79
	movl	$66, %edx
.LVL38:
	.loc 1 66 26 is_stmt 0 discriminator 1 view .LVU80
	leaq	.LC0(%rip), %rcx
.LVL39:
	.loc 1 66 26 discriminator 1 view .LVU81
	call	__gnat_rcheck_CE_Invalid_Data
.LVL40:
.L36:
	.loc 1 66 34 is_stmt 1 discriminator 3 view .LVU82
	movl	$66, %edx
.LVL41:
	.loc 1 66 34 is_stmt 0 discriminator 3 view .LVU83
	leaq	.LC0(%rip), %rcx
.LVL42:
	.loc 1 66 34 discriminator 3 view .LVU84
	call	__gnat_rcheck_CE_Range_Check
	nop
.LVL43:
.LBE9:
	.cfi_endproc
.LFE8:
	.seh_endproc
	.section	.rdata$motif_decisionG.0,"dr"
	.align 16
motif_decisionG.0:
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	2
	.byte	1
	.byte	2
	.byte	0
	.space 7
	.globl	journal_audit__entree_vide
	.section	.rdata$journal_audit__entree_vide,"dr"
	.align 16
journal_audit__entree_vide:
	.quad	0
	.byte	0
	.byte	2
	.byte	0
	.byte	0
	.byte	0
	.space 3
	.globl	journal_audit__motif_decisionN
	.section	.rdata$journal_audit__motif_decisionN,"dr"
	.align 8
journal_audit__motif_decisionN:
	.byte	1
	.byte	15
	.byte	42
	.byte	68
	.byte	92
	.space 3
	.globl	journal_audit__motif_decisionS
	.section	.rdata$journal_audit__motif_decisionS,"dr"
	.align 32
journal_audit__motif_decisionS:
	.ascii "MOTIF_AUTORISEMOTIF_REFUS_ENTREE_INVALIDEMOTIF_REFUS_POLITIQUE_RBACMOTIF_REFUS_LIMITE_DEBIT"
	.globl	journal_audit_E
	.section	.data$journal_audit_E,"w"
	.align 2
journal_audit_E:
	.space 2
	.text
.Letext0:
	.file 2 "C:/Users/18199/Documents/School/CEG4799/Projet/files/lab3/lab3/src/journal_audit.ads"
	.file 3 "C:/Users/18199/Documents/School/CEG4799/Projet/files/lab3/lab3/src/politique_acces.ads"
	.section	.debug_info,"dr"
.Ldebug_info0:
	.long	0xa75
	.word	0x5
	.byte	0x1
	.byte	0x8
	.secrel32	.Ldebug_abbrev0
	.uleb128 0x13
	.ascii "GNU Ada 14.1.0 -Og -gnatA -ffunction-sections -fdata-sections -g -gnatwa -gnatw.X -gnatVa -gnaty3 -gnatya -gnatyA -gnatyB -gnatyb -gnatyc -gnaty-d -gnatye -gnatyf -gnatyh -gnatyi -gnatyI -gnatyk -gnatyl -gnatym -gnatyn -gnatyO -gnatyp -gnatyr -gnatyS -gnatyt -gnatyu -gnatyx -gnatW8 -gnatR2js -gnatws -gnatec=C:\\Users\\18199\\AppData\\Local\\Temp\\GPR.17468\\GNAT-TEMP-000003.TMP -gnatem=C:\\Users\\18199\\AppData\\Local\\Temp\\GPR.17468\\GNAT-TEMP-000004.TMP -mtune=generic -march=x86-64\0"
	.byte	0xd
	.secrel32	.LASF0
	.secrel32	.LASF1
	.secrel32	.LLRL10
	.quad	0
	.secrel32	.Ldebug_line0
	.uleb128 0xc
	.sleb128 9223372036854775807
	.ascii "journal_audit__compteur_evenements\0"
	.long	0x234
	.uleb128 0x9
	.byte	0x8
	.ascii "journal_audit__Tcompteur_evenementsB\0"
	.uleb128 0x8
	.ascii "journal_audit__motif_decision\0"
	.byte	0x2
	.byte	0xe
	.long	0x324
	.uleb128 0x2
	.ascii "journal_audit__motif_autorise\0"
	.byte	0
	.uleb128 0x2
	.ascii "journal_audit__motif_refus_entree_invalide\0"
	.byte	0x1
	.uleb128 0x2
	.ascii "journal_audit__motif_refus_politique_rbac\0"
	.byte	0x2
	.uleb128 0x2
	.ascii "journal_audit__motif_refus_limite_debit\0"
	.byte	0x3
	.byte	0
	.uleb128 0x4
	.long	0x25b
	.uleb128 0x8
	.ascii "politique_acces__role_utilisateur\0"
	.byte	0x3
	.byte	0x6
	.long	0x3d5
	.uleb128 0x2
	.ascii "politique_acces__role_inconnu\0"
	.byte	0
	.uleb128 0x2
	.ascii "politique_acces__role_invite\0"
	.byte	0x1
	.uleb128 0x2
	.ascii "politique_acces__role_auditeur\0"
	.byte	0x2
	.uleb128 0x2
	.ascii "politique_acces__role_operateur\0"
	.byte	0x3
	.byte	0
	.uleb128 0x4
	.long	0x329
	.uleb128 0x8
	.ascii "politique_acces__commande_type\0"
	.byte	0x3
	.byte	0xc
	.long	0x491
	.uleb128 0x2
	.ascii "politique_acces__cmd_inconnue\0"
	.byte	0
	.uleb128 0x2
	.ascii "politique_acces__cmd_lire_etat\0"
	.byte	0x1
	.uleb128 0x2
	.ascii "politique_acces__cmd_lire_journaux\0"
	.byte	0x2
	.uleb128 0x2
	.ascii "politique_acces__cmd_redemarrer_service\0"
	.byte	0x3
	.byte	0
	.uleb128 0x4
	.long	0x3da
	.uleb128 0x8
	.ascii "politique_acces__option_type\0"
	.byte	0x3
	.byte	0x12
	.long	0x53d
	.uleb128 0x2
	.ascii "politique_acces__opt_aucune\0"
	.byte	0
	.uleb128 0x2
	.ascii "politique_acces__opt_lecture_seule\0"
	.byte	0x1
	.uleb128 0x2
	.ascii "politique_acces__opt_verbeux\0"
	.byte	0x2
	.uleb128 0x2
	.ascii "politique_acces__opt_securise\0"
	.byte	0x3
	.byte	0
	.uleb128 0x4
	.long	0x496
	.uleb128 0x14
	.ascii "journal_audit__entree_audit\0"
	.byte	0x10
	.byte	0x2
	.byte	0x14
	.byte	0x9
	.long	0x5b7
	.uleb128 0x6
	.ascii "numero_seq\0"
	.byte	0x15
	.long	0x202
	.byte	0
	.uleb128 0xd
	.secrel32	.LASF2
	.byte	0x16
	.long	0x5bc
	.byte	0x8
	.uleb128 0x6
	.ascii "motif\0"
	.byte	0x17
	.long	0x25b
	.byte	0x9
	.uleb128 0x6
	.ascii "role\0"
	.byte	0x18
	.long	0x329
	.byte	0xa
	.uleb128 0xd
	.secrel32	.LASF3
	.byte	0x19
	.long	0x3da
	.byte	0xb
	.uleb128 0x6
	.ascii "option\0"
	.byte	0x1a
	.long	0x496
	.byte	0xc
	.byte	0
	.uleb128 0x4
	.long	0x542
	.uleb128 0xe
	.byte	0x2
	.ascii "boolean\0"
	.uleb128 0x4
	.long	0x5bc
	.uleb128 0xe
	.byte	0x7
	.ascii "journal_audit__index_circulaire\0"
	.uleb128 0xc
	.sleb128 256
	.ascii "journal_audit__taille_file\0"
	.long	0x60f
	.uleb128 0x9
	.byte	0x2
	.ascii "journal_audit__Ttaille_fileB\0"
	.uleb128 0x15
	.ascii "journal_audit__tableau_audit\0"
	.long	0x542
	.long	0x65c
	.uleb128 0x16
	.long	0x5cb
	.byte	0
	.byte	0xff
	.byte	0
	.uleb128 0x17
	.ascii "journal_audit__file_audit\0"
	.word	0x1020
	.byte	0x2
	.byte	0x27
	.byte	0x9
	.long	0x705
	.uleb128 0x6
	.ascii "tampon\0"
	.byte	0x28
	.long	0x62e
	.byte	0
	.uleb128 0x5
	.ascii "tete\0"
	.byte	0x29
	.long	0x5cb
	.word	0x1000
	.uleb128 0x5
	.ascii "queue\0"
	.byte	0x2a
	.long	0x5cb
	.word	0x1001
	.uleb128 0x5
	.ascii "taille\0"
	.byte	0x2b
	.long	0x5ed
	.word	0x1002
	.uleb128 0x5
	.ascii "total_consignes\0"
	.byte	0x2c
	.long	0x202
	.word	0x1008
	.uleb128 0x5
	.ascii "debordement_signale\0"
	.byte	0x2d
	.long	0x5bc
	.word	0x1010
	.uleb128 0x5
	.ascii "compteur_rejets\0"
	.byte	0x2e
	.long	0x202
	.word	0x1018
	.byte	0
	.uleb128 0x18
	.ascii "journal_audit__entree_vide\0"
	.byte	0x2
	.byte	0x1d
	.byte	0x4
	.long	0x5b7
	.uleb128 0x9
	.byte	0x3
	.quad	journal_audit__entree_vide
	.uleb128 0x19
	.ascii "journal_audit__capacite_max\0"
	.byte	0x2
	.byte	0x8
	.byte	0x4
	.long	0x76c
	.word	0x100
	.uleb128 0x9
	.byte	0x10
	.ascii "universal_integer\0"
	.uleb128 0x1a
	.long	0x758
	.uleb128 0xf
	.ascii "journal_audit__depiler\0"
	.byte	0x34
	.long	0x5bc
	.quad	.LFB8
	.quad	.LFE8-.LFB8
	.uleb128 0x1
	.byte	0x9c
	.long	0x852
	.uleb128 0x7
	.ascii "file\0"
	.byte	0x56
	.long	0x852
	.secrel32	.LLST7
	.secrel32	.LVUS7
	.uleb128 0x7
	.ascii "entree\0"
	.byte	0x57
	.long	0x857
	.secrel32	.LLST8
	.secrel32	.LVUS8
	.uleb128 0xa
	.ascii "extrait_ok\0"
	.byte	0x2
	.byte	0x58
	.long	0x5bc
	.secrel32	.LLST9
	.secrel32	.LVUS9
	.uleb128 0x3
	.quad	.LVL35
	.long	0xa5d
	.long	0x80b
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x9
	.byte	0x3
	.quad	.LC0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x2
	.byte	0x8
	.byte	0x3a
	.byte	0
	.uleb128 0x3
	.quad	.LVL40
	.long	0xa5d
	.long	0x830
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x9
	.byte	0x3
	.quad	.LC0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x2
	.byte	0x8
	.byte	0x42
	.byte	0
	.uleb128 0x10
	.quad	.LVL43
	.long	0xa66
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x9
	.byte	0x3
	.quad	.LC0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x2
	.byte	0x8
	.byte	0x42
	.byte	0
	.byte	0
	.uleb128 0x11
	.long	0x65c
	.uleb128 0x11
	.long	0x542
	.uleb128 0xf
	.ascii "journal_audit__enregistrer_decision\0"
	.byte	0x12
	.long	0x5bc
	.quad	.LFB7
	.quad	.LFE7-.LFB7
	.uleb128 0x1
	.byte	0x9c
	.long	0xa19
	.uleb128 0x7
	.ascii "file\0"
	.byte	0x3e
	.long	0x852
	.secrel32	.LLST0
	.secrel32	.LVUS0
	.uleb128 0x1b
	.secrel32	.LASF2
	.byte	0x2
	.byte	0x3f
	.byte	0x7
	.long	0x5c6
	.secrel32	.LLST1
	.secrel32	.LVUS1
	.uleb128 0x7
	.ascii "motif\0"
	.byte	0x40
	.long	0x324
	.secrel32	.LLST2
	.secrel32	.LVUS2
	.uleb128 0x7
	.ascii "role\0"
	.byte	0x41
	.long	0x3d5
	.secrel32	.LLST3
	.secrel32	.LVUS3
	.uleb128 0x1c
	.secrel32	.LASF3
	.byte	0x2
	.byte	0x42
	.byte	0x7
	.long	0x491
	.uleb128 0x2
	.byte	0x91
	.sleb128 32
	.uleb128 0x12
	.ascii "option\0"
	.byte	0x43
	.byte	0x7
	.long	0x53d
	.uleb128 0x2
	.byte	0x91
	.sleb128 40
	.uleb128 0xa
	.ascii "insere_ok\0"
	.byte	0x2
	.byte	0x44
	.long	0x5bc
	.secrel32	.LLST4
	.secrel32	.LVUS4
	.uleb128 0x1d
	.secrel32	.LLRL5
	.uleb128 0xa
	.ascii "nouvelle\0"
	.byte	0x1
	.byte	0x1b
	.long	0x542
	.secrel32	.LLST6
	.secrel32	.LVUS6
	.uleb128 0x3
	.quad	.LVL14
	.long	0xa5d
	.long	0x964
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
	.byte	0x4d
	.byte	0
	.uleb128 0x3
	.quad	.LVL20
	.long	0xa5d
	.long	0x988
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
	.byte	0x4f
	.byte	0
	.uleb128 0x3
	.quad	.LVL22
	.long	0xa6f
	.long	0x9ac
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
	.byte	0x4f
	.byte	0
	.uleb128 0x3
	.quad	.LVL25
	.long	0xa5d
	.long	0x9d1
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x9
	.byte	0x3
	.quad	.LC0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x2
	.byte	0x8
	.byte	0x24
	.byte	0
	.uleb128 0x3
	.quad	.LVL27
	.long	0xa6f
	.long	0x9f6
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x9
	.byte	0x3
	.quad	.LC0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x2
	.byte	0x8
	.byte	0x24
	.byte	0
	.uleb128 0x10
	.quad	.LVL30
	.long	0xa66
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x9
	.byte	0x3
	.quad	.LC0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x2
	.byte	0x8
	.byte	0x30
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x1e
	.ascii "journal_audit__initialiser\0"
	.byte	0x1
	.byte	0x6
	.byte	0x4
	.quad	.LFB6
	.quad	.LFE6-.LFB6
	.uleb128 0x1
	.byte	0x9c
	.long	0xa5d
	.uleb128 0x12
	.ascii "file\0"
	.byte	0x31
	.byte	0x1b
	.long	0x852
	.uleb128 0x1
	.byte	0x52
	.byte	0
	.uleb128 0xb
	.secrel32	.LASF4
	.secrel32	.LASF4
	.uleb128 0xb
	.secrel32	.LASF5
	.secrel32	.LASF5
	.uleb128 0xb
	.secrel32	.LASF6
	.secrel32	.LASF6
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
	.uleb128 0x28
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x1c
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x3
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
	.uleb128 0x4
	.uleb128 0x26
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x5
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
	.uleb128 0x5
	.byte	0
	.byte	0
	.uleb128 0x6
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
	.uleb128 0x7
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
	.uleb128 0x8
	.uleb128 0x4
	.byte	0x1
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3e
	.uleb128 0x21
	.sleb128 7
	.uleb128 0xb
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0x21
	.sleb128 9
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x9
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
	.uleb128 0xa
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0xb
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
	.uleb128 0xb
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
	.uleb128 0xc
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
	.uleb128 0xd
	.uleb128 0xd
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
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
	.uleb128 0xe
	.uleb128 0x24
	.byte	0
	.uleb128 0xb
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3e
	.uleb128 0xb
	.uleb128 0x3
	.uleb128 0x8
	.byte	0
	.byte	0
	.uleb128 0xf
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
	.uleb128 0x10
	.uleb128 0x48
	.byte	0x1
	.uleb128 0x7d
	.uleb128 0x1
	.uleb128 0x7f
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x11
	.uleb128 0x10
	.byte	0
	.uleb128 0xb
	.uleb128 0x21
	.sleb128 8
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x12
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
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x13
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
	.uleb128 0x14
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
	.uleb128 0x15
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
	.uleb128 0x16
	.uleb128 0x21
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x22
	.uleb128 0xb
	.uleb128 0x2f
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x17
	.uleb128 0x13
	.byte	0x1
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0xb
	.uleb128 0x5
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
	.uleb128 0x18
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
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x19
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
	.uleb128 0x1a
	.uleb128 0x26
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x34
	.uleb128 0x19
	.byte	0
	.byte	0
	.uleb128 0x1b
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
	.uleb128 0x1c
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
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x1d
	.uleb128 0xb
	.byte	0x1
	.uleb128 0x55
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0x1e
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
	.byte	0
	.section	.debug_loclists,"dr"
	.long	.Ldebug_loc3-.Ldebug_loc2
.Ldebug_loc2:
	.word	0x5
	.byte	0x8
	.byte	0
	.long	0
.Ldebug_loc0:
.LVUS7:
	.uleb128 0
	.uleb128 .LVU69
	.uleb128 .LVU69
	.uleb128 .LVU70
	.uleb128 .LVU70
	.uleb128 .LVU81
	.uleb128 .LVU81
	.uleb128 .LVU82
	.uleb128 .LVU82
	.uleb128 .LVU84
	.uleb128 .LVU84
	.uleb128 0
.LLST7:
	.byte	0x6
	.quad	.LVL31
	.byte	0x4
	.uleb128 .LVL31-.LVL31
	.uleb128 .LVL34-.LVL31
	.uleb128 0x1
	.byte	0x52
	.byte	0x4
	.uleb128 .LVL34-.LVL31
	.uleb128 .LVL35-.LVL31
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x52
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL35-.LVL31
	.uleb128 .LVL39-.LVL31
	.uleb128 0x1
	.byte	0x52
	.byte	0x4
	.uleb128 .LVL39-.LVL31
	.uleb128 .LVL40-.LVL31
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x52
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL40-.LVL31
	.uleb128 .LVL42-.LVL31
	.uleb128 0x1
	.byte	0x52
	.byte	0x4
	.uleb128 .LVL42-.LVL31
	.uleb128 .LFE8-.LVL31
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x52
	.byte	0x9f
	.byte	0
.LVUS8:
	.uleb128 0
	.uleb128 .LVU68
	.uleb128 .LVU68
	.uleb128 .LVU70
	.uleb128 .LVU70
	.uleb128 .LVU80
	.uleb128 .LVU80
	.uleb128 .LVU82
	.uleb128 .LVU82
	.uleb128 .LVU83
	.uleb128 .LVU83
	.uleb128 0
.LLST8:
	.byte	0x6
	.quad	.LVL31
	.byte	0x4
	.uleb128 .LVL31-.LVL31
	.uleb128 .LVL33-.LVL31
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL33-.LVL31
	.uleb128 .LVL35-.LVL31
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x51
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL35-.LVL31
	.uleb128 .LVL38-.LVL31
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL38-.LVL31
	.uleb128 .LVL40-.LVL31
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x51
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL40-.LVL31
	.uleb128 .LVL41-.LVL31
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL41-.LVL31
	.uleb128 .LFE8-.LVL31
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x51
	.byte	0x9f
	.byte	0
.LVUS9:
	.uleb128 .LVU76
	.uleb128 .LVU79
.LLST9:
	.byte	0x8
	.quad	.LVL36
	.uleb128 .LVL37-.LVL36
	.uleb128 0x2
	.byte	0x31
	.byte	0x9f
	.byte	0
.LVUS0:
	.uleb128 0
	.uleb128 .LVU37
	.uleb128 .LVU37
	.uleb128 .LVU38
	.uleb128 .LVU38
	.uleb128 .LVU48
	.uleb128 .LVU48
	.uleb128 .LVU49
	.uleb128 .LVU49
	.uleb128 .LVU50
	.uleb128 .LVU50
	.uleb128 .LVU51
	.uleb128 .LVU51
	.uleb128 .LVU53
	.uleb128 .LVU53
	.uleb128 .LVU54
	.uleb128 .LVU54
	.uleb128 .LVU55
	.uleb128 .LVU55
	.uleb128 .LVU56
	.uleb128 .LVU56
	.uleb128 .LVU58
	.uleb128 .LVU58
	.uleb128 0
.LLST0:
	.byte	0x6
	.quad	.LVL1
	.byte	0x4
	.uleb128 .LVL1-.LVL1
	.uleb128 .LVL13-.LVL1
	.uleb128 0x1
	.byte	0x52
	.byte	0x4
	.uleb128 .LVL13-.LVL1
	.uleb128 .LVL14-.LVL1
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x52
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL14-.LVL1
	.uleb128 .LVL19-.LVL1
	.uleb128 0x1
	.byte	0x52
	.byte	0x4
	.uleb128 .LVL19-.LVL1
	.uleb128 .LVL20-.LVL1
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x52
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL20-.LVL1
	.uleb128 .LVL21-.LVL1
	.uleb128 0x1
	.byte	0x52
	.byte	0x4
	.uleb128 .LVL21-.LVL1
	.uleb128 .LVL22-.LVL1
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x52
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL22-.LVL1
	.uleb128 .LVL24-.LVL1
	.uleb128 0x1
	.byte	0x52
	.byte	0x4
	.uleb128 .LVL24-.LVL1
	.uleb128 .LVL25-.LVL1
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x52
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL25-.LVL1
	.uleb128 .LVL26-.LVL1
	.uleb128 0x1
	.byte	0x52
	.byte	0x4
	.uleb128 .LVL26-.LVL1
	.uleb128 .LVL27-.LVL1
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x52
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL27-.LVL1
	.uleb128 .LVL29-.LVL1
	.uleb128 0x1
	.byte	0x52
	.byte	0x4
	.uleb128 .LVL29-.LVL1
	.uleb128 .LFE7-.LVL1
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x52
	.byte	0x9f
	.byte	0
.LVUS1:
	.uleb128 0
	.uleb128 .LVU14
	.uleb128 .LVU14
	.uleb128 .LVU34
	.uleb128 .LVU34
	.uleb128 .LVU35
	.uleb128 .LVU35
	.uleb128 .LVU36
	.uleb128 .LVU36
	.uleb128 .LVU38
	.uleb128 .LVU38
	.uleb128 .LVU41
	.uleb128 .LVU41
	.uleb128 .LVU46
	.uleb128 .LVU46
	.uleb128 .LVU47
	.uleb128 .LVU47
	.uleb128 .LVU51
	.uleb128 .LVU51
	.uleb128 .LVU52
	.uleb128 .LVU52
	.uleb128 0
.LLST1:
	.byte	0x6
	.quad	.LVL1
	.byte	0x4
	.uleb128 .LVL1-.LVL1
	.uleb128 .LVL2-.LVL1
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL2-.LVL1
	.uleb128 .LVL10-.LVL1
	.uleb128 0x1
	.byte	0x54
	.byte	0x4
	.uleb128 .LVL10-.LVL1
	.uleb128 .LVL11-.LVL1
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x51
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL11-.LVL1
	.uleb128 .LVL12-.LVL1
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL12-.LVL1
	.uleb128 .LVL14-.LVL1
	.uleb128 0x1
	.byte	0x54
	.byte	0x4
	.uleb128 .LVL14-.LVL1
	.uleb128 .LVL15-.LVL1
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL15-.LVL1
	.uleb128 .LVL17-.LVL1
	.uleb128 0x1
	.byte	0x54
	.byte	0x4
	.uleb128 .LVL17-.LVL1
	.uleb128 .LVL18-.LVL1
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL18-.LVL1
	.uleb128 .LVL22-.LVL1
	.uleb128 0x1
	.byte	0x54
	.byte	0x4
	.uleb128 .LVL22-.LVL1
	.uleb128 .LVL23-.LVL1
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL23-.LVL1
	.uleb128 .LFE7-.LVL1
	.uleb128 0x1
	.byte	0x54
	.byte	0
.LVUS2:
	.uleb128 0
	.uleb128 .LVU23
	.uleb128 .LVU23
	.uleb128 .LVU24
	.uleb128 .LVU24
	.uleb128 .LVU35
	.uleb128 .LVU35
	.uleb128 .LVU38
	.uleb128 .LVU38
	.uleb128 .LVU38
	.uleb128 .LVU38
	.uleb128 .LVU49
	.uleb128 .LVU49
	.uleb128 .LVU49
	.uleb128 .LVU49
	.uleb128 .LVU51
	.uleb128 .LVU51
	.uleb128 .LVU51
	.uleb128 .LVU51
	.uleb128 .LVU54
	.uleb128 .LVU54
	.uleb128 .LVU54
	.uleb128 .LVU54
	.uleb128 .LVU56
	.uleb128 .LVU56
	.uleb128 0
.LLST2:
	.byte	0x6
	.quad	.LVL1
	.byte	0x4
	.uleb128 .LVL1-.LVL1
	.uleb128 .LVL5-.LVL1
	.uleb128 0x1
	.byte	0x58
	.byte	0x4
	.uleb128 .LVL5-.LVL1
	.uleb128 .LVL6-.LVL1
	.uleb128 0x1
	.byte	0x53
	.byte	0x4
	.uleb128 .LVL6-.LVL1
	.uleb128 .LVL11-.LVL1
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x58
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL11-.LVL1
	.uleb128 .LVL14-1-.LVL1
	.uleb128 0x1
	.byte	0x58
	.byte	0x4
	.uleb128 .LVL14-1-.LVL1
	.uleb128 .LVL14-.LVL1
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x58
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL14-.LVL1
	.uleb128 .LVL20-1-.LVL1
	.uleb128 0x1
	.byte	0x58
	.byte	0x4
	.uleb128 .LVL20-1-.LVL1
	.uleb128 .LVL20-.LVL1
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x58
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL20-.LVL1
	.uleb128 .LVL22-1-.LVL1
	.uleb128 0x1
	.byte	0x58
	.byte	0x4
	.uleb128 .LVL22-1-.LVL1
	.uleb128 .LVL22-.LVL1
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x58
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL22-.LVL1
	.uleb128 .LVL25-1-.LVL1
	.uleb128 0x1
	.byte	0x58
	.byte	0x4
	.uleb128 .LVL25-1-.LVL1
	.uleb128 .LVL25-.LVL1
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x58
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL25-.LVL1
	.uleb128 .LVL27-1-.LVL1
	.uleb128 0x1
	.byte	0x58
	.byte	0x4
	.uleb128 .LVL27-1-.LVL1
	.uleb128 .LFE7-.LVL1
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x58
	.byte	0x9f
	.byte	0
.LVUS3:
	.uleb128 0
	.uleb128 .LVU22
	.uleb128 .LVU22
	.uleb128 .LVU35
	.uleb128 .LVU35
	.uleb128 .LVU38
	.uleb128 .LVU38
	.uleb128 .LVU38
	.uleb128 .LVU38
	.uleb128 .LVU49
	.uleb128 .LVU49
	.uleb128 .LVU49
	.uleb128 .LVU49
	.uleb128 .LVU51
	.uleb128 .LVU51
	.uleb128 .LVU51
	.uleb128 .LVU51
	.uleb128 .LVU54
	.uleb128 .LVU54
	.uleb128 .LVU54
	.uleb128 .LVU54
	.uleb128 .LVU56
	.uleb128 .LVU56
	.uleb128 0
.LLST3:
	.byte	0x6
	.quad	.LVL1
	.byte	0x4
	.uleb128 .LVL1-.LVL1
	.uleb128 .LVL4-.LVL1
	.uleb128 0x1
	.byte	0x59
	.byte	0x4
	.uleb128 .LVL4-.LVL1
	.uleb128 .LVL11-.LVL1
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x59
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL11-.LVL1
	.uleb128 .LVL14-1-.LVL1
	.uleb128 0x1
	.byte	0x59
	.byte	0x4
	.uleb128 .LVL14-1-.LVL1
	.uleb128 .LVL14-.LVL1
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x59
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL14-.LVL1
	.uleb128 .LVL20-1-.LVL1
	.uleb128 0x1
	.byte	0x59
	.byte	0x4
	.uleb128 .LVL20-1-.LVL1
	.uleb128 .LVL20-.LVL1
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x59
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL20-.LVL1
	.uleb128 .LVL22-1-.LVL1
	.uleb128 0x1
	.byte	0x59
	.byte	0x4
	.uleb128 .LVL22-1-.LVL1
	.uleb128 .LVL22-.LVL1
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x59
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL22-.LVL1
	.uleb128 .LVL25-1-.LVL1
	.uleb128 0x1
	.byte	0x59
	.byte	0x4
	.uleb128 .LVL25-1-.LVL1
	.uleb128 .LVL25-.LVL1
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x59
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL25-.LVL1
	.uleb128 .LVL27-1-.LVL1
	.uleb128 0x1
	.byte	0x59
	.byte	0x4
	.uleb128 .LVL27-1-.LVL1
	.uleb128 .LFE7-.LVL1
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x59
	.byte	0x9f
	.byte	0
.LVUS4:
	.uleb128 .LVU31
	.uleb128 .LVU32
	.uleb128 .LVU32
	.uleb128 .LVU35
	.uleb128 .LVU44
	.uleb128 .LVU46
.LLST4:
	.byte	0x6
	.quad	.LVL8
	.byte	0x4
	.uleb128 .LVL8-.LVL8
	.uleb128 .LVL9-.LVL8
	.uleb128 0x2
	.byte	0x31
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL9-.LVL8
	.uleb128 .LVL11-.LVL8
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL16-.LVL8
	.uleb128 .LVL17-.LVL8
	.uleb128 0x2
	.byte	0x30
	.byte	0x9f
	.byte	0
.LVUS6:
	.uleb128 .LVU26
	.uleb128 .LVU32
	.uleb128 .LVU56
	.uleb128 .LVU57
.LLST6:
	.byte	0x6
	.quad	.LVL7
	.byte	0x4
	.uleb128 .LVL7-.LVL7
	.uleb128 .LVL9-.LVL7
	.uleb128 0x6
	.byte	0x50
	.byte	0x93
	.uleb128 0x8
	.byte	0x51
	.byte	0x93
	.uleb128 0x8
	.byte	0x4
	.uleb128 .LVL27-.LVL7
	.uleb128 .LVL28-.LVL7
	.uleb128 0x6
	.byte	0x50
	.byte	0x93
	.uleb128 0x8
	.byte	0x51
	.byte	0x93
	.uleb128 0x8
	.byte	0
.Ldebug_loc3:
	.section	.debug_aranges,"dr"
	.long	0x4c
	.word	0x2
	.secrel32	.Ldebug_info0
	.byte	0x8
	.byte	0
	.word	0
	.word	0
	.quad	.LFB6
	.quad	.LFE6-.LFB6
	.quad	.LFB7
	.quad	.LFE7-.LFB7
	.quad	.LFB8
	.quad	.LFE8-.LFB8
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
.LLRL5:
	.byte	0x5
	.quad	.LBB5
	.byte	0x4
	.uleb128 .LBB5-.LBB5
	.uleb128 .LBE5-.LBB5
	.byte	0x4
	.uleb128 .LBB6-.LBB5
	.uleb128 .LBE6-.LBB5
	.byte	0
.LLRL10:
	.byte	0x7
	.quad	.LFB6
	.uleb128 .LFE6-.LFB6
	.byte	0x7
	.quad	.LFB7
	.uleb128 .LFE7-.LFB7
	.byte	0x7
	.quad	.LFB8
	.uleb128 .LFE8-.LFB8
	.byte	0
.Ldebug_ranges3:
	.section	.debug_line,"dr"
.Ldebug_line0:
	.section	.debug_str,"dr"
.LASF3:
	.ascii "commande\0"
.LASF2:
	.ascii "autorise\0"
.LASF4:
	.ascii "__gnat_rcheck_CE_Invalid_Data\0"
.LASF5:
	.ascii "__gnat_rcheck_CE_Range_Check\0"
.LASF6:
	.ascii "__gnat_rcheck_CE_Overflow_Check\0"
	.section	.debug_line_str,"dr"
.LASF0:
	.ascii "C:\\Users\\18199\\Documents\\School\\CEG4799\\Projet\\files\\lab3\\lab3\\src\\journal_audit.adb\0"
.LASF1:
	.ascii "C:\\Users\\18199\\Documents\\School\\CEG4799\\Projet\\files\\lab3\\lab3\\obj\\development\\gnatprove\\data_representation\0"
	.ident	"GCC: (GNU) 14.1.0"
	.def	__gnat_rcheck_CE_Invalid_Data;	.scl	2;	.type	32;	.endef
	.def	__gnat_rcheck_CE_Overflow_Check;	.scl	2;	.type	32;	.endef
	.def	__gnat_rcheck_CE_Range_Check;	.scl	2;	.type	32;	.endef
