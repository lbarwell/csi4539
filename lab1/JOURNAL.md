\# Journal des décisions et des essais - Laboratoire 1



Date de remise: 2 octobre 2026



\## Séance 1 : 22 septembre 2026



\### Essais \& Problèmes rencontrés



Accès au dossier partagé par les utilisateurs secondaires (E2):

* Essai: Création initiale du dossier partagé dans /home/seed/partage.
* Problème: L'utilisateur userA recevait une erreur Permission Denied en tentant d'accéder au dossier, bien qu'il appartienne au groupe propriétaire.
* Cause: Le répertoire parent /home/seed avait des permissions 700, bloquant la traversée de répertoire pour tout autre utilisateur.
* Décision: Déplacement du répertoire partagé vers un emplacement système neutre /var/partage, configuré avec les permissions 1770 (root:developpeurs).



Validation du comportement du bit Sticky (E2):

* Essai: Tentative de suppression d'un fichier créé par userA par l'utilisateur userB.
* Résultat: Sans le bit sticky (770), userB pouvait supprimer le fichier. Après application de chmod +t (1770), la suppression a échoué avec l'erreur Operation not permitted, validant le test.



Remplacement de Set-UID par les Capabilities (E3):

* Décision: Utilisation de setcap cap\_net\_raw+ep sur une copie locale du binaire ping.
* Constat: L'utilisateur userC a pu envoyer des requêtes ICMP sans que le binaire ne soit Set-UID root, réduisant la surface d'attaque en ne lui accordant pas les droits de lecture sur /etc/shadow.



\## Séance 2 : 29 septembre 2026



\### Essais \& Problèmes rencontrés



Détournement de la variable PATH (E5/E6):

* Essai: Utilisation d'un binaire vulnérable appelant system("ls").
* Mécanisme: Injection d'un faux binaire ls dans /tmp et modification de PATH=/tmp:$PATH.
* Décision: Validation de l'exploitation sur le binaire vulnérable et documentation du comportement.



Effet de IFS avec system() (E5/E6):

* Essai: Définition de IFS="/".
* Constat: L'appel system("/bin/ls") a été découpé par l'interpréteur shell, forçant l'exécution d'un script local nommé bin.



Remédiation par execve() et nettoyage d'environnement (E7):

* Décision d'architecture: Rejet définitif de system(). Utilisation d'un chemin absolu /bin/ls et création d'un tableau clean\_env\[] nettoyé transmis à execve().
* Résultat: Reprise des attaques E6 (PATH et IFS) sur le nouveau binaire. Les deux attaques sont devenues totalement inertes.



Abandon irréversible des privilèges (E8):

* Essai: Utilisation de seteuid(getuid()) vs setresuid(ruid, ruid, ruid).
* Constat: Avec seteuid(), le SUID conservait 0, permettant de refaire seteuid(0). Avec setresuid(), toute tentative ultérieure de ré-élévation a renvoyé l'erreur Operation not permitted.
* Décision: L'appel setresuid(ruid, ruid, ruid) doit impérativement précéder l'exécution de tout code non sécurisé.



Synthèse des Invariants de Sécurité et Corpus (E9):

* Formalisation: Définition de 3 propriétés explicites (privilege revocation, absolute path enforcement, clean environment isolation).
* Corpus de Tests: Élaboration d'une grille de 8 cas de tests d'intrusion (PATH, IFS, LD\_PRELOAD, command injection, subshell, buffer overflow, format string, directory traversal).

