global _main

section .data

section .text
align 4
_main:
    push rbx

    mov ax, 300
    mov bx, 50

    ; Беззнаковое умножение
    mul bx                   ; ax = ax * bx
                             ; Результат: dx:ax (старшая часть в dx, младшая в ax)

    ; Результат: dx:ax = 15000 (0x3A98)
    ; dx = 0, ax = 15000

    pop rbx
    ret
; nasm -f macho64 1.asm -o 1.o
; gcc 1.o -o 1