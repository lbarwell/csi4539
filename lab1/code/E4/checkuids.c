#define _GNU_SOURCE
#include <stdio.h>
#include <unistd.h>
#include <sys/types.h>

int main() {
    uid_t ruid, euid, suid;

    // Récupération des 3 UID du processus
    if (getresuid(&ruid, &euid, &suid) == 0) {
        printf("UID Réel (RUID)        : %d\n", ruid);
        printf("UID Effectif (EUID)    : %d\n", euid);
        printf("UID Sauvegardé (SUID)  : %d\n", suid);
    } else {
        perror("Erreur getresuid");
        return 1;
    }

    return 0;
}