global _main

section .data

section .text
align 4
_main:
    mov rax, -50000          ; Делимое
    ; Расширение знака rax в rdx:rax
    cqo                      ; Convert Quadword to Octword
                             ; Заполняет rdx знаковым битом rax
    mov rbx, 123             ; Делитель
    ; Знаковое деление
    idiv rbx                 ; rax = частное, rdx = остаток
                             ; Делим rdx:rax на rbx
    ; Результат:
    ; rax = -406 (частное)
    ; rdx = -62 (остаток)
    ret
; nasm -f macho64 1.asm -o 1.o
; gcc 1.o -o 1