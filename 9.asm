global _main

section .data

section .text
align 4
_main:
    push rbx

    mov ecx, 5
    xor eax, eax
    mov ebx, 1

.sum_loop:
    add eax, ebx
    inc ebx
    loop .sum_loop

    pop rbx
    ret
; nasm -f macho64 1.asm -o 1.o
; gcc 1.o -o 1