global _main

section .data

section .text
align 4
_main:
    ; Исходное значение
    mov ax, 0xA05C           ; Шестнадцатеричное представление
                             ; Двоичное: 1010000001011100
    ; Циклический сдвиг вправо на 4 позиции
    ror ax, 4                ; Rotate Right
    ; Результат: ax = 0xCA05
    ; Двоичное: 1100101000000101
    ret
; nasm -f macho64 1.asm -o 1.o
; gcc 1.o -o 1