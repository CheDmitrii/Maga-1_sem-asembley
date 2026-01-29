global _main

section .data
a DW 2000
b DW 4500
sum DW 0

section .text
align 4
_main:
    mov ax, [rel a]
    add ax, [rel b]
    mov [rel sum], ax
    ; mov eax, [rel sum]
    ret
; nasm -f macho64 1.asm -o 1.o
; gcc 1.o -o 1