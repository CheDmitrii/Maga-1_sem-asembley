global _main

section .data

section .text
align 4
_main:
    push rbx
    mov rbx, 10
    jmp loop
loop:
    cmp rbx, 0
    je .equal
    sub rbx, 1
    jmp loop
    .equal:
    pop rbx
    ret

; nasm -f macho64 1.asm -o 1.o
; gcc 1.o -o 1