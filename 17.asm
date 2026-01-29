global _main

section .data

section .text
align 4
_main:
    xor r12, r12
    ret
; nasm -f macho64 1.asm -o 1.o
; gcc 1.o -o 1