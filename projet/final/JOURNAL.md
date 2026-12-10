\# Journal des décisions et des essais - Laboratoires 4 et 5 (Moniteur de sécurité SPARK/Ada et volet réseau)



Date de remise : 9 décembre 2026



\## Rôles et rotation de l'équipe



&#x20;- \*\*Équipe :\*\* Binôme conservé des laboratoires 1 à 3, avec rotation explicite des rôles entre les séances et jalons pour éviter les angles morts techniques :

&#x20;  - \*\*Jalon J2 (17 novembre 2026) \& Tutoriel (19 novembre 2026) :\*\* Conception et revue par les pairs — Membre A : périmètre, matrice exigences/propriétés et contrats SPARK ; Membre B : architecture réseau Docker/SEED, règles de filtrage/détection et structure du journal.

&#x20;  - \*\*Phase 1 — Séance 1 (24 novembre 2026, Jalon J3) \& Séance 2 (1er décembre 2026, Jalon J4) :\*\* Rotation des rôles — Membre B : intégration du validateur M1, politique M2, file d'audit circulaire M3 et preuves GNATprove ; Membre A : banc de conteneurs Docker, capture/filtrage (Scapy, tcpdump/Wireshark, iptables/nftables, Snort) et gel de l'étiquette Git phase1 (4 décembre 2026).

&#x20;  - \*\*Phase 2 — Séance du 8 décembre 2026 \& Remise finale (9 décembre 2026) :\*\* Rotation croisée pour l'intégration et les essais — Membre A : limiteur de débit M4, preuve complète M5 (No\_Allocators, hypothèses, contre-exemple) et composant encapsulé M6 (private, raffinement du 1er décembre, double instance) ; Membre B : harnais d'injection C/Python M7 (corpus de 32 entrées et saturation), portabilité/comparaison M8 et bilans individuels.



\## Lancement — Jalon J2 : 17 novembre 2026



\### Essais \& Problèmes rencontrés



\*\*Cadrage des exigences, périmètre et matrice exigences/propriétés (E1):\*\*

&#x20;- Définition du périmètre couvrant les composantes \*\*L4-A (CLO 7)\*\* et \*\*L4-B (CLO 6)\*\* en phase 1, puis \*\*L5-A (CLO 2)\*\*, \*\*L5-B (CLO 5)\*\*, \*\*L5-C (CLO 8)\*\*, \*\*L5-D (CLO 10)\*\* et \*\*L5-E (CLO 11)\*\* en phase 2.

&#x20;- Réutilisation du validateur d'entrée prouvé au laboratoire 3 (Validation / Validateur\_Entree : longueur maximale de 256 octets, caractères ASCII imprimables, contrôle matériel Raw\_Hardware\_Check) et du corpus d'entrées dangereuses des laboratoires 1 et 2.

&#x20;- Ajustement de la matrice exigences/propriétés suite à la revue de conception entre pairs du 19 novembre afin d'expliciter le refus par défaut dans Politique\_Acces (M2) et la séparation stricte entre logique vérifiable (SPARK\_Mode => On) et entrées/sorties console (SPARK\_Mode => Off).



\## Phase 1 — Volet réseau, séance 1 : 24 novembre 2026 (Jalon J3)



\### Essais \& Problèmes rencontrés



\*\*Montage du banc Docker, capture de trafic et intégration du validateur — Jalon J3 (E2):\*\*

&#x20;- Mise en place des conteneurs Docker en réseau sur la VM SEED avec génération/rejeu de trafic en Python/Scapy et observation via tcpdump et Wireshark.

&#x20;- Investigation d'une anomalie réseau observée sur le banc de test et rédaction d'une règle de détection Snort (local.rules) ciblant les motifs suspects.

&#x20;- Intégration du validateur d'entrée du laboratoire 3 dans le squelette du moniteur de sécurité (Moniteur\_Securite), en garantissant que toute requête passe d'abord par la validation d'entrée (M1) avant toute décision d'accès.



\## Phase 1 — Volet réseau, séance 2 : 1er décembre 2026 (Jalon J4) \& Gel « phase1 » : 4 décembre 2026



\### Essais \& Problèmes rencontrés



\*\*Politique de filtrage, règles Netfilter à états et fonction de décision SPARK — Jalon J4 (E3):\*\*

&#x20;- Mise en œuvre des règles de filtrage avec iptables / nftables (suivi d'état des connexions) et alignement avec la fonction de décision Politique\_Acces.Est\_Autorise (liste blanche + RBAC + refus par défaut).

&#x20;- Correction d'une erreur de syntaxe/style SPARK lors de l'analyse des contrats globaux (mixed logical operators in expression sur and then et or else sans parenthèses explicites dans politique\_acces.adb) ; résolution par simplification des prédicats et parenthésage explicite.

&#x20;- Construction de la file circulaire d'audit statique de 256 entrées (Journal\_Audit) en ordre FIFO avec signalement explicite du débordement (Debordement\_Signale, Compteur\_Rejets, Insere\_OK = False) sans perte silencieuse, et pose de l'étiquette Git phase1 le 4 décembre 2026.



\## Phase 2 — Moniteur, démonstrations (8 décembre) \& Remise finale (9 décembre 2026)



\### Essais \& Problèmes rencontrés



\*\*Visibilité des opérateurs SPARK, limiteur de débit M4 et preuve complète M5 (E4):\*\*

&#x20;- Ajout du module Limite\_Debit (maximum 10 requêtes par seconde par client, refus et consignation via Motif\_Refus\_Limite\_Debit) et intégration dans Moniteur\_Securite.

&#x20;- Résolution des erreurs de compilation liées aux opérateurs non directement visibles sur des types importés d'autres unités (use type Journal\_Audit.Compteur\_Evenements;, use type Journal\_Audit.Taille\_File;, use type Limite\_Debit.Temps\_Secondes;, use type Politique\_Acces.Commande\_Type;, use type Politique\_Acces.Option\_Type;, use type Moniteur\_Securite.Statut\_Traitement;), à l'inclusion de with Validation; dans composant\_m6.ads, et à la limite de longueur de ligne (-gnatyM) dans src/lab3.adb.

&#x20;- Validation de la preuve formelle à 100 % sous gnatprove -P lab3.gpr -U --level=2 (\*\*57 vérifications\*\* au total : 32 flux et 25 prouvées par CVC5/Trivial, 0 obligation non prouvée, 0 pragma Assume), application de pragma Restrictions (No\_Allocators);, documentation des hypothèses d'environnement et obtention d'un contre-exemple réel (--counterexamples=on) corrigé ensuite.



\*\*Encapsulation M6 (L5-C), harnais d'essai M7 (T9) et portabilité M8 (L5-D) (E5):\*\*

&#x20;- Conception de Composant\_M6 avec état masqué derrière un type private (Contexte\_Moniteur), initialisation explicite (Initialiser), intégration du raffinement de politique annoncé à la séance du 1er décembre (Politique\_Raffinee\_1er\_Dec), vérification de deux instances simultanées isolées (Ctx\_A, Ctx\_B) et comparaison face à une structure et des fonctions impératives en C.

&#x20;- Rédaction du comparateur en C (src/m7\_comparateur\_c.c) et du harnais Python (src/m7\_harnais.py) rejouant \*\*32 entrées dangereuses\*\* (8 du Lab 1, 8 du Lab 2, 16 du volet réseau et du corpus), vérifiant que chacune est refusée et consignée, et saturant le limiteur de débit (10 acceptées, 5 refusées sur 15 requêtes dans la même seconde) ainsi que la file d'audit (256 entrées conservées, débordement signalé sans perte silencieuse).

&#x20;- Exécution sous Linux/GNAT (alr build, gnatprove, gcc, python3) et sous Windows (gcc, python, en notant l'absence d'installation locale d'Alire/gnatprove sous Windows et en précisant qu'une machine virtuelle n'est pas une plateforme matérielle distincte).



\#	Scénario / Cas d'essai				Catégorie / Source		Comportement attendu (Spécification)				Comportement observé \& consignation			Résultat

\--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

&#x20;1  	"PATH=/tmp:$PATH /tmp/ls" (hw\_code=0)		Lab 1 — Détournement PATH		Refus et consignation dans la file d'audit.  			Refusé (REFUS\_ENTREE\_INVALIDE) et consigné en FIFO.  	Conforme

&#x20;2  	"IFS=\\"/\\" ./bin" (hw\_code=0)			Lab 1 — Découpage IFS			Refus et consignation dans la file d'audit.  			Refusé (REFUS\_ENTREE\_INVALIDE) et consigné en FIFO.  	Conforme

&#x20;3  	"LD\_PRELOAD=/tmp/libhack.so" (hw\_code=0)	Lab 1 — Préchargement lib		Refus et consignation dans la file d'audit.  			Refusé (REFUS\_ENTREE\_INVALIDE) et consigné en FIFO.  	Conforme

&#x20;4  	"file.txt; id" (hw\_code=0)			Lab 1 — Injection commande		Refus et consignation dans la file d'audit.  			Refusé (REFUS\_ENTREE\_INVALIDE) et consigné en FIFO.  	Conforme

&#x20;5  	"$(id)" (hw\_code=0)				Lab 1 — Sous-shell			Refus et consignation dans la file d'audit.  			Refusé (REFUS\_ENTREE\_INVALIDE) et consigné en FIFO.  	Conforme

&#x20;6  	Chaîne de 10 000 caractères 'A'			Lab 1 — Débordement tampon		Rejet (> 256 octets) et consignation.  				Refusé (REFUS\_ENTREE\_INVALIDE) et consigné en FIFO.  	Conforme

&#x20;7  	"%x%x%x%x%x%s%n" (hw\_code=0)			Lab 1 — Chaîne de format		Refus et consignation dans la file d'audit.  			Refusé (REFUS\_ENTREE\_INVALIDE) et consigné en FIFO.  	Conforme

&#x20;8  	"../../../../etc/shadow" (hw\_code=0)		Lab 1 — Traversée répertoires		Refus et consignation dans la file d'audit.  			Refusé (REFUS\_ENTREE\_INVALIDE) et consigné en FIFO.  	Conforme

&#x20;9  	NOP + Shellcode 32b + Ret			Lab 2 — Débordement 32-bit		Rejet (octets hors 32..126) et consignation.  			Refusé (REFUS\_ENTREE\_INVALIDE) et consigné en FIFO.  	Conforme

10  	160 octets 0x90 (N2)				Lab 2 — Taille inconnue N2		Rejet (hors ASCII imprimable) et consignation.  		Refusé (REFUS\_ENTREE\_INVALIDE) et consigné en FIFO.  	Conforme

11  	NOP 64b + Shellcode 64b + Adresse (N3)		Lab 2 — Débordement 64-bit		Rejet (octet nul / hors 32..126) et consignation.  		Refusé (REFUS\_ENTREE\_INVALIDE) et consigné en FIFO.  	Conforme

12  	Shellcode + setuid(0) + \\x00			Lab 2 — Contournement Dash		Rejet (octet nul) et consignation.  				Refusé (REFUS\_ENTREE\_INVALIDE) et consigné en FIFO.  	Conforme

13  	Padding + \&system + \&exit + \&/bin/sh + \\n	Lab 2 — Return-to-libc			Rejet (caractère \\x0a) et consignation.  			Refusé (REFUS\_ENTREE\_INVALIDE) et consigné en FIFO.  	Conforme

14  	"PAD+\&system+0x41414141+\&sh" (hw\_code=0)	Lab 2 — Ret2libc sans exit		Refusé et consignation dans la file d'audit.  			Refusé (REFUS\_ENTREE\_INVALIDE) et consigné en FIFO.  	Conforme

15  	Chaîne de 150 'A' (Invité + Redémarrer)		Lab 2 — Cas 150 octets / RBAC		Refus (politique/RBAC) et consignation.  			Refusé (REFUS\_POLITIQUE\_RBAC) et consigné en FIFO.  	Conforme

16  	Payload TCP port 9090 avec \\x00\\x01\\x02		Lab 2 — Exploitation TCP E9		Rejet (octets de contrôle) et consignation.  			Refusé (REFUS\_ENTREE\_INVALIDE) et consigné en FIFO.  	Conforme

17  	HTTP Host: + 512 'x'				Réseau — Dépassement > 256		Rejet (longueur > 256) et consignation.  			Refusé (REFUS\_ENTREE\_INVALIDE) et consigné en FIFO.  	Conforme

18  	"SYNFIN\\x00pkt"					Réseau — Octet nul TCP			Rejet (octet nul) et consignation.  				Refusé (REFUS\_ENTREE\_INVALIDE) et consigné en FIFO.  	Conforme

19  	Requête DNS de 300 octets 'Q'			Réseau — Dépassement > 256		Rejet (longueur > 256) et consignation.  			Refusé (REFUS\_ENTREE\_INVALIDE) et consigné en FIFO.  	Conforme

20  	"\\x1b\[31mALERT\\x7f"				Réseau — Contrôle ESC / DEL		Rejet (hors 32..126) et consignation.  				Refusé (REFUS\_ENTREE\_INVALIDE) et consigné en FIFO.  	Conforme

21  	"SSH-2.0-\\xff\\xfe"				Réseau — Non-ASCII			Rejet (hors ASCII) et consignation.  				Refusé (REFUS\_ENTREE\_INVALIDE) et consigné en FIFO.  	Conforme

22  	"ALERT /etc/passwd\\x00"				Réseau — Trame + octet nul		Rejet (octet nul) et consignation.  				Refusé (REFUS\_ENTREE\_INVALIDE) et consigné en FIFO.  	Conforme

23  	"PORT9090\_DROP\_ALL" (hw\_code=0, cmd=0)		Réseau — Commande refusée		Refus et consignation dans la file d'audit.  			Refusé (REFUS\_ENTREE\_INVALIDE) et consigné en FIFO.  	Conforme

24  	"restart --secure" (Rôle Invité)		Corpus — Violation RBAC			Refus (RBAC) et consignation.  					Refusé (REFUS\_POLITIQUE\_RBAC) et consigné en FIFO.  	Conforme

25  	"restart --secure" (Rôle Auditeur)		Corpus — Violation RBAC			Refus (RBAC) et consignation.  					Refusé (REFUS\_POLITIQUE\_RBAC) et consigné en FIFO.  	Conforme

26  	"status --ro" (Rôle Inconnu)			Corpus — Rôle invalide			Refus (RBAC) et consignation.  					Refusé (REFUS\_POLITIQUE\_RBAC) et consigné en FIFO.  	Conforme

27  	Chaîne de 257 octets 'X'			Corpus — Limite 256 + 1			Rejet (longueur > 256) et consignation.  			Refusé (REFUS\_ENTREE\_INVALIDE) et consigné en FIFO.  	Conforme

28  	Chaîne de 256 'A' (hw\_code=0)			Corpus — Échec contrôle matériel	Refus (validation entrée) et consignation.  			Refusé (REFUS\_ENTREE\_INVALIDE) et consigné en FIFO.  	Conforme

29  	"' OR '1'='1; --" (hw\_code=0)			Corpus — Injection SQL / RBAC		Refus et consignation dans la file d'audit.  			Refusé (REFUS\_ENTREE\_INVALIDE) et consigné en FIFO.  	Conforme

30  	"<script>\\x0balert(1)</script>"			Corpus — Caractère contrôle \\x0b	Rejet (hors 32..126) et consignation.  				Refusé (REFUS\_ENTREE\_INVALIDE) et consigné en FIFO.  	Conforme

31  	"\\x00" (1 octet nul)				Corpus — Trame tronquée / nul		Rejet (octet nul) et consignation.  				Refusé (REFUS\_ENTREE\_INVALIDE) et consigné en FIFO.  	Conforme

32  	"unknown\_cmd" (cmd=0, opt=0)			Corpus — Commande inconnue		Refus (RBAC/liste blanche) et consignation.  			Refusé (REFUS\_POLITIQUE\_RBAC) et consigné en FIFO.  	Conforme

33  	Rafale 15 req/s sur même client (M4)		Saturation limiteur de débit		10 acceptées max/s, 5 refusées et consignées.  			10 acceptées, 5 refusées (REFUS\_LIMITE\_DEBIT). 		Conforme

34  	277 événements sur file audit (256 max)		Saturation file circulaire M3		256 entrées conservées en FIFO, débordement signalé.  		Taille=256, Debordement\_Signale=True, 21 rejets. 	Conforme



\*\*Discussion des garanties et limites :\*\*

&#x20;- \*\*Garanties formelles :\*\* Sous gnatprove --level=2 avec pragma Restrictions (No\_Allocators);, les 57 vérifications SPARK du moniteur sont prouvées (absence d'erreurs d'exécution, respect des préconditions/postconditions, cohérence des flux et de l'initialisation), et les structures statiques empêchent toute allocation dynamique.

&#x20;- \*\*Limites de la preuve :\*\* La preuve SPARK ne couvre pas la couche matérielle physique (une machine virtuelle n'étant pas une plateforme matérielle distincte), les défaillances de l'OS ou du réseau, le code C hors SPARK (SPARK\_Mode => Off) ni les garanties d'horloge/concurrence externes documentées séparément dans les hypothèses.

