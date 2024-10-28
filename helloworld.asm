section .data
    hello db 'Hello, world!', 10, 0   ; Die Zeichenkette "Hello, World!" endet mit einem Zeilenumbruch und Null

section .text
    global _start

_start:
    ; sys_write (Schreibsystemaufruf)
    ; File-Descriptor: 1 (Standardausgabe)
    ; Puffer: Adresse der "Hello, World!"-Zeichenkette
    ; Anzahl der Bytes: Länge der Zeichenkette

    mov rax, 1          ; syscall Nummer für sys_write
    mov rdi, 1          ; file descriptor 1 (stdout)
    mov rsi, hello      ; Adresse der Zeichenkette
    mov rdx, 14         ; Länge der Zeichenkette (13 Zeichen + 1 für '\n')
    syscall             ; Systemaufruf ausführen

    ; sys_exit (Beenden des Programms)
    mov rax, 60         ; syscall Nummer für sys_exit
    xor rdi, rdi        ; Rückgabewert 0
    syscall             ; Systemaufruf ausführen

