section .text
    global betrag  ; Make the function accessible from C

betrag:

    cmp rdi, 0       ; Compare rdi (x) with 0
    jge .return_x    ; If x >= 0, jump to .return_x
    neg rdi          ; If x < 0, negate x (x = -x)

.return_x:
    mov rax, rdi     ; Set the return value (rax) to x
    ret               ; Return to the calling function

