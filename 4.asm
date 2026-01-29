global _main

section .data

section .text
align 4
_main:
    jmp loop
loop:
    inc rax
    jmp loop
; nasm -f macho64 1.asm -o 1.o
; gcc 1.o -o 1