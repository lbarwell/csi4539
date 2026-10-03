#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>

void print_uids(const char *phase) {
    uid_t ruid, euid, suid;

    if (getresuid(&ruid, &euid, &suid) == 0) {
        printf("%s RUID: %d, EUID: %d, SUID: %d\n", phase, ruid, euid, suid);
    }
}

int main() {
    uid_t ruid, euid, suid;

    print_uids("Initial");
    printf("Successful privileged execution\n");

    getresuid(&ruid, &euid, &suid);
    if (setresuid(ruid, ruid, ruid) != 0) {
        perror("setresuid failed");
        return 1;
    }

    print_uids("After permanent privilege drop");

    printf("Re-elevation to root attempted (setresuid(0, 0, 0))\n");
    if (setresuid(0, 0, 0) == 0) {
        printf("Security error: re-elevation successful\n");
    } else {
        perror("Success: re-elevation failed");
    }

    return 0;
}