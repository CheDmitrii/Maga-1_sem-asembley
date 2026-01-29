global _main

section .data

section .text
align 4
_main:
    ; Загружаем строчную букву
    mov al, 'd'              ; ASCII код 'd' = 0x64 = 0b01100100
    ; Применяем маску для обнуления 5-го бита
    and al, 0xDF             ; Маска 0xDF = 0b11011111
    ; Результат: al = 'D' (0x44 = 0b01000100)
    ret
; nasm -f macho64 1.asm -o 1.o
; gcc 1.o -o 1