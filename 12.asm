global _main

section .data

section .text
align 4
_main:
    ; Инициализация операндов
    mov eax, -125
    mov ebx, 40

    imul rax, rbx
    ; Результат: rax = -5000
    ret
; nasm -f macho64 1.asm -o 1.o
; gcc 1.o -o 1