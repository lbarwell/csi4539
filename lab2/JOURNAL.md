\# Journal des décisions et des essais - Laboratoire 2



Date de remise: 16 octobre 2026



\## Séance 1 : 6 octobre 2026



\### Essais \& Problèmes rencontrés



Disposition de la pile et calcul d'offset (E1):

Essai: Compilation de stack.c en binaire Set-UID root 32 bits (gcc -m32 -z execstack -fno-stack-protector) et analyse sous GDB.

Constat: La localisation du tampon (\&buffer), du pointeur de cadre sauvegardé ($ebp) et de l'adresse de retour a permis de déterminer une distance exacte de 112 octets entre le début du tampon et l'adresse de retour.

Décision: Documentation schématique de la disposition de la pile pour valider le positionnement du payload.



Développement et nettoyage de shellcodes 32 et 64 bits (E2):

Essai: Assemblage à partir de hello.s, mysh64.s et another\_sh64.s avec nasm et ld.

Problème: Présence initiale d'octets nuls (0x00) dans le code machine brut.

Décision: Utilisation de objdump -Mintel -d et xxd pour identifier et éliminer les octets nuls, puis validation autonome réussie via call\_shellcode.c (a32.out et a64.out). Comparaison documentée entre l'approche par call (segment de code) et la construction directe sur la pile.



Exploitation du débordement - Niveaux 1 à 3 (E3):

Essai: Conception du script exploit.py pour générer le fichier badfile.

Résultat: Obtention d'un interpréteur root (uid=0(root)) sur le Niveau 1 (stack-L1). Pour le Niveau 2 (taille inconnue), utilisation d'un grand traîneau de NOPs permettant une charge unique valide pour toute la plage de 100 à 200 octets sans force brute. Gestion spécifique des octets nuls de l'adresse pour le Niveau 3 (binaire 64 bits).



\## Séance 2 : 13 octobre 2026



\### Essais \& Problèmes rencontrés



Analyse des contre-mesures et de leurs limites (E4):

Essai: Réactivation sélective des protections. Le blocage de dash a été contourné en ajoutant setuid(0) au shellcode. La protection ASLR (randomize\_va\_space=2) a été déjouée par un script de force brute (brute-force.sh) sur stack-L1. La réactivation de StackGuard (-fstack-protector) et de la pile non exécutable (-z noexecstack) a démontré l'échec de l'attaque par injection classique (détection de plantage / écrasement du canari).



Attaque Return-to-libc sans injection de code (E5):

Essai: Exploitation de retlib.c (compilé en -m32 -fno-stack-protector -z noexecstack).

Mécanisme: Récupération des adresses de system(), exit() et de la chaîne d'environnement "/bin/sh" via GDB et prtenv.

Décision: Configuration des offsets X, Y, Z dans exploit.py pour rediriger bof() vers system("/bin/sh"). Confirmation de la nécessité d'inclure exit() pour éviter une fin anormale par segmentation fault, et mise en évidence du décalage d'adresse de l'environnement lors d'un changement de nom du binaire.



Corrélation bas niveau et options de compilation (E6 - Composante L2-B):

Essai: Analyse comparative reliant le code source C/assembleur, le désassemblage (objdump) et le code machine.

Constat: Identification formelle du prologue, de l'épilogue et de l'instruction critique ret. Documentation de l'impact des options -fstack-protector, -O2 et -z noexecstack sur la structure assembleur et la faisabilité des attaques.



Défense par typage strict en Ada (E7 \& E8):

Essai: Réécriture de la routine d'analyse d'entrée vulnérable en Ada en utilisant un sous-type contraint (chaîne bornée, index contraint).

Résultat: La relecture de l'entrée malveillante issue de E3 a levé une exception Constraint\_Error maîtrisée, rejetant l'entrée sans aucune corruption mémoire ni modification de l'adresse de retour.

Formalisation: Rédaction des hypothèses sous forme de propriétés explicites (domaine de longueur, bornes, invariants) et constitution d'un corpus de 8 entrées mémoire dangereuses documentées pour le projet final.



Exploitation à distance en conteneur (E9):

Essai: Compilation et installation du serveur 32 bits statique (make, make install), démarrage des conteneurs (dcbuild, dcup), et exécution de l'attaque sur stack.c à distance via une connexion TCP sur le port 9090 avec exploit.py côté client.

Décision: Documentation des écarts opérationnels par rapport à l'attaque locale (absence d'accès direct au binaire, résolution d'adresses distantes, nécessité d'un shell inversé ou d'une redirection réseau).

