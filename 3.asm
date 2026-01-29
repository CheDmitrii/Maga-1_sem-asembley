global _main

section .data
a DQ 10000
b DQ 3500

section .text
align 4
_main:
    mov rax, [rel a]
    sub rax, [rel b]
    ret
; nasm -f macho64 1.asm -o 1.o
; gcc 1.o -o 1