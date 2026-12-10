	.file	"lab3.adb"
	.text
.Ltext0:
	.cfi_sections	.debug_frame
	.file 0 "C:/Users/18199/Documents/School/CEG4799/Projet/files/lab3/lab3/obj/development/gnatprove/data_representation" "C:/Users/18199/Documents/School/CEG4799/Projet/files/lab3/lab3/src/lab3.adb"
	.section .rdata,"dr"
.LC1:
	.ascii "lab3.adb"
	.space 1
	.align 8
.LC0:
	.long	1
	.long	11
	.section	.text$_ada_lab3,"x"
	.align 2
	.globl	_ada_lab3
	.def	_ada_lab3;	.scl	2;	.type	32;	.endef
	.seh_proc	_ada_lab3
_ada_lab3:
.LFB1:
	.file 1 "C:/Users/18199/Documents/School/CEG4799/Projet/files/lab3/lab3/src/lab3.adb"
	.loc 1 10 1 view -0
	.cfi_startproc
	pushq	%r13
	.seh_pushreg	%r13
	.cfi_def_cfa_offset 16
	.cfi_offset 13, -16
	pushq	%r12
	.seh_pushreg	%r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	pushq	%rbp
	.seh_pushreg	%rbp
	.cfi_def_cfa_offset 32
	.cfi_offset 6, -32
	pushq	%rdi
	.seh_pushreg	%rdi
	.cfi_def_cfa_offset 40
	.cfi_offset 5, -40
	pushq	%rsi
	.seh_pushreg	%rsi
	.cfi_def_cfa_offset 48
	.cfi_offset 4, -48
	pushq	%rbx
	.seh_pushreg	%rbx
	.cfi_def_cfa_offset 56
	.cfi_offset 3, -56
	movl	$5320, %eax
	call	___chkstk_ms
	subq	%rax, %rsp
	.seh_stackalloc	5320
	.cfi_def_cfa_offset 5376
	.seh_endprologue
	.loc 1 17 17 view .LVU1
	leaq	1152(%rsp), %rcx
	call	journal_audit__initialiser
.LVL0:
	.loc 1 18 16 view .LVU2
	leaq	128(%rsp), %rcx
	call	limite_debit__initialiser
.LVL1:
	.loc 1 20 8 view .LVU3
	movb	$3, 124(%rsp)
	movb	$1, 125(%rsp)
	movb	$1, 126(%rsp)
.LVL2:
.LBB2:
	.loc 1 25 8 view .LVU4
	movl	$1, %ebx
	jmp	.L6
.LVL3:
.L7:
.LBB3:
	.loc 1 36 10 discriminator 1 view .LVU5
	movl	$36, %edx
	leaq	.LC1(%rip), %rcx
	call	__gnat_rcheck_CE_Invalid_Data
.LVL4:
.L8:
.LBB4:
	.loc 1 38 43 discriminator 15 view .LVU6
	movl	$38, %edx
	leaq	.LC1(%rip), %rcx
	call	__gnat_rcheck_CE_Range_Check
.LVL5:
.L4:
.LBE4:
.LBE3:
	.loc 1 25 8 discriminator 2 view .LVU7
	addl	$1, %ebx
.LVL6:
.L6:
	.loc 1 25 8 is_stmt 0 discriminator 1 view .LVU8
	cmpl	$11, %ebx
	jg	.L1
.LBB7:
.LBB5:
	.loc 1 26 24 is_stmt 1 view .LVU9
	leaq	1152(%rsp), %rax
	movq	%rax, 40(%rsp)
	leaq	128(%rsp), %rax
	movq	%rax, 32(%rsp)
	leaq	124(%rsp), %r9
	movl	$100, %r8d
	movl	$1, %edx
	movl	$42, %ecx
	call	moniteur_securite__traiter_requete
.LVL7:
	.loc 1 26 24 is_stmt 0 view .LVU10
.LBE5:
	.loc 1 36 10 is_stmt 1 view .LVU11
	cmpb	$3, %al
	ja	.L7
	.loc 1 36 7 discriminator 2 view .LVU12
	cmpb	$1, %al
	jne	.L4
.LBB6:
	.loc 1 38 32 view .LVU13
	leaq	5296(%rsp), %r13
	leaq	.LC0(%rip), %rdi
	movq	%r13, 48(%rsp)
	movq	%rdi, 56(%rsp)
	leaq	48(%rsp), %rdx
	movl	%ebx, %ecx
	call	system__img_int__impl__image_integer
.LVL8:
	.loc 1 38 43 discriminator 1 view .LVU14
	testl	%eax, %eax
	movl	$0, %edx
	cmovns	%eax, %edx
	movl	%edx, %ebp
	leal	38(%rdx), %r12d
	movl	$1970365778, 64(%rsp)
	movl	$1702126965, 67(%rsp)
	leaq	71(%rsp), %rcx
	leal	7(%rdx), %r8d
	movl	$7, %eax
	cmpl	%eax, %r8d
	cmovl	%eax, %r8d
	movslq	%r8d, %r8
	subq	$7, %r8
	movq	%r13, %rdx
	call	memcpy
.LVL9:
	.loc 1 38 43 is_stmt 0 discriminator 13 view .LVU15
	addl	$8, %ebp
	movslq	%ebp, %rbp
	movabsq	$7306372918544790048, %rax
	movabsq	$8388356080507304480, %rdx
	movq	%rax, 63(%rsp,%rbp)
	movq	%rdx, 71(%rsp,%rbp)
	movabsq	$7309940536530462068, %rax
	movabsq	$2969082889082449777, %rdx
	movq	%rax, 78(%rsp,%rbp)
	movq	%rdx, 86(%rsp,%rbp)
	.loc 1 38 43 discriminator 14 view .LVU16
	cmpl	$49, %r12d
	jg	.L8
	.loc 1 37 21 is_stmt 1 view .LVU17
	leaq	64(%rsp), %rdx
	movl	$1, 5288(%rsp)
	movl	%r12d, 5292(%rsp)
	leaq	5288(%rsp), %rax
	xchgq	%rdx, %rax
	movq	%rax, 48(%rsp)
	movq	%rdx, 56(%rsp)
	leaq	48(%rsp), %rcx
	call	ada__text_io__put_line__2
.LVL10:
.LBE6:
	jmp	.L4
.LVL11:
.L1:
	.loc 1 37 21 is_stmt 0 view .LVU18
.LBE7:
.LBE2:
	.loc 1 41 5 is_stmt 1 view .LVU19
	nop
	addq	$5320, %rsp
	.cfi_def_cfa_offset 56
	popq	%rbx
	.cfi_restore 3
	.cfi_def_cfa_offset 48
.LVL12:
	.loc 1 41 5 is_stmt 0 view .LVU20
	popq	%rsi
	.cfi_restore 4
	.cfi_def_cfa_offset 40
	popq	%rdi
	.cfi_restore 5
	.cfi_def_cfa_offset 32
	popq	%rbp
	.cfi_restore 6
	.cfi_def_cfa_offset 24
	popq	%r12
	.cfi_restore 12
	.cfi_def_cfa_offset 16
	popq	%r13
	.cfi_restore 13
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE1:
	.seh_endproc
	.text
.Letext0:
	.file 2 "C:/Users/18199/Documents/School/CEG4799/Projet/files/lab3/lab3/src/journal_audit.ads"
	.file 3 "C:/Users/18199/Documents/School/CEG4799/Projet/files/lab3/lab3/src/politique_acces.ads"
	.file 4 "C:/Users/18199/Documents/School/CEG4799/Projet/files/lab3/lab3/src/limite_debit.ads"
	.file 5 "C:/Users/18199/Documents/School/CEG4799/Projet/files/lab3/lab3/src/moniteur_securite.ads"
	.file 6 "C:/Users/18199/AppData/Local/alire/cache/releases/gnatprove_14.1.1_0e4670a0/libexec/spark/lib/gcc/x86_64-w64-mingw32/14.1.0/adainclude/s-imagei.ads"
	.file 7 "C:/Users/18199/AppData/Local/alire/cache/releases/gnatprove_14.1.1_0e4670a0/libexec/spark/lib/gcc/x86_64-w64-mingw32/14.1.0/adainclude/a-textio.ads"
	.file 8 "<built-in>"
	.section	.debug_info,"dr"
.Ldebug_info0:
	.long	0xbda
	.word	0x5
	.byte	0x1
	.byte	0x8
	.secrel32	.Ldebug_abbrev0
	.uleb128 0x13
	.ascii "GNU Ada 14.1.0 -Og -gnatA -ffunction-sections -fdata-sections -g -gnatwa -gnatw.X -gnatVa -gnaty3 -gnatya -gnatyA -gnatyB -gnatyb -gnatyc -gnaty-d -gnatye -gnatyf -gnatyh -gnatyi -gnatyI -gnatyk -gnatyl -gnatym -gnatyn -gnatyO -gnatyp -gnatyr -gnatyS -gnatyt -gnatyu -gnatyx -gnatW8 -gnatR2js -gnatws -gnatec=C:\\Users\\18199\\AppData\\Local\\Temp\\GPR.17468\\GNAT-TEMP-000003.TMP -gnatem=C:\\Users\\18199\\AppData\\Local\\Temp\\GPR.17468\\GNAT-TEMP-000004.TMP -mtune=generic -march=x86-64\0"
	.byte	0xd
	.secrel32	.LASF0
	.secrel32	.LASF1
	.secrel32	.LLRL3
	.quad	0
	.secrel32	.Ldebug_line0
	.uleb128 0x8
	.sleb128 9223372036854775807
	.ascii "journal_audit__compteur_evenements\0"
	.long	0x234
	.uleb128 0x5
	.byte	0x8
	.ascii "journal_audit__Tcompteur_evenementsB\0"
	.uleb128 0x6
	.ascii "journal_audit__motif_decision\0"
	.byte	0x2
	.byte	0xe
	.long	0x324
	.uleb128 0x1
	.ascii "journal_audit__motif_autorise\0"
	.byte	0
	.uleb128 0x1
	.ascii "journal_audit__motif_refus_entree_invalide\0"
	.byte	0x1
	.uleb128 0x1
	.ascii "journal_audit__motif_refus_politique_rbac\0"
	.byte	0x2
	.uleb128 0x1
	.ascii "journal_audit__motif_refus_limite_debit\0"
	.byte	0x3
	.byte	0
	.uleb128 0x6
	.ascii "politique_acces__role_utilisateur\0"
	.byte	0x3
	.byte	0x6
	.long	0x3d0
	.uleb128 0x1
	.ascii "politique_acces__role_inconnu\0"
	.byte	0
	.uleb128 0x1
	.ascii "politique_acces__role_invite\0"
	.byte	0x1
	.uleb128 0x1
	.ascii "politique_acces__role_auditeur\0"
	.byte	0x2
	.uleb128 0x1
	.ascii "politique_acces__role_operateur\0"
	.byte	0x3
	.byte	0
	.uleb128 0x6
	.ascii "politique_acces__commande_type\0"
	.byte	0x3
	.byte	0xc
	.long	0x487
	.uleb128 0x1
	.ascii "politique_acces__cmd_inconnue\0"
	.byte	0
	.uleb128 0x1
	.ascii "politique_acces__cmd_lire_etat\0"
	.byte	0x1
	.uleb128 0x1
	.ascii "politique_acces__cmd_lire_journaux\0"
	.byte	0x2
	.uleb128 0x1
	.ascii "politique_acces__cmd_redemarrer_service\0"
	.byte	0x3
	.byte	0
	.uleb128 0x6
	.ascii "politique_acces__option_type\0"
	.byte	0x3
	.byte	0x12
	.long	0x52e
	.uleb128 0x1
	.ascii "politique_acces__opt_aucune\0"
	.byte	0
	.uleb128 0x1
	.ascii "politique_acces__opt_lecture_seule\0"
	.byte	0x1
	.uleb128 0x1
	.ascii "politique_acces__opt_verbeux\0"
	.byte	0x2
	.uleb128 0x1
	.ascii "politique_acces__opt_securise\0"
	.byte	0x3
	.byte	0
	.uleb128 0xe
	.ascii "journal_audit__entree_audit\0"
	.byte	0x2
	.byte	0x14
	.long	0x5b2
	.uleb128 0x3
	.ascii "numero_seq\0"
	.byte	0x2
	.byte	0x15
	.byte	0x7
	.long	0x202
	.byte	0
	.uleb128 0x3
	.ascii "autorise\0"
	.byte	0x2
	.byte	0x16
	.byte	0x7
	.long	0x5b2
	.byte	0x8
	.uleb128 0x3
	.ascii "motif\0"
	.byte	0x2
	.byte	0x17
	.byte	0x7
	.long	0x25b
	.byte	0x9
	.uleb128 0x3
	.ascii "role\0"
	.byte	0x2
	.byte	0x18
	.byte	0x7
	.long	0x324
	.byte	0xa
	.uleb128 0xf
	.secrel32	.LASF2
	.byte	0x2
	.byte	0x19
	.byte	0x7
	.long	0x3d0
	.byte	0xb
	.uleb128 0x3
	.ascii "option\0"
	.byte	0x2
	.byte	0x1a
	.byte	0x7
	.long	0x487
	.byte	0xc
	.byte	0
	.uleb128 0x9
	.byte	0x1
	.byte	0x2
	.ascii "boolean\0"
	.uleb128 0x9
	.byte	0x1
	.byte	0x7
	.ascii "journal_audit__index_circulaire\0"
	.uleb128 0xb
	.ascii "journal_audit__tableau_audit\0"
	.long	0x52e
	.long	0x60e
	.uleb128 0x14
	.long	0x5bd
	.byte	0
	.byte	0xff
	.byte	0
	.uleb128 0x8
	.sleb128 256
	.ascii "journal_audit__taille_file\0"
	.long	0x630
	.uleb128 0x5
	.byte	0x2
	.ascii "journal_audit__Ttaille_fileB\0"
	.uleb128 0x15
	.ascii "journal_audit__file_audit\0"
	.word	0x1020
	.byte	0x2
	.byte	0x27
	.byte	0x9
	.long	0x6fa
	.uleb128 0x3
	.ascii "tampon\0"
	.byte	0x2
	.byte	0x28
	.byte	0x7
	.long	0x5e0
	.byte	0
	.uleb128 0x4
	.ascii "tete\0"
	.byte	0x29
	.long	0x5bd
	.word	0x1000
	.uleb128 0x4
	.ascii "queue\0"
	.byte	0x2a
	.long	0x5bd
	.word	0x1001
	.uleb128 0x4
	.ascii "taille\0"
	.byte	0x2b
	.long	0x60e
	.word	0x1002
	.uleb128 0x4
	.ascii "total_consignes\0"
	.byte	0x2c
	.long	0x202
	.word	0x1008
	.uleb128 0x4
	.ascii "debordement_signale\0"
	.byte	0x2d
	.long	0x5b2
	.word	0x1010
	.uleb128 0x4
	.ascii "compteur_rejets\0"
	.byte	0x2e
	.long	0x202
	.word	0x1018
	.byte	0
	.uleb128 0x8
	.sleb128 9223372036854775807
	.ascii "limite_debit__temps_secondes\0"
	.long	0x726
	.uleb128 0x5
	.byte	0x8
	.ascii "limite_debit__Ttemps_secondesB\0"
	.uleb128 0x8
	.sleb128 10
	.ascii "limite_debit__compteur_debit\0"
	.long	0x76a
	.uleb128 0x5
	.byte	0x1
	.ascii "limite_debit__Tcompteur_debitB\0"
	.uleb128 0xe
	.ascii "limite_debit__etat_client\0"
	.byte	0x4
	.byte	0xd
	.long	0x7ef
	.uleb128 0x3
	.ascii "seconde_active\0"
	.byte	0x4
	.byte	0xe
	.byte	0x7
	.long	0x6fa
	.byte	0
	.uleb128 0x3
	.ascii "requetes_sec\0"
	.byte	0x4
	.byte	0xf
	.byte	0x7
	.long	0x747
	.byte	0x8
	.uleb128 0x3
	.ascii "initialise\0"
	.byte	0x4
	.byte	0x10
	.byte	0x7
	.long	0x5b2
	.byte	0x9
	.byte	0
	.uleb128 0x5
	.byte	0x1
	.ascii "limite_debit__Tid_clientB\0"
	.uleb128 0xb
	.ascii "limite_debit__table_clients\0"
	.long	0x78b
	.long	0x838
	.uleb128 0x10
	.long	0x7ef
	.sleb128 64
	.byte	0
	.uleb128 0x6
	.ascii "moniteur_securite__statut_traitement\0"
	.byte	0x5
	.byte	0xf
	.long	0x900
	.uleb128 0x1
	.ascii "moniteur_securite__refus_entree_invalide\0"
	.byte	0
	.uleb128 0x1
	.ascii "moniteur_securite__refus_limite_debit\0"
	.byte	0x1
	.uleb128 0x1
	.ascii "moniteur_securite__refus_politique_acces\0"
	.byte	0x2
	.uleb128 0x1
	.ascii "moniteur_securite__accepte\0"
	.byte	0x3
	.byte	0
	.uleb128 0x9
	.byte	0x4
	.byte	0x5
	.ascii "integer\0"
	.uleb128 0x16
	.ascii "lab3\0"
	.byte	0x1
	.byte	0xa
	.byte	0x1
	.ascii "_ada_lab3\0"
	.quad	.LFB1
	.quad	.LFE1-.LFB1
	.uleb128 0x1
	.byte	0x9c
	.long	0xb12
	.uleb128 0xc
	.ascii "audit\0"
	.byte	0xb
	.long	0x64f
	.uleb128 0x3
	.byte	0x91
	.sleb128 -4224
	.uleb128 0xc
	.ascii "clients\0"
	.byte	0xc
	.long	0x80b
	.uleb128 0x3
	.byte	0x91
	.sleb128 -5248
	.uleb128 0xc
	.ascii "req\0"
	.byte	0xd
	.long	0xb12
	.uleb128 0x3
	.byte	0x91
	.sleb128 -5252
	.uleb128 0x11
	.ascii "statut\0"
	.byte	0xe
	.byte	0x4
	.long	0x838
	.secrel32	.LLST0
	.secrel32	.LVUS0
	.uleb128 0x17
	.ascii "journal_ok\0"
	.byte	0x1
	.byte	0xf
	.byte	0x4
	.long	0x5b2
	.uleb128 0x18
	.quad	.LBB2
	.quad	.LBE2-.LBB2
	.long	0xae3
	.uleb128 0x11
	.ascii "i\0"
	.byte	0x19
	.byte	0x8
	.long	0x900
	.secrel32	.LLST1
	.secrel32	.LVUS1
	.uleb128 0x19
	.secrel32	.LLRL2
	.long	0xa87
	.uleb128 0xb
	.ascii "lab3__L_1__B3b__TS18bS\0"
	.long	0xb6a
	.long	0x9e3
	.uleb128 0x10
	.long	0x900
	.sleb128 49
	.byte	0
	.uleb128 0x1a
	.ascii "S18b\0"
	.long	0x9bc
	.uleb128 0x3
	.byte	0x91
	.sleb128 -5312
	.uleb128 0x7
	.quad	.LVL5
	.long	0xb77
	.long	0xa16
	.uleb128 0x2
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x9
	.byte	0x3
	.quad	.LC1
	.uleb128 0x2
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x2
	.byte	0x8
	.byte	0x26
	.byte	0
	.uleb128 0x7
	.quad	.LVL8
	.long	0xb80
	.long	0xa35
	.uleb128 0x2
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x73
	.sleb128 0
	.uleb128 0x2
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x3
	.byte	0x91
	.sleb128 -5328
	.byte	0
	.uleb128 0x7
	.quad	.LVL9
	.long	0xb8b
	.long	0xa71
	.uleb128 0x2
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x3
	.byte	0x91
	.sleb128 -5305
	.uleb128 0x2
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x2
	.byte	0x7d
	.sleb128 0
	.uleb128 0x2
	.uleb128 0x1
	.byte	0x58
	.uleb128 0x19
	.byte	0x76
	.sleb128 7
	.byte	0x37
	.byte	0x76
	.sleb128 7
	.byte	0x8
	.byte	0x20
	.byte	0x24
	.byte	0x4c
	.byte	0x4e
	.byte	0x24
	.byte	0x2a
	.byte	0x28
	.word	0x1
	.byte	0x16
	.byte	0x13
	.byte	0x8
	.byte	0x20
	.byte	0x24
	.byte	0x8
	.byte	0x20
	.byte	0x26
	.byte	0x37
	.byte	0x1c
	.byte	0
	.uleb128 0xd
	.quad	.LVL10
	.long	0xba6
	.uleb128 0x2
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x3
	.byte	0x91
	.sleb128 -5328
	.byte	0
	.byte	0
	.uleb128 0x7
	.quad	.LVL4
	.long	0xbb3
	.long	0xaac
	.uleb128 0x2
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x9
	.byte	0x3
	.quad	.LC1
	.uleb128 0x2
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x2
	.byte	0x8
	.byte	0x24
	.byte	0
	.uleb128 0xd
	.quad	.LVL7
	.long	0xbbc
	.uleb128 0x2
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x8
	.byte	0x2a
	.uleb128 0x2
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x1
	.byte	0x31
	.uleb128 0x2
	.uleb128 0x1
	.byte	0x58
	.uleb128 0x2
	.byte	0x8
	.byte	0x64
	.uleb128 0x2
	.uleb128 0x1
	.byte	0x59
	.uleb128 0x3
	.byte	0x91
	.sleb128 -5252
	.uleb128 0x2
	.uleb128 0x2
	.byte	0x77
	.sleb128 32
	.uleb128 0x3
	.byte	0x91
	.sleb128 -5248
	.uleb128 0x2
	.uleb128 0x2
	.byte	0x77
	.sleb128 40
	.uleb128 0x3
	.byte	0x91
	.sleb128 -4224
	.byte	0
	.byte	0
	.uleb128 0x7
	.quad	.LVL0
	.long	0xbc7
	.long	0xafc
	.uleb128 0x2
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x3
	.byte	0x91
	.sleb128 -4224
	.byte	0
	.uleb128 0xd
	.quad	.LVL1
	.long	0xbd2
	.uleb128 0x2
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x3
	.byte	0x91
	.sleb128 -5248
	.byte	0
	.byte	0
	.uleb128 0x1b
	.ascii "politique_acces__requete_controle\0"
	.byte	0x4
	.byte	0x4
	.byte	0x3
	.byte	0x18
	.byte	0x9
	.long	0xb6a
	.uleb128 0x3
	.ascii "role\0"
	.byte	0x3
	.byte	0x18
	.byte	0x9
	.long	0x324
	.byte	0
	.uleb128 0xf
	.secrel32	.LASF2
	.byte	0x3
	.byte	0x18
	.byte	0x9
	.long	0x3d0
	.byte	0x1
	.uleb128 0x3
	.ascii "option\0"
	.byte	0x3
	.byte	0x18
	.byte	0x9
	.long	0x487
	.byte	0x2
	.byte	0
	.uleb128 0x9
	.byte	0x1
	.byte	0x8
	.ascii "character\0"
	.uleb128 0x12
	.secrel32	.LASF5
	.secrel32	.LASF5
	.uleb128 0xa
	.secrel32	.LASF3
	.secrel32	.LASF3
	.byte	0x6
	.byte	0x44
	.uleb128 0x1c
	.ascii "memcpy\0"
	.ascii "__builtin_memcpy\0"
	.byte	0x8
	.byte	0
	.uleb128 0x1d
	.secrel32	.LASF4
	.secrel32	.LASF4
	.byte	0x7
	.word	0x235
	.byte	0xe
	.uleb128 0x12
	.secrel32	.LASF6
	.secrel32	.LASF6
	.uleb128 0xa
	.secrel32	.LASF7
	.secrel32	.LASF7
	.byte	0x5
	.byte	0x15
	.uleb128 0xa
	.secrel32	.LASF8
	.secrel32	.LASF8
	.byte	0x2
	.byte	0x31
	.uleb128 0xa
	.secrel32	.LASF9
	.secrel32	.LASF9
	.byte	0x4
	.byte	0x15
	.byte	0
	.section	.debug_abbrev,"dr"
.Ldebug_abbrev0:
	.uleb128 0x1
	.uleb128 0x28
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x1c
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x2
	.uleb128 0x49
	.byte	0
	.uleb128 0x2
	.uleb128 0x18
	.uleb128 0x7e
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x3
	.uleb128 0xd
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
	.uleb128 0x38
	.uleb128 0xb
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
	.uleb128 0x5
	.byte	0
	.byte	0
	.uleb128 0x5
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
	.uleb128 0x6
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
	.uleb128 0x7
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
	.uleb128 0x8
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
	.uleb128 0x9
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
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0x21
	.sleb128 14
	.byte	0
	.byte	0
	.uleb128 0xb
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
	.uleb128 0xc
	.uleb128 0x34
	.byte	0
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
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0xd
	.uleb128 0x48
	.byte	0x1
	.uleb128 0x7d
	.uleb128 0x1
	.uleb128 0x7f
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xe
	.uleb128 0x13
	.byte	0x1
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0xb
	.uleb128 0x21
	.sleb128 16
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
	.uleb128 0xf
	.uleb128 0xd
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
	.uleb128 0x38
	.uleb128 0xb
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
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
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
	.uleb128 0x12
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
	.uleb128 0x15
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
	.uleb128 0x16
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
	.uleb128 0x17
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
	.byte	0
	.byte	0
	.uleb128 0x18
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
	.uleb128 0x19
	.uleb128 0xb
	.byte	0x1
	.uleb128 0x55
	.uleb128 0x17
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x1a
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x34
	.uleb128 0x19
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x1b
	.uleb128 0x13
	.byte	0x1
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x88
	.uleb128 0xb
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x34
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x1c
	.uleb128 0x2e
	.byte	0
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3c
	.uleb128 0x19
	.uleb128 0x6e
	.uleb128 0x8
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x1d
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
	.uleb128 .LVU5
	.uleb128 .LVU6
	.uleb128 .LVU10
	.uleb128 .LVU14
.LLST0:
	.byte	0x6
	.quad	.LVL3
	.byte	0x4
	.uleb128 .LVL3-.LVL3
	.uleb128 .LVL4-1-.LVL3
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL7-.LVL3
	.uleb128 .LVL8-1-.LVL3
	.uleb128 0x1
	.byte	0x50
	.byte	0
.LVUS1:
	.uleb128 .LVU4
	.uleb128 .LVU5
	.uleb128 .LVU5
	.uleb128 .LVU20
.LLST1:
	.byte	0x6
	.quad	.LVL2
	.byte	0x4
	.uleb128 .LVL2-.LVL2
	.uleb128 .LVL3-.LVL2
	.uleb128 0x2
	.byte	0x31
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL3-.LVL2
	.uleb128 .LVL12-.LVL2
	.uleb128 0x1
	.byte	0x53
	.byte	0
.Ldebug_loc3:
	.section	.debug_aranges,"dr"
	.long	0x2c
	.word	0x2
	.secrel32	.Ldebug_info0
	.byte	0x8
	.byte	0
	.word	0
	.word	0
	.quad	.LFB1
	.quad	.LFE1-.LFB1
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
.LLRL2:
	.byte	0x5
	.quad	.LBB4
	.byte	0x4
	.uleb128 .LBB4-.LBB4
	.uleb128 .LBE4-.LBB4
	.byte	0x4
	.uleb128 .LBB6-.LBB4
	.uleb128 .LBE6-.LBB4
	.byte	0
.LLRL3:
	.byte	0x7
	.quad	.LFB1
	.uleb128 .LFE1-.LFB1
	.byte	0
.Ldebug_ranges3:
	.section	.debug_line,"dr"
.Ldebug_line0:
	.section	.debug_str,"dr"
.LASF2:
	.ascii "commande\0"
.LASF4:
	.ascii "ada__text_io__put_line__2\0"
.LASF9:
	.ascii "limite_debit__initialiser\0"
.LASF8:
	.ascii "journal_audit__initialiser\0"
.LASF6:
	.ascii "__gnat_rcheck_CE_Invalid_Data\0"
.LASF7:
	.ascii "moniteur_securite__traiter_requete\0"
.LASF5:
	.ascii "__gnat_rcheck_CE_Range_Check\0"
.LASF3:
	.ascii "system__img_int__impl__image_integer\0"
	.section	.debug_line_str,"dr"
.LASF0:
	.ascii "C:\\Users\\18199\\Documents\\School\\CEG4799\\Projet\\files\\lab3\\lab3\\src\\lab3.adb\0"
.LASF1:
	.ascii "C:\\Users\\18199\\Documents\\School\\CEG4799\\Projet\\files\\lab3\\lab3\\obj\\development\\gnatprove\\data_representation\0"
	.ident	"GCC: (GNU) 14.1.0"
	.def	journal_audit__initialiser;	.scl	2;	.type	32;	.endef
	.def	limite_debit__initialiser;	.scl	2;	.type	32;	.endef
	.def	__gnat_rcheck_CE_Invalid_Data;	.scl	2;	.type	32;	.endef
	.def	__gnat_rcheck_CE_Range_Check;	.scl	2;	.type	32;	.endef
	.def	moniteur_securite__traiter_requete;	.scl	2;	.type	32;	.endef
	.def	system__img_int__impl__image_integer;	.scl	2;	.type	32;	.endef
	.def	memcpy;	.scl	2;	.type	32;	.endef
	.def	ada__text_io__put_line__2;	.scl	2;	.type	32;	.endef
