global _main

section .data

section .text
align 4
_main:
    mov eax, 100000          ; Делимое (младшая часть)
    xor edx, edx             ; Обнуляем старшую часть (edx:eax)
    mov ebx, 300             ; Делитель
    ; Беззнаковое деление
    div ebx                  ; eax = частное, edx = остаток
                             ; Делим edx:eax на ebx
    ; Результат:
    ; eax = 333 (частное)
    ; edx = 100 (остаток)
    ret
; nasm -f macho64 1.asm -o 1.o
; gcc 1.o -o 1