\# Journal des décisions et des essais - Laboratoire 3



Date de remise: 13 novembre 2026



\## Séance 1 : 3 novembre 2026



\### Essais \& Problèmes rencontrés



\*\*Configuration de l'environnement et projet mixte Ada/C (E1):\*\*

&#x20;- Initialisation du projet Alire (lab3) sous Ubuntu 20.04 avec l'outil GNAT/SPARK 14.2.1 et configuration de lab3.gpr pour inclure les langages Ada et C (for Languages use ("Ada", "C");).

&#x20;- Résolution des erreurs de compilation initiales liées aux avertissements convertis en erreurs fatales (-gnatwx), notamment sur le type de retour Boolean d'une fonction C importée.

&#x20;- Modification du type de retour en Integer (Interfaces.C.int) dans la spécification Ada et ajout d'une conversion logique dans le corps (/= 0) pour satisfaire les conventions de représentation C.

&#x20;- Résolution de l'erreur de liaison (undefined reference to raw\_hardware\_check) par l'ajout et l'implémentation du fichier source src/raw\_hardware.c.



\## Séance 2 : 10 novembre 2026



\### Essais \& Problèmes rencontrés



\*\*Formalisation des contrats de validation et typage strict (E2):\*\*

&#x20;- Définition rigoureuse des sous-types contraints, des prédicats statiques et dynamiques (Valid\_Character et Valid\_String), ainsi que des préconditions et postconditions sur Validate\_Input.

&#x20;- Assurance de la conformité stricte du typage de chaîne (Input\_String sous-type de String) pour éviter les incompatibilités de types avec les littéraux textuels, tout en respectant les limites de longueur des lignes imposées par le style GNAT.

&#x20; - Activation des assertions à l'exécution via l'option -gnata dans le fichier GPR et validation de l'analyse de flux (gnatprove --mode=flow).



\*\*Preuve formelle et décharge des obligations d'exécution (E3):\*\*

&#x20;- Exécution de GNATprove en mode preuve renforcé (gnatprove --mode=prove --level=2 -P lab3.gpr).

&#x20;- Atteinte de 100 % des obligations de vérification d'exécution déchargées (absence de dépassement d'indice, de dépassement d'entier, de violation de sous-type ou division par zéro).



\## Après la séance 2



\### Essais \& Problèmes rencontrés



\*\*Étude d'un échec de preuve volontaire - Section 7 (E4):\*\*

&#x20;- Suppression volontaire de la précondition de taille maximale (Pre => Buffer'Length <= Max\_Buffer\_Size) pour observer la réaction du prouveur.

&#x20;- Constat d'une alerte de type \*medium\* émise par GNATprove sur un risque potentiel de dépassement de plage (\*range check might fail\*) pour des longueurs de chaînes arbitrairement grandes.

&#x20;- Classement de l'échec : Propriété vraie mais non démontrable en l'état (contrat de précondition manquant/incomplet).

&#x20;- Restauration et renforcement des contrats et des gardes défensives, suivis d'une relance validant la disparition complète des alertes et le retour à un taux de preuve de 100 %.



\*\*Évaluation comparative et corpus de cas d'essai - Composante L3-A (E5):\*\*

&#x20;- Exécution comparée de la version C de référence et de la version Ada/SPARK sur un corpus de 12 cas d'essai couvrant les entrées valides, les cas limites, les entrées hors limites et les charges d'injection des laboratoires précédents.



\#	Cas d'essai / Entrée		Catégorie		Comportement en C (Référence)				Comportement en Ada/SPARK			Résultat comparatif

\--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------

&#x20;1  	"TestInput123" 			Valide  			Traitement réussi, exécution normale.  		Accepté par les contrats, vérifié et validé.  	Succès

&#x20;2  	"a"  				Valide  			Traitement réussi.  				Accepté et validé par le sous-type.  		Succès

&#x20;3  	"Hello World 2026"  		Valide  			Traitement réussi (espaces inclus).  		Accepté par le prédicat de caractères valides.  Succès

&#x20;4  	Chaîne de 255 caractères  	Limite (Max - 1)  		Traitement réussi.  				Accepté (Length < Max\_Buffer\_Size).  		Succès

&#x20;5  	Chaîne de 256 caractères  	Limite (Max)  			Traitement réussi (limite exacte du tampon).  	Accepté (Length <= Max\_Buffer\_Size).  		Succès

&#x20;6  	Chaîne de 257 caractères  	Hors limites  			Dépassement de tampon potentiel.  		Rejet immédiat par la précondition de taille.  	Sécurisé en Ada, vulnérable en C

&#x20;7  	Chaîne de 1000+ caractères  	Hors limites (excessive)  	Dépassement de la pile.  			Rejet immédiat et sûr.  			Sécurisé en Ada, critique en C 

&#x20;8  	"" (Chaîne vide, longueur 0)  	Limite / Vide  			Comportement dépendant de l'implémentation C.  	Détecté et filtré par la condition de garde.  	Maîtrisé en Ada 

&#x20;9  	"%s %s %s %n"  			Injection (Format String)  	Interprétation par les fonctions d'affichage.  	Rejeté par le prédicat de sous-type.  		Bloqué en Ada, vulnérable en C 

10  	"; rm -rf / #"  		Injection (Shell Metacharacter) Exécution potentielle par appel system().  	Rejeté par le prédicat de caractères.  		Filtré et rejeté en Ada

11  	"test@#$%"  			Caractères non autorisés  	Traitement brut ou ignoré par le code C.  	Rejeté par le prédicat Valid\_Character.  	Filtré et rejeté en Ada

12  	Payload de débordement binaire  Attaque / Buffer Overflow  	Corruption de la pile.  			Neutralisé: échec d'assertion ou rejet formel. 	Sécurisé en Ada, critique en C 



\*\*Discussion des garanties et limites :\*\*

&#x20;- \*\*Garanties formelles :\*\* La preuve formelle certifie mathématiquement l'absence totale d'erreurs d'exécution (RTE), le respect strict des contrats fonctionnels et la correction de l'analyse de flux sur le module de validation.

&#x20;- \*\*Limites de la preuve :\*\* Le modèle formel ne couvre ni les défaillances du système d'exploitation sous-jacent, ni la couche matérielle physique, ni le code C encapsulé hors SPARK (SPARK\_Mode => Off, régi par des hypothèses pragma Assume), ni les aspects temporels et de concurrence.

