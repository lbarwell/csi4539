	.file	"test_deux_instances.adb"
	.text
.Ltext0:
	.cfi_sections	.debug_frame
	.file 0 "C:/Users/18199/Documents/School/CEG4799/Projet/files/lab3/lab3/obj/development/gnatprove/data_representation" "C:/Users/18199/Documents/School/CEG4799/Projet/files/lab3/lab3/src/test_deux_instances.adb"
	.section .rdata,"dr"
.LC0:
	.ascii "test_deux_instances.adb"
	.space 1
	.section	.text$_ada_test_deux_instances,"x"
	.align 2
	.globl	_ada_test_deux_instances
	.def	_ada_test_deux_instances;	.scl	2;	.type	32;	.endef
	.seh_proc	_ada_test_deux_instances
_ada_test_deux_instances:
.LFB1:
	.file 1 "C:/Users/18199/Documents/School/CEG4799/Projet/files/lab3/lab3/src/test_deux_instances.adb"
	.loc 1 9 1 view -0
	.cfi_startproc
	pushq	%rbp
	.seh_pushreg	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	pushq	%r12
	.seh_pushreg	%r12
	.cfi_def_cfa_offset 24
	.cfi_offset 12, -24
	pushq	%rdi
	.seh_pushreg	%rdi
	.cfi_def_cfa_offset 32
	.cfi_offset 5, -32
	pushq	%rsi
	.seh_pushreg	%rsi
	.cfi_def_cfa_offset 40
	.cfi_offset 4, -40
	pushq	%rbx
	.seh_pushreg	%rbx
	.cfi_def_cfa_offset 48
	.cfi_offset 3, -48
	movl	$10432, %eax
	call	___chkstk_ms
	subq	%rax, %rsp
	.seh_stackalloc	10432
	.cfi_def_cfa_offset 10480
	leaq	128(%rsp), %rbp
	.seh_setframe	%rbp, 128
	.cfi_def_cfa 6, 10352
	.seh_endprologue
.LVL0:
	.loc 1 10 4 view .LVU1
	movb	$0, 5120(%rbp)
.LVL1:
	.loc 1 10 4 is_stmt 0 discriminator 1 view .LVU2
	movb	$0, -48(%rbp)
.LVL2:
	.loc 1 15 16 is_stmt 1 view .LVU3
	leaq	5120(%rbp), %rbx
	movq	%rbx, %rcx
	call	composant_m6__initialiser
.LVL3:
	.loc 1 16 16 view .LVU4
	leaq	-48(%rbp), %rsi
	movq	%rsi, %rcx
	call	composant_m6__initialiser
.LVL4:
	.loc 1 18 10 view .LVU5
	movb	$3, -52(%rbp)
	movb	$1, -51(%rbp)
	movb	$1, -50(%rbp)
	.loc 1 22 10 view .LVU6
	movb	$1, -56(%rbp)
	movb	$3, -55(%rbp)
	movb	$3, -54(%rbp)
.LBB10:
	.loc 1 27 16 view .LVU7
	leaq	-52(%rbp), %rax
	movq	%rax, 32(%rsp)
	movl	$10, %r9d
	movl	$1, %r8d
	movl	$42, %edx
	movq	%rbx, %rcx
	call	composant_m6__traiter
.LVL5:
	movq	%rax, %rbx
.LVL6:
	.loc 1 27 16 is_stmt 0 view .LVU8
.LBE10:
.LBB11:
	.loc 1 37 16 is_stmt 1 view .LVU9
	leaq	-56(%rbp), %rax
	movq	%rax, 32(%rsp)
	movl	$10, %r9d
	movl	$1, %r8d
	movl	$42, %edx
	movq	%rsi, %rcx
	call	composant_m6__traiter
.LVL7:
	movq	%rax, %rsi
.LVL8:
	.loc 1 37 16 is_stmt 0 view .LVU10
.LBE11:
.LBB12:
	.loc 1 46 15 is_stmt 1 view .LVU11
	movq	%rsp, %rdi
	.loc 1 46 51 discriminator 1 view .LVU12
	cmpb	$3, %bl
	ja	.L4
	.loc 1 46 56 discriminator 2 view .LVU13
	movq	.refptr.composant_m6__statut_decisionN(%rip), %rax
	movzbl	%bl, %edx
	movzbl	(%rax,%rdx), %edx
	movzbl	%bl, %ebx
	.loc 1 46 56 is_stmt 0 discriminator 5 view .LVU14
	addl	$1, %ebx
.LVL9:
	.loc 1 46 56 discriminator 5 view .LVU15
	movslq	%ebx, %rbx
	.loc 1 46 56 discriminator 7 view .LVU16
	movsbl	(%rax,%rbx), %ebx
.LVL10:
	.loc 1 46 56 discriminator 5 view .LVU17
	movsbl	%dl, %eax
	.loc 1 46 56 discriminator 19 view .LVU18
	subl	%eax, %ebx
	.loc 1 46 49 is_stmt 1 discriminator 19 view .LVU19
	movl	$0, %eax
	cmovs	%eax, %ebx
	addl	$20, %ebx
.LVL11:
	.loc 1 46 49 is_stmt 0 discriminator 19 view .LVU20
	movslq	%ebx, %rax
.LVL12:
	.loc 1 46 49 discriminator 19 view .LVU21
	addq	$15, %rax
.LVL13:
	.loc 1 46 49 discriminator 19 view .LVU22
	andq	$-16, %rax
.LVL14:
	.loc 1 46 49 discriminator 19 view .LVU23
	call	___chkstk_ms
	subq	%rax, %rsp
	leaq	48(%rsp), %r12
.LVL15:
	.loc 1 46 49 discriminator 1 view .LVU24
	movabsq	$7305804385369681481, %r10
	movabsq	$8463496752511598880, %r11
	movq	%r10, 48(%rsp)
	movq	%r11, 56(%rsp)
	movl	$540680308, 64(%rsp)
	.loc 1 46 49 discriminator 21 view .LVU25
	leaq	68(%rsp), %rcx
	movl	$20, %eax
	cmpl	%eax, %ebx
	cmovge	%ebx, %eax
	cltq
	movsbq	%dl, %rdx
	movq	.refptr.composant_m6__statut_decisionS(%rip), %r8
	leaq	-1(%r8,%rdx), %rdx
	leaq	-20(%rax), %r8
	call	memcpy
.LVL16:
	.loc 1 46 15 is_stmt 1 discriminator 1 view .LVU26
	movl	$1, 10288(%rbp)
	movl	%ebx, 10292(%rbp)
	leaq	10288(%rbp), %rax
	movq	%r12, -80(%rbp)
	movq	%rax, -72(%rbp)
	leaq	-80(%rbp), %rcx
	call	ada__text_io__put_line__2
.LVL17:
	.loc 1 46 0 discriminator 23 view .LVU27
	movq	%rdi, %rsp
.LBE12:
.LBB13:
	.loc 1 47 51 discriminator 1 view .LVU28
	cmpb	$3, %sil
	ja	.L5
	.loc 1 47 56 discriminator 2 view .LVU29
	movq	.refptr.composant_m6__statut_decisionN(%rip), %rax
	movzbl	%sil, %edx
	movzbl	(%rax,%rdx), %edx
	movzbl	%sil, %esi
	.loc 1 47 56 is_stmt 0 discriminator 5 view .LVU30
	addl	$1, %esi
.LVL18:
	.loc 1 47 56 discriminator 5 view .LVU31
	movslq	%esi, %rsi
	.loc 1 47 56 discriminator 7 view .LVU32
	movsbl	(%rax,%rsi), %ebx
.LVL19:
	.loc 1 47 56 discriminator 5 view .LVU33
	movsbl	%dl, %eax
	.loc 1 47 56 discriminator 19 view .LVU34
	subl	%eax, %ebx
	.loc 1 47 49 is_stmt 1 discriminator 19 view .LVU35
	movl	$0, %eax
	cmovs	%eax, %ebx
	addl	$20, %ebx
.LVL20:
	.loc 1 47 49 is_stmt 0 discriminator 19 view .LVU36
	movslq	%ebx, %rax
.LVL21:
	.loc 1 47 49 discriminator 19 view .LVU37
	addq	$15, %rax
.LVL22:
	.loc 1 47 49 discriminator 19 view .LVU38
	andq	$-16, %rax
.LVL23:
	.loc 1 47 49 discriminator 19 view .LVU39
	call	___chkstk_ms
	subq	%rax, %rsp
	leaq	48(%rsp), %rsi
.LVL24:
	.loc 1 47 49 discriminator 1 view .LVU40
	movabsq	$7305804385369681481, %r10
	movabsq	$8463496752511599136, %r11
	movq	%r10, 48(%rsp)
	movq	%r11, 56(%rsp)
	movl	$540680308, 64(%rsp)
	.loc 1 47 49 discriminator 21 view .LVU41
	leaq	68(%rsp), %rcx
	movl	$20, %eax
	cmpl	%eax, %ebx
	cmovge	%ebx, %eax
	cltq
	movsbq	%dl, %rdx
	movq	.refptr.composant_m6__statut_decisionS(%rip), %r8
	leaq	-1(%r8,%rdx), %rdx
	leaq	-20(%rax), %r8
	call	memcpy
.LVL25:
	.loc 1 47 15 is_stmt 1 discriminator 1 view .LVU42
	movl	$1, 10296(%rbp)
	movl	%ebx, 10300(%rbp)
	leaq	10296(%rbp), %rax
	movq	%rsi, -80(%rbp)
	movq	%rax, -72(%rbp)
	leaq	-80(%rbp), %rcx
	call	ada__text_io__put_line__2
.LVL26:
.LBE13:
	.loc 1 48 5 view .LVU43
	nop
	leaq	10304(%rbp), %rsp
	popq	%rbx
	.cfi_remember_state
	.cfi_restore 3
.LVL27:
	.loc 1 48 5 is_stmt 0 view .LVU44
	popq	%rsi
	.cfi_restore 4
.LVL28:
	.loc 1 48 5 view .LVU45
	popq	%rdi
	.cfi_restore 5
	.loc 1 48 5 view .LVU46
	popq	%r12
	.cfi_restore 12
.LVL29:
	.loc 1 48 5 view .LVU47
	popq	%rbp
	.cfi_restore 6
	.cfi_def_cfa 7, 10472
	ret
.LVL30:
.L4:
	.cfi_restore_state
.LBB14:
	.loc 1 46 51 is_stmt 1 discriminator 1 view .LVU48
	movl	$46, %edx
	leaq	.LC0(%rip), %rcx
	call	__gnat_rcheck_CE_Invalid_Data
.LVL31:
.L5:
	.loc 1 46 51 is_stmt 0 discriminator 1 view .LVU49
.LBE14:
.LBB15:
	.loc 1 47 51 is_stmt 1 discriminator 1 view .LVU50
	movl	$47, %edx
	leaq	.LC0(%rip), %rcx
	call	__gnat_rcheck_CE_Invalid_Data
	nop
.LVL32:
.LBE15:
	.cfi_endproc
.LFE1:
	.seh_endproc
	.text
.Letext0:
	.file 2 "C:/Users/18199/Documents/School/CEG4799/Projet/files/lab3/lab3/src/limite_debit.ads"
	.file 3 "C:/Users/18199/Documents/School/CEG4799/Projet/files/lab3/lab3/src/journal_audit.ads"
	.file 4 "C:/Users/18199/Documents/School/CEG4799/Projet/files/lab3/lab3/src/politique_acces.ads"
	.file 5 "C:/Users/18199/Documents/School/CEG4799/Projet/files/lab3/lab3/src/composant_m6.ads"
	.file 6 "C:/Users/18199/AppData/Local/alire/cache/releases/gnatprove_14.1.1_0e4670a0/libexec/spark/lib/gcc/x86_64-w64-mingw32/14.1.0/adainclude/a-textio.ads"
	.file 7 "<built-in>"
	.section	.debug_info,"dr"
.Ldebug_info0:
	.long	0xd38
	.word	0x5
	.byte	0x1
	.byte	0x8
	.secrel32	.Ldebug_abbrev0
	.uleb128 0x16
	.ascii "GNU Ada 14.1.0 -Og -gnatA -ffunction-sections -fdata-sections -g -gnatwa -gnatw.X -gnatVa -gnaty3 -gnatya -gnatyA -gnatyB -gnatyb -gnatyc -gnaty-d -gnatye -gnatyf -gnatyh -gnatyi -gnatyI -gnatyk -gnatyl -gnatym -gnatyn -gnatyO -gnatyp -gnatyr -gnatyS -gnatyt -gnatyu -gnatyx -gnatW8 -gnatR2js -gnatws -gnatec=C:\\Users\\18199\\AppData\\Local\\Temp\\GPR.17468\\GNAT-TEMP-000003.TMP -gnatem=C:\\Users\\18199\\AppData\\Local\\Temp\\GPR.17468\\GNAT-TEMP-000004.TMP -mtune=generic -march=x86-64\0"
	.byte	0xd
	.secrel32	.LASF0
	.secrel32	.LASF1
	.secrel32	.LLRL8
	.quad	0
	.secrel32	.Ldebug_line0
	.uleb128 0x8
	.sleb128 9223372036854775807
	.ascii "limite_debit__temps_secondes\0"
	.long	0x22e
	.uleb128 0x6
	.byte	0x8
	.ascii "limite_debit__Ttemps_secondesB\0"
	.uleb128 0x8
	.sleb128 10
	.ascii "limite_debit__compteur_debit\0"
	.long	0x272
	.uleb128 0x6
	.byte	0x1
	.ascii "limite_debit__Tcompteur_debitB\0"
	.uleb128 0xf
	.ascii "limite_debit__etat_client\0"
	.byte	0x2
	.byte	0xd
	.long	0x2f0
	.uleb128 0x3
	.ascii "seconde_active\0"
	.byte	0x2
	.byte	0xe
	.byte	0x7
	.long	0x202
	.byte	0
	.uleb128 0x3
	.ascii "requetes_sec\0"
	.byte	0x2
	.byte	0xf
	.byte	0x7
	.long	0x24f
	.byte	0x8
	.uleb128 0x9
	.secrel32	.LASF2
	.byte	0x2
	.byte	0x10
	.byte	0x7
	.long	0x2f0
	.byte	0x9
	.byte	0
	.uleb128 0xa
	.byte	0x1
	.byte	0x2
	.ascii "boolean\0"
	.uleb128 0x6
	.byte	0x1
	.ascii "limite_debit__Tid_clientB\0"
	.uleb128 0xb
	.ascii "limite_debit__table_clients\0"
	.long	0x293
	.long	0x344
	.uleb128 0x17
	.long	0x2fb
	.sleb128 64
	.byte	0
	.uleb128 0x8
	.sleb128 9223372036854775807
	.ascii "journal_audit__compteur_evenements\0"
	.long	0x376
	.uleb128 0x6
	.byte	0x8
	.ascii "journal_audit__Tcompteur_evenementsB\0"
	.uleb128 0x7
	.ascii "journal_audit__motif_decision\0"
	.byte	0x3
	.byte	0xe
	.long	0x466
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
	.uleb128 0x7
	.ascii "politique_acces__role_utilisateur\0"
	.byte	0x4
	.byte	0x6
	.long	0x512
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
	.uleb128 0x7
	.ascii "politique_acces__commande_type\0"
	.byte	0x4
	.byte	0xc
	.long	0x5c9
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
	.uleb128 0x7
	.ascii "politique_acces__option_type\0"
	.byte	0x4
	.byte	0x12
	.long	0x670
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
	.uleb128 0xf
	.ascii "journal_audit__entree_audit\0"
	.byte	0x3
	.byte	0x14
	.long	0x6f4
	.uleb128 0x3
	.ascii "numero_seq\0"
	.byte	0x3
	.byte	0x15
	.byte	0x7
	.long	0x344
	.byte	0
	.uleb128 0x3
	.ascii "autorise\0"
	.byte	0x3
	.byte	0x16
	.byte	0x7
	.long	0x2f0
	.byte	0x8
	.uleb128 0x3
	.ascii "motif\0"
	.byte	0x3
	.byte	0x17
	.byte	0x7
	.long	0x39d
	.byte	0x9
	.uleb128 0x3
	.ascii "role\0"
	.byte	0x3
	.byte	0x18
	.byte	0x7
	.long	0x466
	.byte	0xa
	.uleb128 0x9
	.secrel32	.LASF3
	.byte	0x3
	.byte	0x19
	.byte	0x7
	.long	0x512
	.byte	0xb
	.uleb128 0x3
	.ascii "option\0"
	.byte	0x3
	.byte	0x1a
	.byte	0x7
	.long	0x5c9
	.byte	0xc
	.byte	0
	.uleb128 0xa
	.byte	0x1
	.byte	0x7
	.ascii "journal_audit__index_circulaire\0"
	.uleb128 0xb
	.ascii "journal_audit__tableau_audit\0"
	.long	0x670
	.long	0x745
	.uleb128 0x18
	.long	0x6f4
	.byte	0
	.byte	0xff
	.byte	0
	.uleb128 0x8
	.sleb128 256
	.ascii "journal_audit__taille_file\0"
	.long	0x767
	.uleb128 0x6
	.byte	0x2
	.ascii "journal_audit__Ttaille_fileB\0"
	.uleb128 0x10
	.ascii "journal_audit__file_audit\0"
	.word	0x1020
	.byte	0x3
	.byte	0x27
	.long	0x836
	.uleb128 0x3
	.ascii "tampon\0"
	.byte	0x3
	.byte	0x28
	.byte	0x7
	.long	0x717
	.byte	0
	.uleb128 0x4
	.ascii "tete\0"
	.byte	0x3
	.byte	0x29
	.long	0x6f4
	.word	0x1000
	.uleb128 0x4
	.ascii "queue\0"
	.byte	0x3
	.byte	0x2a
	.long	0x6f4
	.word	0x1001
	.uleb128 0x4
	.ascii "taille\0"
	.byte	0x3
	.byte	0x2b
	.long	0x745
	.word	0x1002
	.uleb128 0x4
	.ascii "total_consignes\0"
	.byte	0x3
	.byte	0x2c
	.long	0x344
	.word	0x1008
	.uleb128 0x4
	.ascii "debordement_signale\0"
	.byte	0x3
	.byte	0x2d
	.long	0x2f0
	.word	0x1010
	.uleb128 0x4
	.ascii "compteur_rejets\0"
	.byte	0x3
	.byte	0x2e
	.long	0x344
	.word	0x1018
	.byte	0
	.uleb128 0x10
	.ascii "composant_m6__contexte_moniteur\0"
	.word	0x1428
	.byte	0x5
	.byte	0x48
	.long	0x88d
	.uleb128 0x9
	.secrel32	.LASF2
	.byte	0x5
	.byte	0x49
	.byte	0x7
	.long	0x2f0
	.byte	0
	.uleb128 0x3
	.ascii "clients\0"
	.byte	0x5
	.byte	0x4a
	.byte	0x7
	.long	0x317
	.byte	0x8
	.uleb128 0x4
	.ascii "audit\0"
	.byte	0x5
	.byte	0x4b
	.long	0x786
	.word	0x408
	.byte	0
	.uleb128 0x7
	.ascii "composant_m6__statut_decision\0"
	.byte	0x5
	.byte	0x10
	.long	0x939
	.uleb128 0x2
	.ascii "composant_m6__refus_entree_invalide\0"
	.byte	0
	.uleb128 0x2
	.ascii "composant_m6__refus_limite_debit\0"
	.byte	0x1
	.uleb128 0x2
	.ascii "composant_m6__refus_politique_rbac\0"
	.byte	0x2
	.uleb128 0x2
	.ascii "composant_m6__accepte\0"
	.byte	0x3
	.byte	0
	.uleb128 0x19
	.ascii "test_deux_instances\0"
	.byte	0x1
	.byte	0x9
	.byte	0x1
	.ascii "_ada_test_deux_instances\0"
	.quad	.LFB1
	.quad	.LFE1-.LFB1
	.uleb128 0x1
	.byte	0x9c
	.long	0xc86
	.uleb128 0xc
	.ascii "ctx_a\0"
	.byte	0xa
	.byte	0x4
	.long	0x836
	.uleb128 0x3
	.byte	0x91
	.sleb128 -5232
	.uleb128 0xc
	.ascii "ctx_b\0"
	.byte	0xa
	.byte	0xb
	.long	0x836
	.uleb128 0x4
	.byte	0x91
	.sleb128 -10400
	.uleb128 0xc
	.ascii "req_a\0"
	.byte	0xb
	.byte	0x4
	.long	0xc86
	.uleb128 0x4
	.byte	0x91
	.sleb128 -10404
	.uleb128 0xc
	.ascii "req_b\0"
	.byte	0xb
	.byte	0xb
	.long	0xc86
	.uleb128 0x4
	.byte	0x91
	.sleb128 -10408
	.uleb128 0x11
	.ascii "res_a\0"
	.byte	0x4
	.long	0x88d
	.secrel32	.LLST0
	.secrel32	.LVUS0
	.uleb128 0x11
	.ascii "res_b\0"
	.byte	0xb
	.long	0x88d
	.secrel32	.LLST1
	.secrel32	.LVUS1
	.uleb128 0x12
	.ascii "log_a\0"
	.byte	0x4
	.long	0x2f0
	.uleb128 0x12
	.ascii "log_b\0"
	.byte	0xb
	.long	0x2f0
	.uleb128 0x13
	.secrel32	.LLRL2
	.long	0xafe
	.uleb128 0xd
	.ascii "test_deux_instances__B1b__TTS17bSP1___U\0"
	.long	0xcde
	.secrel32	.LLST3
	.secrel32	.LVUS3
	.uleb128 0xb
	.ascii "test_deux_instances__B1b__TS17bS\0"
	.long	0xce9
	.long	0xa79
	.uleb128 0x14
	.long	0xcde
	.long	0xa10
	.byte	0
	.uleb128 0xd
	.ascii "S17b\0"
	.long	0xa45
	.secrel32	.LLST4
	.secrel32	.LVUS4
	.uleb128 0x5
	.quad	.LVL16
	.long	0xcf6
	.long	0xac2
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x3
	.byte	0x77
	.sleb128 68
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x58
	.uleb128 0x1a
	.byte	0x73
	.sleb128 0
	.byte	0x44
	.byte	0x73
	.sleb128 0
	.byte	0x8
	.byte	0x20
	.byte	0x24
	.byte	0x44
	.byte	0x8
	.byte	0x20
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
	.byte	0x44
	.byte	0x1c
	.byte	0
	.uleb128 0x5
	.quad	.LVL17
	.long	0xd11
	.long	0xadc
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x4
	.byte	0x91
	.sleb128 -10432
	.byte	0
	.uleb128 0xe
	.quad	.LVL31
	.long	0xd1e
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
	.byte	0x2e
	.byte	0
	.byte	0
	.uleb128 0x13
	.secrel32	.LLRL5
	.long	0xbf7
	.uleb128 0xd
	.ascii "test_deux_instances__B22b__TTS38bSP1___U\0"
	.long	0xcde
	.secrel32	.LLST6
	.secrel32	.LVUS6
	.uleb128 0xb
	.ascii "test_deux_instances__B22b__TS38bS\0"
	.long	0xce9
	.long	0xb72
	.uleb128 0x14
	.long	0xcde
	.long	0xb07
	.byte	0
	.uleb128 0xd
	.ascii "S38b\0"
	.long	0xb3d
	.secrel32	.LLST7
	.secrel32	.LVUS7
	.uleb128 0x5
	.quad	.LVL25
	.long	0xcf6
	.long	0xbbb
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x3
	.byte	0x77
	.sleb128 68
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x58
	.uleb128 0x1a
	.byte	0x73
	.sleb128 0
	.byte	0x44
	.byte	0x73
	.sleb128 0
	.byte	0x8
	.byte	0x20
	.byte	0x24
	.byte	0x44
	.byte	0x8
	.byte	0x20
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
	.byte	0x44
	.byte	0x1c
	.byte	0
	.uleb128 0x5
	.quad	.LVL26
	.long	0xd11
	.long	0xbd5
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x4
	.byte	0x91
	.sleb128 -10432
	.byte	0
	.uleb128 0xe
	.quad	.LVL32
	.long	0xd1e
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
	.byte	0x2f
	.byte	0
	.byte	0
	.uleb128 0x5
	.quad	.LVL3
	.long	0xd27
	.long	0xc0f
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x73
	.sleb128 0
	.byte	0
	.uleb128 0x5
	.quad	.LVL4
	.long	0xd27
	.long	0xc27
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x74
	.sleb128 0
	.byte	0
	.uleb128 0x5
	.quad	.LVL5
	.long	0xd31
	.long	0xc58
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x73
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x2
	.byte	0x8
	.byte	0x2a
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x58
	.uleb128 0x1
	.byte	0x31
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x59
	.uleb128 0x1
	.byte	0x3a
	.uleb128 0x1
	.uleb128 0x2
	.byte	0x77
	.sleb128 32
	.uleb128 0x4
	.byte	0x91
	.sleb128 -10404
	.byte	0
	.uleb128 0xe
	.quad	.LVL7
	.long	0xd31
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x74
	.sleb128 0
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x2
	.byte	0x8
	.byte	0x2a
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x58
	.uleb128 0x1
	.byte	0x31
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x59
	.uleb128 0x1
	.byte	0x3a
	.uleb128 0x1
	.uleb128 0x2
	.byte	0x77
	.sleb128 32
	.uleb128 0x4
	.byte	0x91
	.sleb128 -10408
	.byte	0
	.byte	0
	.uleb128 0x1a
	.ascii "politique_acces__requete_controle\0"
	.byte	0x4
	.byte	0x4
	.byte	0x4
	.byte	0x18
	.byte	0x9
	.long	0xcde
	.uleb128 0x3
	.ascii "role\0"
	.byte	0x4
	.byte	0x18
	.byte	0x9
	.long	0x466
	.byte	0
	.uleb128 0x9
	.secrel32	.LASF3
	.byte	0x4
	.byte	0x18
	.byte	0x9
	.long	0x512
	.byte	0x1
	.uleb128 0x3
	.ascii "option\0"
	.byte	0x4
	.byte	0x18
	.byte	0x9
	.long	0x5c9
	.byte	0x2
	.byte	0
	.uleb128 0xa
	.byte	0x4
	.byte	0x5
	.ascii "integer\0"
	.uleb128 0xa
	.byte	0x1
	.byte	0x8
	.ascii "character\0"
	.uleb128 0x1b
	.ascii "memcpy\0"
	.ascii "__builtin_memcpy\0"
	.byte	0x7
	.byte	0
	.uleb128 0x1c
	.secrel32	.LASF4
	.secrel32	.LASF4
	.byte	0x6
	.word	0x235
	.byte	0xe
	.uleb128 0x1d
	.secrel32	.LASF7
	.secrel32	.LASF7
	.uleb128 0x15
	.secrel32	.LASF5
	.secrel32	.LASF5
	.byte	0x1a
	.uleb128 0x15
	.secrel32	.LASF6
	.secrel32	.LASF6
	.byte	0x2c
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
	.uleb128 0xb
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
	.uleb128 0x6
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
	.uleb128 0x7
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
	.uleb128 0xa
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
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0xd
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x34
	.uleb128 0x19
	.uleb128 0x2
	.uleb128 0x17
	.uleb128 0x2137
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0xe
	.uleb128 0x48
	.byte	0x1
	.uleb128 0x7d
	.uleb128 0x1
	.uleb128 0x7f
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xf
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
	.uleb128 0x10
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
	.uleb128 0x21
	.sleb128 9
	.uleb128 0x1
	.uleb128 0x13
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
	.uleb128 0x21
	.sleb128 12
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
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0x21
	.sleb128 13
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x13
	.uleb128 0xb
	.byte	0x1
	.uleb128 0x55
	.uleb128 0x17
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x14
	.uleb128 0x21
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2f
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x15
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
	.uleb128 0x21
	.sleb128 5
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0x21
	.sleb128 14
	.byte	0
	.byte	0
	.uleb128 0x16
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
	.uleb128 0x17
	.uleb128 0x21
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2f
	.uleb128 0xd
	.byte	0
	.byte	0
	.uleb128 0x18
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
	.uleb128 0x19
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
	.uleb128 0x1a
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
	.uleb128 0x1b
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
	.uleb128 0x1c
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
	.uleb128 .LVU8
	.uleb128 .LVU15
	.uleb128 .LVU15
	.uleb128 .LVU17
	.uleb128 .LVU48
	.uleb128 .LVU49
.LLST0:
	.byte	0x6
	.quad	.LVL6
	.byte	0x4
	.uleb128 .LVL6-.LVL6
	.uleb128 .LVL9-.LVL6
	.uleb128 0x1
	.byte	0x53
	.byte	0x4
	.uleb128 .LVL9-.LVL6
	.uleb128 .LVL10-.LVL6
	.uleb128 0x3
	.byte	0x73
	.sleb128 -1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL30-.LVL6
	.uleb128 .LVL31-.LVL6
	.uleb128 0x1
	.byte	0x53
	.byte	0
.LVUS1:
	.uleb128 .LVU10
	.uleb128 .LVU31
	.uleb128 .LVU31
	.uleb128 .LVU40
	.uleb128 .LVU48
	.uleb128 0
.LLST1:
	.byte	0x6
	.quad	.LVL8
	.byte	0x4
	.uleb128 .LVL8-.LVL8
	.uleb128 .LVL18-.LVL8
	.uleb128 0x1
	.byte	0x54
	.byte	0x4
	.uleb128 .LVL18-.LVL8
	.uleb128 .LVL24-.LVL8
	.uleb128 0x3
	.byte	0x74
	.sleb128 -1
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL30-.LVL8
	.uleb128 .LFE1-.LVL8
	.uleb128 0x1
	.byte	0x54
	.byte	0
.LVUS3:
	.uleb128 .LVU20
	.uleb128 .LVU33
	.uleb128 .LVU49
	.uleb128 0
.LLST3:
	.byte	0x6
	.quad	.LVL11
	.byte	0x4
	.uleb128 .LVL11-.LVL11
	.uleb128 .LVL19-.LVL11
	.uleb128 0x1
	.byte	0x53
	.byte	0x4
	.uleb128 .LVL31-.LVL11
	.uleb128 .LFE1-.LVL11
	.uleb128 0x1
	.byte	0x53
	.byte	0
.LVUS4:
	.uleb128 .LVU24
	.uleb128 .LVU47
	.uleb128 .LVU49
	.uleb128 0
.LLST4:
	.byte	0x6
	.quad	.LVL15
	.byte	0x4
	.uleb128 .LVL15-.LVL15
	.uleb128 .LVL29-.LVL15
	.uleb128 0x2
	.byte	0x7c
	.sleb128 0
	.byte	0x4
	.uleb128 .LVL31-.LVL15
	.uleb128 .LFE1-.LVL15
	.uleb128 0x2
	.byte	0x7c
	.sleb128 0
	.byte	0
.LVUS6:
	.uleb128 .LVU36
	.uleb128 .LVU44
.LLST6:
	.byte	0x8
	.quad	.LVL20
	.uleb128 .LVL27-.LVL20
	.uleb128 0x1
	.byte	0x53
	.byte	0
.LVUS7:
	.uleb128 .LVU40
	.uleb128 .LVU45
.LLST7:
	.byte	0x8
	.quad	.LVL24
	.uleb128 .LVL28-.LVL24
	.uleb128 0x2
	.byte	0x74
	.sleb128 0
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
	.quad	.LBB12
	.byte	0x4
	.uleb128 .LBB12-.LBB12
	.uleb128 .LBE12-.LBB12
	.byte	0x4
	.uleb128 .LBB14-.LBB12
	.uleb128 .LBE14-.LBB12
	.byte	0
.LLRL5:
	.byte	0x5
	.quad	.LBB13
	.byte	0x4
	.uleb128 .LBB13-.LBB13
	.uleb128 .LBE13-.LBB13
	.byte	0x4
	.uleb128 .LBB15-.LBB13
	.uleb128 .LBE15-.LBB13
	.byte	0
.LLRL8:
	.byte	0x7
	.quad	.LFB1
	.uleb128 .LFE1-.LFB1
	.byte	0
.Ldebug_ranges3:
	.section	.debug_line,"dr"
.Ldebug_line0:
	.section	.debug_str,"dr"
.LASF3:
	.ascii "commande\0"
.LASF4:
	.ascii "ada__text_io__put_line__2\0"
.LASF2:
	.ascii "initialise\0"
.LASF6:
	.ascii "composant_m6__traiter\0"
.LASF7:
	.ascii "__gnat_rcheck_CE_Invalid_Data\0"
.LASF5:
	.ascii "composant_m6__initialiser\0"
	.section	.debug_line_str,"dr"
.LASF1:
	.ascii "C:\\Users\\18199\\Documents\\School\\CEG4799\\Projet\\files\\lab3\\lab3\\obj\\development\\gnatprove\\data_representation\0"
.LASF0:
	.ascii "C:\\Users\\18199\\Documents\\School\\CEG4799\\Projet\\files\\lab3\\lab3\\src\\test_deux_instances.adb\0"
	.ident	"GCC: (GNU) 14.1.0"
	.def	composant_m6__initialiser;	.scl	2;	.type	32;	.endef
	.def	composant_m6__traiter;	.scl	2;	.type	32;	.endef
	.def	memcpy;	.scl	2;	.type	32;	.endef
	.def	ada__text_io__put_line__2;	.scl	2;	.type	32;	.endef
	.def	__gnat_rcheck_CE_Invalid_Data;	.scl	2;	.type	32;	.endef
	.section	.rdata$.refptr.composant_m6__statut_decisionS, "dr"
	.globl	.refptr.composant_m6__statut_decisionS
	.linkonce	discard
.refptr.composant_m6__statut_decisionS:
	.quad	composant_m6__statut_decisionS
	.section	.rdata$.refptr.composant_m6__statut_decisionN, "dr"
	.globl	.refptr.composant_m6__statut_decisionN
	.linkonce	discard
.refptr.composant_m6__statut_decisionN:
	.quad	composant_m6__statut_decisionN
