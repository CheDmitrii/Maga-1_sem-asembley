global _main

section .data

section .text
align 4
_main:
    mov eax, 0xFFFF0000      ; Двоичное: 11111111111111110000000000000000
    ; Инверсия всех битов
    not eax                  ; Каждый бит меняется: 1→0, 0→1
    ; Результат: eax = 0x0000FFFF
    ; Двоичное: 00000000000000001111111111111111
    ; - Эквивалентна XOR с -1 (всеми единицами)
    ret
; nasm -f macho64 1.asm -o 1.o
; gcc 1.o -o 1