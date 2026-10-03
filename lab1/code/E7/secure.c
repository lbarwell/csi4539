#define _GNU_SOURCE
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>

int main(int argc, char *argv[]) {
    char *binary = "/bin/ls";

    char *args[] = { "/bin/ls", "-l", NULL };

    char *clean_env[] = {
        "PATH=/usr/bin:/bin",
        "IFS= \t\n",
        "HOME=/root",
        NULL
    };

    printf("Secure execution of %s via execve()\n", binary);

    if (execve(binary, args, clean_env) == -1) {
        perror("execve failed");
        return 1;
    }

    return 0;
}