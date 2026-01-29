global _main

section .data

section .text
align 4
_main:
    mov r8w, 150
    mov r9w, -200

    mov r10w, r8w
    cmp r8w, r9w
    cmovl r10w, r9w          ; Если r8w < r9w, копируем r9w в r10w

    ret
; nasm -f macho64 1.asm -o 1.o
; gcc 1.o -o 1