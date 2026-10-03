#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>

int main(int argc, char *argv[])
{
    setuid(0);

    if (argc < 2) {
        printf("Usage: %s <nom>\n", argv[0]);
        return 1;
    }

    char command[256];

    snprintf(command, sizeof(command), "ls %s", argv[1]);
    system(command);

    return 0;
}