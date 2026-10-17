global _start

section .text

_start:
  mov rdi, 1        ; 1er argument de write() : descripteur de fichier 1 (stdout)
  mov rsi, msg      ; 2e argument de write() : pointeur vers la chaîne de caractères
  mov rdx, 14       ; 3e argument de write() : longueur du message (14 octets)
  mov rax, 1        ; Numéro d'appel système (syscall) pour sys_write (1)
  syscall           ; Invoque write(1, msg, 14) pour afficher le message

  mov rdi, 0        ; 1er argument d'exit() : code de retour 0 (succès)
  mov rax, 60       ; Numéro de syscall pour sys_exit (60)
  syscall           ; Invoque exit(0) pour terminer le programme proprement

section .rodata
  msg: db "Hello, world!", 10  ; Chaîne en lecture seule + saut de ligne (10)