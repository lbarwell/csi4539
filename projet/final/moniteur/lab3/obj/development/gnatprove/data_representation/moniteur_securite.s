	.file	"moniteur_securite.adb"
	.text
.Ltext0:
	.cfi_sections	.debug_frame
	.file 0 "C:/Users/18199/Documents/School/CEG4799/Projet/files/lab3/lab3/obj/development/gnatprove/data_representation" "C:/Users/18199/Documents/School/CEG4799/Projet/files/lab3/lab3/src/moniteur_securite.adb"
	.section	.text$moniteur_securite__statut_traitementH,"x"
	.align 2
	.globl	moniteur_securite__statut_traitementH
	.def	moniteur_securite__statut_traitementH;	.scl	2;	.type	32;	.endef
	.seh_proc	moniteur_securite__statut_traitementH
moniteur_securite__statut_traitementH:
.LFB2:
	.cfi_startproc
	pushq	%rbp
	.seh_pushreg	%rbp
	.cfi_def_cfa_offset 16
	.cfi_offset 6, -16
	pushq	%rdi
	.seh_pushreg	%rdi
	.cfi_def_cfa_offset 24
	.cfi_offset 5, -24
	pushq	%rsi
	.seh_pushreg	%rsi
	.cfi_def_cfa_offset 32
	.cfi_offset 4, -32
	pushq	%rbx
	.seh_pushreg	%rbx
	.cfi_def_cfa_offset 40
	.cfi_offset 3, -40
	.seh_endprologue
	movq	(%rcx), %rbx
	movq	8(%rcx), %rdx
	movl	(%rdx), %eax
	movslq	%eax, %r10
	movl	4(%rdx), %r9d
	leal	-1(%rax), %r11d
	cmpl	%r9d, %eax
	jg	.L5
	subl	%eax, %r9d
	addl	$1, %r9d
.L2:
	movl	$0, %r8d
	movl	$0, %edx
	movl	$0, %eax
.L4:
	cmpl	$1, %r8d
	jg	.L3
	movslq	%r8d, %rsi
	leaq	statut_traitementP.3(%rip), %rcx
	movl	(%rcx,%rsi,4), %ecx
	cmpl	%ecx, %r9d
	jl	.L3
	addl	%r11d, %ecx
	movslq	%ecx, %rcx
	subq	%r10, %rcx
	movzbl	(%rbx,%rcx), %edi
	leaq	statut_traitementT1.2(%rip), %rcx
	movzbl	(%rcx,%rsi), %ecx
	imull	%edi, %ecx
	addl	%eax, %ecx
	movslq	%ecx, %rax
	imulq	$954437177, %rax, %rax
	sarq	$33, %rax
	movl	%ecx, %ebp
	sarl	$31, %ebp
	subl	%ebp, %eax
	leal	(%rax,%rax,8), %ebp
	movl	%ecx, %eax
	subl	%ebp, %eax
	leaq	statut_traitementT2.1(%rip), %rcx
	movzbl	(%rcx,%rsi), %ecx
	imull	%edi, %ecx
	addl	%edx, %ecx
	movslq	%ecx, %rdx
	imulq	$954437177, %rdx, %rdx
	sarq	$33, %rdx
	movl	%ecx, %esi
	sarl	$31, %esi
	subl	%esi, %edx
	leal	(%rdx,%rdx,8), %esi
	movl	%ecx, %edx
	subl	%esi, %edx
	addl	$1, %r8d
	jmp	.L4
.L5:
	movl	$0, %r9d
	jmp	.L2
.L3:
	leaq	statut_traitementG.0(%rip), %rcx
	cltq
	movslq	%edx, %rdx
	movzbl	(%rcx,%rdx), %edx
	addb	(%rcx,%rax), %dl
	movl	%edx, %eax
	andl	$3, %eax
	nop
	popq	%rbx
	.cfi_restore 3
	.cfi_def_cfa_offset 32
	popq	%rsi
	.cfi_restore 4
	.cfi_def_cfa_offset 24
	popq	%rdi
	.cfi_restore 5
	.cfi_def_cfa_offset 16
	popq	%rbp
	.cfi_restore 6
	.cfi_def_cfa_offset 8
	ret
	.cfi_endproc
.LFE2:
	.seh_endproc
	.section .rdata,"dr"
.LC0:
	.ascii "moniteur_securite.adb"
	.space 1
	.section	.text$moniteur_securite__traiter_requete,"x"
	.align 2
	.globl	moniteur_securite__traiter_requete
	.def	moniteur_securite__traiter_requete;	.scl	2;	.type	32;	.endef
	.seh_proc	moniteur_securite__traiter_requete
moniteur_securite__traiter_requete:
.LVL0:
.LFB3:
	.file 1 "C:/Users/18199/Documents/School/CEG4799/Projet/files/lab3/lab3/src/moniteur_securite.adb"
	.loc 1 6 4 view -0
	.cfi_startproc
	.loc 1 6 4 is_stmt 0 view .LVU1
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
	subq	$48, %rsp
	.seh_stackalloc	48
	.cfi_def_cfa_offset 80
	.seh_endprologue
	movl	%edx, %edi
	movq	%r8, %rsi
	movq	%r9, %rbx
.LBB4:
	.loc 1 22 30 is_stmt 1 view .LVU2
	call	validation__validate_input
.LVL1:
	.loc 1 22 30 is_stmt 0 discriminator 1 view .LVU3
	cmpb	$1, %al
	ja	.L19
.LVL2:
	.loc 1 24 7 is_stmt 1 view .LVU4
	testb	%al, %al
	je	.L16
	.loc 1 32 31 view .LVU5
	leal	-1(%rdi), %eax
.LVL3:
	.loc 1 32 31 is_stmt 0 view .LVU6
	cmpb	$63, %al
	ja	.L20
	.loc 1 33 31 is_stmt 1 view .LVU7
	testq	%rsi, %rsi
	js	.L21
	.loc 1 30 22 view .LVU8
	movsbl	%dil, %edx
	movq	%rsi, %r8
	movq	112(%rsp), %rcx
	call	limite_debit__verifier_et_compter
.LVL4:
	.loc 1 36 17 view .LVU9
	cmpb	$1, %al
	ja	.L22
	.loc 1 36 10 discriminator 2 view .LVU10
	testb	%al, %al
	jne	.L23
	.loc 1 39 22 view .LVU11
	movl	$3, %r8d
	.loc 1 37 22 view .LVU12
	movl	$1, %esi
.LVL5:
	.loc 1 37 22 is_stmt 0 view .LVU13
	jmp	.L8
.LVL6:
.L19:
	.loc 1 22 30 is_stmt 1 discriminator 1 view .LVU14
	movl	$22, %edx
	leaq	.LC0(%rip), %rcx
	call	__gnat_rcheck_CE_Invalid_Data
.LVL7:
.L20:
	.loc 1 32 31 discriminator 1 view .LVU15
	movl	$32, %edx
	leaq	.LC0(%rip), %rcx
	call	__gnat_rcheck_CE_Invalid_Data
.LVL8:
.L21:
	.loc 1 33 31 discriminator 1 view .LVU16
	movl	$33, %edx
	leaq	.LC0(%rip), %rcx
	call	__gnat_rcheck_CE_Invalid_Data
.LVL9:
.L22:
	.loc 1 36 17 discriminator 1 view .LVU17
	movl	$36, %edx
	leaq	.LC0(%rip), %rcx
	call	__gnat_rcheck_CE_Invalid_Data
.LVL10:
.L23:
	.loc 1 42 40 view .LVU18
	movq	%rbx, %rcx
	call	politique_acces__est_autorise
.LVL11:
	.loc 1 42 40 is_stmt 0 discriminator 1 view .LVU19
	cmpb	$1, %al
	ja	.L24
.LVL12:
	.loc 1 43 13 is_stmt 1 discriminator 2 view .LVU20
	testb	%al, %al
	je	.L18
	movl	$0, %r8d
	movl	$3, %esi
.LVL13:
	.loc 1 43 13 is_stmt 0 discriminator 2 view .LVU21
	jmp	.L8
.LVL14:
.L24:
	.loc 1 42 40 is_stmt 1 discriminator 1 view .LVU22
	movl	$42, %edx
	leaq	.LC0(%rip), %rcx
	call	__gnat_rcheck_CE_Invalid_Data
.LVL15:
.L16:
	.loc 1 27 19 view .LVU23
	movl	$1, %r8d
	.loc 1 25 19 view .LVU24
	movl	$0, %esi
.LVL16:
.L8:
	.loc 1 58 26 view .LVU25
	movzbl	(%rbx), %r9d
	cmpb	$3, %r9b
	ja	.L25
	.loc 1 59 26 view .LVU26
	movzbl	1(%rbx), %ecx
	cmpb	$3, %cl
	ja	.L26
	.loc 1 60 26 view .LVU27
	movzbl	2(%rbx), %r10d
	cmpb	$3, %r10b
	ja	.L27
	.loc 1 54 20 view .LVU28
	movzbl	%al, %edx
	movzbl	%r10b, %r10d
	movl	%r10d, 40(%rsp)
	movzbl	%cl, %ecx
	movl	%ecx, 32(%rsp)
	movzbl	%r9b, %r9d
	andl	$3, %r8d
	movq	120(%rsp), %rcx
	call	journal_audit__enregistrer_decision
.LVL17:
	movl	%eax, %edx
.LVL18:
	.loc 1 54 20 is_stmt 0 view .LVU29
.LBE4:
	.loc 1 62 8 is_stmt 1 view .LVU30
	movl	$0, %eax
.LVL19:
	.loc 1 62 8 is_stmt 0 view .LVU31
	movb	%sil, %al
	movb	%dl, %ah
	nop
	addq	$48, %rsp
	.cfi_remember_state
	.cfi_def_cfa_offset 32
	popq	%rbx
	.cfi_restore 3
	.cfi_def_cfa_offset 24
.LVL20:
	.loc 1 62 8 view .LVU32
	popq	%rsi
	.cfi_restore 4
	.cfi_def_cfa_offset 16
	popq	%rdi
	.cfi_restore 5
	.cfi_def_cfa_offset 8
.LVL21:
	.loc 1 62 8 view .LVU33
	ret
.LVL22:
.L18:
	.cfi_restore_state
.LBB5:
	.loc 1 48 25 is_stmt 1 view .LVU34
	movl	$2, %r8d
	.loc 1 47 25 view .LVU35
	movl	$2, %esi
.LVL23:
	.loc 1 47 25 is_stmt 0 view .LVU36
	jmp	.L8
.LVL24:
.L25:
	.loc 1 58 26 is_stmt 1 discriminator 1 view .LVU37
	movl	$58, %edx
	leaq	.LC0(%rip), %rcx
	call	__gnat_rcheck_CE_Invalid_Data
.LVL25:
.L26:
	.loc 1 59 26 discriminator 1 view .LVU38
	movl	$59, %edx
	leaq	.LC0(%rip), %rcx
	call	__gnat_rcheck_CE_Invalid_Data
.LVL26:
.L27:
	.loc 1 60 26 discriminator 1 view .LVU39
	movl	$60, %edx
	leaq	.LC0(%rip), %rcx
	call	__gnat_rcheck_CE_Invalid_Data
	nop
.LVL27:
.LBE5:
	.cfi_endproc
.LFE3:
	.seh_endproc
	.section	.rdata$statut_traitementG.0,"dr"
	.align 16
statut_traitementG.0:
	.byte	0
	.byte	0
	.byte	3
	.byte	0
	.byte	0
	.byte	0
	.byte	0
	.byte	1
	.byte	2
	.space 7
	.section	.rdata$statut_traitementT2.1,"dr"
	.align 2
statut_traitementT2.1:
	.byte	1
	.byte	0
	.section	.rdata$statut_traitementT1.2,"dr"
	.align 2
statut_traitementT1.2:
	.byte	6
	.byte	7
	.section	.rdata$statut_traitementP.3,"dr"
	.align 8
statut_traitementP.3:
	.long	1
	.long	7
	.globl	moniteur_securite__statut_traitementN
	.section	.rdata$moniteur_securite__statut_traitementN,"dr"
	.align 8
moniteur_securite__statut_traitementN:
	.byte	1
	.byte	22
	.byte	40
	.byte	61
	.byte	68
	.space 3
	.globl	moniteur_securite__statut_traitementS
	.section	.rdata$moniteur_securite__statut_traitementS,"dr"
	.align 32
moniteur_securite__statut_traitementS:
	.ascii "REFUS_ENTREE_INVALIDEREFUS_LIMITE_DEBITREFUS_POLITIQUE_ACCESACCEPTE"
	.globl	moniteur_securite_E
	.section	.data$moniteur_securite_E,"w"
	.align 2
moniteur_securite_E:
	.space 2
	.text
.Letext0:
	.file 2 "C:/Users/18199/Documents/School/CEG4799/Projet/files/lab3/lab3/src/moniteur_securite.ads"
	.file 3 "C:/Users/18199/Documents/School/CEG4799/Projet/files/lab3/lab3/src/politique_acces.ads"
	.file 4 "C:/Users/18199/Documents/School/CEG4799/Projet/files/lab3/lab3/src/limite_debit.ads"
	.file 5 "C:/Users/18199/Documents/School/CEG4799/Projet/files/lab3/lab3/src/journal_audit.ads"
	.file 6 "C:/Users/18199/Documents/School/CEG4799/Projet/files/lab3/lab3/src/validation.ads"
	.section	.debug_info,"dr"
.Ldebug_info0:
	.long	0xcbb
	.word	0x5
	.byte	0x1
	.byte	0x8
	.secrel32	.Ldebug_abbrev0
	.uleb128 0x14
	.ascii "GNU Ada 14.1.0 -Og -gnatA -ffunction-sections -fdata-sections -g -gnatwa -gnatw.X -gnatVa -gnaty3 -gnatya -gnatyA -gnatyB -gnatyb -gnatyc -gnaty-d -gnatye -gnatyf -gnatyh -gnatyi -gnatyI -gnatyk -gnatyl -gnatym -gnatyn -gnatyO -gnatyp -gnatyr -gnatyS -gnatyt -gnatyu -gnatyx -gnatW8 -gnatR2js -gnatws -gnatec=C:\\Users\\18199\\AppData\\Local\\Temp\\GPR.17468\\GNAT-TEMP-000003.TMP -gnatem=C:\\Users\\18199\\AppData\\Local\\Temp\\GPR.17468\\GNAT-TEMP-000004.TMP -mtune=generic -march=x86-64\0"
	.byte	0xd
	.secrel32	.LASF0
	.secrel32	.LASF1
	.secrel32	.LLRL9
	.quad	0
	.secrel32	.Ldebug_line0
	.uleb128 0x7
	.ascii "moniteur_securite__statut_traitement\0"
	.byte	0x2
	.byte	0xf
	.long	0x2ca
	.uleb128 0x2
	.ascii "moniteur_securite__refus_entree_invalide\0"
	.byte	0
	.uleb128 0x2
	.ascii "moniteur_securite__refus_limite_debit\0"
	.byte	0x1
	.uleb128 0x2
	.ascii "moniteur_securite__refus_politique_acces\0"
	.byte	0x2
	.uleb128 0x2
	.ascii "moniteur_securite__accepte\0"
	.byte	0x3
	.byte	0
	.uleb128 0x15
	.sleb128 64
	.ascii "limite_debit__id_client\0"
	.long	0x2ee
	.uleb128 0xe
	.long	0x2ca
	.uleb128 0x5
	.byte	0x1
	.ascii "limite_debit__Tid_clientB\0"
	.uleb128 0x9
	.sleb128 9223372036854775807
	.ascii "limite_debit__temps_secondes\0"
	.long	0x33b
	.uleb128 0xe
	.long	0x30a
	.uleb128 0x5
	.byte	0x8
	.ascii "limite_debit__Ttemps_secondesB\0"
	.uleb128 0x7
	.ascii "politique_acces__role_utilisateur\0"
	.byte	0x3
	.byte	0x6
	.long	0x408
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
	.byte	0x3
	.byte	0xc
	.long	0x4bf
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
	.byte	0x3
	.byte	0x12
	.long	0x566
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
	.uleb128 0xc
	.ascii "politique_acces__requete_controle\0"
	.byte	0x3
	.byte	0x3
	.byte	0x18
	.long	0x5b9
	.uleb128 0x4
	.ascii "role\0"
	.byte	0x3
	.byte	0x19
	.long	0x35c
	.byte	0
	.uleb128 0x8
	.secrel32	.LASF2
	.byte	0x3
	.byte	0x1a
	.long	0x408
	.byte	0x1
	.uleb128 0x4
	.ascii "option\0"
	.byte	0x3
	.byte	0x1b
	.long	0x4bf
	.byte	0x2
	.byte	0
	.uleb128 0x9
	.sleb128 10
	.ascii "limite_debit__compteur_debit\0"
	.long	0x5dc
	.uleb128 0x5
	.byte	0x1
	.ascii "limite_debit__Tcompteur_debitB\0"
	.uleb128 0xc
	.ascii "limite_debit__etat_client\0"
	.byte	0x10
	.byte	0x4
	.byte	0xd
	.long	0x65f
	.uleb128 0x4
	.ascii "seconde_active\0"
	.byte	0x4
	.byte	0xe
	.long	0x30a
	.byte	0
	.uleb128 0x4
	.ascii "requetes_sec\0"
	.byte	0x4
	.byte	0xf
	.long	0x5b9
	.byte	0x8
	.uleb128 0x4
	.ascii "initialise\0"
	.byte	0x4
	.byte	0x10
	.long	0x65f
	.byte	0x9
	.byte	0
	.uleb128 0xf
	.byte	0x2
	.ascii "boolean\0"
	.uleb128 0x10
	.ascii "limite_debit__table_clients\0"
	.long	0x5fd
	.long	0x696
	.uleb128 0x16
	.long	0x2ee
	.sleb128 64
	.byte	0
	.uleb128 0x9
	.sleb128 9223372036854775807
	.ascii "journal_audit__compteur_evenements\0"
	.long	0x6c8
	.uleb128 0x5
	.byte	0x8
	.ascii "journal_audit__Tcompteur_evenementsB\0"
	.uleb128 0x7
	.ascii "journal_audit__motif_decision\0"
	.byte	0x5
	.byte	0xe
	.long	0x7b8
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
	.uleb128 0xc
	.ascii "journal_audit__entree_audit\0"
	.byte	0x10
	.byte	0x5
	.byte	0x14
	.long	0x832
	.uleb128 0x4
	.ascii "numero_seq\0"
	.byte	0x5
	.byte	0x15
	.long	0x696
	.byte	0
	.uleb128 0x8
	.secrel32	.LASF3
	.byte	0x5
	.byte	0x16
	.long	0x65f
	.byte	0x8
	.uleb128 0x4
	.ascii "motif\0"
	.byte	0x5
	.byte	0x17
	.long	0x6ef
	.byte	0x9
	.uleb128 0x4
	.ascii "role\0"
	.byte	0x5
	.byte	0x18
	.long	0x35c
	.byte	0xa
	.uleb128 0x8
	.secrel32	.LASF2
	.byte	0x5
	.byte	0x19
	.long	0x408
	.byte	0xb
	.uleb128 0x4
	.ascii "option\0"
	.byte	0x5
	.byte	0x1a
	.long	0x4bf
	.byte	0xc
	.byte	0
	.uleb128 0xf
	.byte	0x7
	.ascii "journal_audit__index_circulaire\0"
	.uleb128 0x10
	.ascii "journal_audit__tableau_audit\0"
	.long	0x7b8
	.long	0x882
	.uleb128 0x17
	.long	0x832
	.byte	0
	.byte	0xff
	.byte	0
	.uleb128 0x9
	.sleb128 256
	.ascii "journal_audit__taille_file\0"
	.long	0x8a4
	.uleb128 0x5
	.byte	0x2
	.ascii "journal_audit__Ttaille_fileB\0"
	.uleb128 0x18
	.ascii "journal_audit__file_audit\0"
	.word	0x1020
	.byte	0x5
	.byte	0x27
	.byte	0x9
	.long	0x96d
	.uleb128 0x4
	.ascii "tampon\0"
	.byte	0x5
	.byte	0x28
	.long	0x854
	.byte	0
	.uleb128 0x6
	.ascii "tete\0"
	.byte	0x29
	.long	0x832
	.word	0x1000
	.uleb128 0x6
	.ascii "queue\0"
	.byte	0x2a
	.long	0x832
	.word	0x1001
	.uleb128 0x6
	.ascii "taille\0"
	.byte	0x2b
	.long	0x882
	.word	0x1002
	.uleb128 0x6
	.ascii "total_consignes\0"
	.byte	0x2c
	.long	0x696
	.word	0x1008
	.uleb128 0x6
	.ascii "debordement_signale\0"
	.byte	0x2d
	.long	0x65f
	.word	0x1010
	.uleb128 0x6
	.ascii "compteur_rejets\0"
	.byte	0x2e
	.long	0x696
	.word	0x1018
	.byte	0
	.uleb128 0x19
	.ascii "RETURN\0"
	.byte	0x8
	.byte	0x2
	.byte	0x15
	.byte	0xe
	.long	0x996
	.uleb128 0x8
	.secrel32	.LASF4
	.byte	0x2
	.byte	0x1c
	.long	0x202
	.byte	0
	.uleb128 0x8
	.secrel32	.LASF5
	.byte	0x2
	.byte	0x1d
	.long	0x65f
	.byte	0x1
	.byte	0
	.uleb128 0x1a
	.ascii "moniteur_securite__traiter_requete\0"
	.byte	0x1
	.byte	0x6
	.byte	0x4
	.long	0x96d
	.quad	.LFB3
	.quad	.LFE3-.LFB3
	.uleb128 0x1
	.byte	0x9c
	.long	0xc67
	.uleb128 0xa
	.ascii "code_entree\0"
	.byte	0x16
	.long	0xc71
	.secrel32	.LLST0
	.secrel32	.LVUS0
	.uleb128 0xa
	.ascii "client\0"
	.byte	0x17
	.long	0x2e9
	.secrel32	.LLST1
	.secrel32	.LVUS1
	.uleb128 0xa
	.ascii "maintenant_sec\0"
	.byte	0x18
	.long	0x336
	.secrel32	.LLST2
	.secrel32	.LVUS2
	.uleb128 0xa
	.ascii "req\0"
	.byte	0x19
	.long	0xc76
	.secrel32	.LLST3
	.secrel32	.LVUS3
	.uleb128 0x11
	.ascii "clients\0"
	.byte	0x1a
	.long	0xc7b
	.uleb128 0x2
	.byte	0x91
	.sleb128 32
	.uleb128 0x11
	.ascii "audit\0"
	.byte	0x1b
	.long	0xc80
	.uleb128 0x2
	.byte	0x91
	.sleb128 40
	.uleb128 0x1b
	.secrel32	.LASF4
	.byte	0x2
	.byte	0x1c
	.byte	0x7
	.long	0x202
	.uleb128 0x1
	.byte	0x54
	.uleb128 0x12
	.secrel32	.LASF5
	.byte	0x2
	.byte	0x1d
	.long	0x65f
	.secrel32	.LLST4
	.secrel32	.LVUS4
	.uleb128 0x1c
	.secrel32	.LLRL5
	.uleb128 0x13
	.ascii "entree_ok\0"
	.byte	0x10
	.long	0x65f
	.secrel32	.LLST6
	.secrel32	.LVUS6
	.uleb128 0x13
	.ascii "debit_ok\0"
	.byte	0x11
	.long	0x65f
	.secrel32	.LLST7
	.secrel32	.LVUS7
	.uleb128 0x12
	.secrel32	.LASF3
	.byte	0x1
	.byte	0x12
	.long	0x65f
	.secrel32	.LLST8
	.secrel32	.LVUS8
	.uleb128 0x1d
	.ascii "motif\0"
	.byte	0x1
	.byte	0x13
	.byte	0x7
	.long	0x6ef
	.uleb128 0x1
	.byte	0x58
	.uleb128 0x3
	.quad	.LVL1
	.long	0xc85
	.long	0xae6
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x3
	.byte	0xa3
	.uleb128 0x1
	.byte	0x52
	.byte	0
	.uleb128 0x3
	.quad	.LVL4
	.long	0xc91
	.long	0xb11
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x3
	.byte	0x91
	.sleb128 32
	.byte	0x6
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x51
	.uleb128 0x8
	.byte	0x75
	.sleb128 0
	.byte	0x8
	.byte	0x38
	.byte	0x24
	.byte	0x8
	.byte	0x38
	.byte	0x26
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x58
	.uleb128 0x2
	.byte	0x74
	.sleb128 0
	.byte	0
	.uleb128 0x3
	.quad	.LVL7
	.long	0xc9d
	.long	0xb35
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
	.byte	0x46
	.byte	0
	.uleb128 0x3
	.quad	.LVL8
	.long	0xc9d
	.long	0xb5a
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
	.byte	0x20
	.byte	0
	.uleb128 0x3
	.quad	.LVL9
	.long	0xc9d
	.long	0xb7f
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
	.byte	0x21
	.byte	0
	.uleb128 0x3
	.quad	.LVL10
	.long	0xc9d
	.long	0xba4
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
	.quad	.LVL11
	.long	0xca6
	.long	0xbbc
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x2
	.byte	0x73
	.sleb128 0
	.byte	0
	.uleb128 0x3
	.quad	.LVL15
	.long	0xc9d
	.long	0xbe1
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
	.byte	0x2a
	.byte	0
	.uleb128 0x3
	.quad	.LVL17
	.long	0xcb2
	.long	0xbfa
	.uleb128 0x1
	.uleb128 0x1
	.byte	0x52
	.uleb128 0x3
	.byte	0x91
	.sleb128 40
	.byte	0x6
	.byte	0
	.uleb128 0x3
	.quad	.LVL25
	.long	0xc9d
	.long	0xc1f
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
	.quad	.LVL26
	.long	0xc9d
	.long	0xc44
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
	.byte	0x3b
	.byte	0
	.uleb128 0x1e
	.quad	.LVL27
	.long	0xc9d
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
	.byte	0x3c
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x5
	.byte	0x4
	.ascii "integer\0"
	.uleb128 0x1f
	.long	0xc67
	.uleb128 0xd
	.long	0x566
	.uleb128 0xd
	.long	0x669
	.uleb128 0xd
	.long	0x8c3
	.uleb128 0xb
	.secrel32	.LASF6
	.secrel32	.LASF6
	.byte	0x6
	.byte	0x8
	.byte	0xd
	.uleb128 0xb
	.secrel32	.LASF7
	.secrel32	.LASF7
	.byte	0x4
	.byte	0x1e
	.byte	0xe
	.uleb128 0x20
	.secrel32	.LASF10
	.secrel32	.LASF10
	.uleb128 0xb
	.secrel32	.LASF8
	.secrel32	.LASF8
	.byte	0x3
	.byte	0x33
	.byte	0xd
	.uleb128 0xb
	.secrel32	.LASF9
	.secrel32	.LASF9
	.byte	0x5
	.byte	0x3d
	.byte	0xe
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
	.uleb128 0xb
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
	.uleb128 0xd
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 5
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
	.uleb128 0xd
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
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
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x9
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
	.uleb128 0xa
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
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0xc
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
	.uleb128 0x21
	.sleb128 9
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xd
	.uleb128 0x10
	.byte	0
	.uleb128 0xb
	.uleb128 0x21
	.sleb128 8
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xe
	.uleb128 0x26
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xf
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
	.uleb128 0x10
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
	.uleb128 0x11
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
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x12
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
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
	.uleb128 0x13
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
	.sleb128 7
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x17
	.uleb128 0x2137
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0x14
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
	.uleb128 0x15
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
	.uleb128 0x16
	.uleb128 0x21
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2f
	.uleb128 0xd
	.byte	0
	.byte	0
	.uleb128 0x17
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
	.uleb128 0x18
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
	.uleb128 0x19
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
	.uleb128 0x34
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x1a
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
	.uleb128 0x1b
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
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x1c
	.uleb128 0xb
	.byte	0x1
	.uleb128 0x55
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0x1d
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
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x1e
	.uleb128 0x48
	.byte	0x1
	.uleb128 0x7d
	.uleb128 0x1
	.uleb128 0x7f
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x1f
	.uleb128 0x26
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x34
	.uleb128 0x19
	.byte	0
	.byte	0
	.uleb128 0x20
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
	.uleb128 0
	.uleb128 .LVU3
	.uleb128 .LVU3
	.uleb128 0
.LLST0:
	.byte	0x6
	.quad	.LVL0
	.byte	0x4
	.uleb128 .LVL0-.LVL0
	.uleb128 .LVL1-1-.LVL0
	.uleb128 0x1
	.byte	0x52
	.byte	0x4
	.uleb128 .LVL1-1-.LVL0
	.uleb128 .LFE3-.LVL0
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x52
	.byte	0x9f
	.byte	0
.LVUS1:
	.uleb128 0
	.uleb128 .LVU3
	.uleb128 .LVU3
	.uleb128 .LVU33
	.uleb128 .LVU33
	.uleb128 0
.LLST1:
	.byte	0x6
	.quad	.LVL0
	.byte	0x4
	.uleb128 .LVL0-.LVL0
	.uleb128 .LVL1-1-.LVL0
	.uleb128 0x1
	.byte	0x51
	.byte	0x4
	.uleb128 .LVL1-1-.LVL0
	.uleb128 .LVL21-.LVL0
	.uleb128 0x1
	.byte	0x55
	.byte	0x4
	.uleb128 .LVL21-.LVL0
	.uleb128 .LFE3-.LVL0
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x51
	.byte	0x9f
	.byte	0
.LVUS2:
	.uleb128 0
	.uleb128 .LVU3
	.uleb128 .LVU3
	.uleb128 .LVU13
	.uleb128 .LVU13
	.uleb128 .LVU14
	.uleb128 .LVU14
	.uleb128 .LVU21
	.uleb128 .LVU21
	.uleb128 .LVU22
	.uleb128 .LVU22
	.uleb128 .LVU25
	.uleb128 .LVU25
	.uleb128 .LVU34
	.uleb128 .LVU34
	.uleb128 .LVU36
	.uleb128 .LVU36
	.uleb128 0
.LLST2:
	.byte	0x6
	.quad	.LVL0
	.byte	0x4
	.uleb128 .LVL0-.LVL0
	.uleb128 .LVL1-1-.LVL0
	.uleb128 0x1
	.byte	0x58
	.byte	0x4
	.uleb128 .LVL1-1-.LVL0
	.uleb128 .LVL5-.LVL0
	.uleb128 0x1
	.byte	0x54
	.byte	0x4
	.uleb128 .LVL5-.LVL0
	.uleb128 .LVL6-.LVL0
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x58
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL6-.LVL0
	.uleb128 .LVL13-.LVL0
	.uleb128 0x1
	.byte	0x54
	.byte	0x4
	.uleb128 .LVL13-.LVL0
	.uleb128 .LVL14-.LVL0
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x58
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL14-.LVL0
	.uleb128 .LVL16-.LVL0
	.uleb128 0x1
	.byte	0x54
	.byte	0x4
	.uleb128 .LVL16-.LVL0
	.uleb128 .LVL22-.LVL0
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x58
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL22-.LVL0
	.uleb128 .LVL23-.LVL0
	.uleb128 0x1
	.byte	0x54
	.byte	0x4
	.uleb128 .LVL23-.LVL0
	.uleb128 .LFE3-.LVL0
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x58
	.byte	0x9f
	.byte	0
.LVUS3:
	.uleb128 0
	.uleb128 .LVU3
	.uleb128 .LVU3
	.uleb128 .LVU32
	.uleb128 .LVU32
	.uleb128 .LVU34
	.uleb128 .LVU34
	.uleb128 0
.LLST3:
	.byte	0x6
	.quad	.LVL0
	.byte	0x4
	.uleb128 .LVL0-.LVL0
	.uleb128 .LVL1-1-.LVL0
	.uleb128 0x1
	.byte	0x59
	.byte	0x4
	.uleb128 .LVL1-1-.LVL0
	.uleb128 .LVL20-.LVL0
	.uleb128 0x1
	.byte	0x53
	.byte	0x4
	.uleb128 .LVL20-.LVL0
	.uleb128 .LVL22-.LVL0
	.uleb128 0x4
	.byte	0xa3
	.uleb128 0x1
	.byte	0x59
	.byte	0x9f
	.byte	0x4
	.uleb128 .LVL22-.LVL0
	.uleb128 .LFE3-.LVL0
	.uleb128 0x1
	.byte	0x53
	.byte	0
.LVUS4:
	.uleb128 .LVU29
	.uleb128 .LVU31
	.uleb128 .LVU31
	.uleb128 .LVU34
.LLST4:
	.byte	0x6
	.quad	.LVL18
	.byte	0x4
	.uleb128 .LVL18-.LVL18
	.uleb128 .LVL19-.LVL18
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL19-.LVL18
	.uleb128 .LVL22-.LVL18
	.uleb128 0x1
	.byte	0x51
	.byte	0
.LVUS6:
	.uleb128 .LVU4
	.uleb128 .LVU6
	.uleb128 .LVU23
	.uleb128 .LVU25
.LLST6:
	.byte	0x6
	.quad	.LVL2
	.byte	0x4
	.uleb128 .LVL2-.LVL2
	.uleb128 .LVL3-.LVL2
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL15-.LVL2
	.uleb128 .LVL16-.LVL2
	.uleb128 0x1
	.byte	0x50
	.byte	0
.LVUS7:
	.uleb128 .LVU9
	.uleb128 .LVU14
	.uleb128 .LVU17
	.uleb128 .LVU18
	.uleb128 .LVU18
	.uleb128 .LVU19
.LLST7:
	.byte	0x6
	.quad	.LVL4
	.byte	0x4
	.uleb128 .LVL4-.LVL4
	.uleb128 .LVL6-.LVL4
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL9-.LVL4
	.uleb128 .LVL10-1-.LVL4
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL10-.LVL4
	.uleb128 .LVL11-1-.LVL4
	.uleb128 0x1
	.byte	0x50
	.byte	0
.LVUS8:
	.uleb128 .LVU20
	.uleb128 .LVU22
	.uleb128 .LVU34
	.uleb128 .LVU37
.LLST8:
	.byte	0x6
	.quad	.LVL12
	.byte	0x4
	.uleb128 .LVL12-.LVL12
	.uleb128 .LVL14-.LVL12
	.uleb128 0x1
	.byte	0x50
	.byte	0x4
	.uleb128 .LVL22-.LVL12
	.uleb128 .LVL24-.LVL12
	.uleb128 0x1
	.byte	0x50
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
.LLRL5:
	.byte	0x5
	.quad	.LBB4
	.byte	0x4
	.uleb128 .LBB4-.LBB4
	.uleb128 .LBE4-.LBB4
	.byte	0x4
	.uleb128 .LBB5-.LBB4
	.uleb128 .LBE5-.LBB4
	.byte	0
.LLRL9:
	.byte	0x7
	.quad	.LFB3
	.uleb128 .LFE3-.LFB3
	.byte	0
.Ldebug_ranges3:
	.section	.debug_line,"dr"
.Ldebug_line0:
	.section	.debug_str,"dr"
.LASF2:
	.ascii "commande\0"
.LASF9:
	.ascii "journal_audit__enregistrer_decision\0"
.LASF4:
	.ascii "resultat\0"
.LASF3:
	.ascii "autorise\0"
.LASF10:
	.ascii "__gnat_rcheck_CE_Invalid_Data\0"
.LASF8:
	.ascii "politique_acces__est_autorise\0"
.LASF7:
	.ascii "limite_debit__verifier_et_compter\0"
.LASF5:
	.ascii "journal_ok\0"
.LASF6:
	.ascii "validation__validate_input\0"
	.section	.debug_line_str,"dr"
.LASF0:
	.ascii "C:\\Users\\18199\\Documents\\School\\CEG4799\\Projet\\files\\lab3\\lab3\\src\\moniteur_securite.adb\0"
.LASF1:
	.ascii "C:\\Users\\18199\\Documents\\School\\CEG4799\\Projet\\files\\lab3\\lab3\\obj\\development\\gnatprove\\data_representation\0"
	.ident	"GCC: (GNU) 14.1.0"
	.def	validation__validate_input;	.scl	2;	.type	32;	.endef
	.def	limite_debit__verifier_et_compter;	.scl	2;	.type	32;	.endef
	.def	__gnat_rcheck_CE_Invalid_Data;	.scl	2;	.type	32;	.endef
	.def	politique_acces__est_autorise;	.scl	2;	.type	32;	.endef
	.def	journal_audit__enregistrer_decision;	.scl	2;	.type	32;	.endef
