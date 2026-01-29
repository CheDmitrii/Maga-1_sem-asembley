global _main

section .data

section .text
align 4
_main:
    push rbx
    ; Начальное состояние (можно изменить)
    mov bl, 0b00000000
    ; Устанавливаем биты 3 и 5
    or bl, 0b00101000        ; Устанавливаем нужные биты
    ; Результат: bl = 0b00101000 (биты 3 и 5 включены)
    pop rbx
    ret
; nasm -f macho64 1.asm -o 1.o
; gcc 1.o -o 1