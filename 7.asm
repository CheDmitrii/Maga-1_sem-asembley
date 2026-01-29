global _main

section .data

section .text
align 4
_main:
    push rbx

    mov eax, -5
    cmp eax, 0
    jge .non_negative        ; Если >= 0, переход к метке

    mov ebx, 0
    jmp .end

.non_negative:
    mov ebx, 1

.end:
    pop rbx
    ret
; nasm -f macho64 1.asm -o 1.o
; gcc 1.o -o 1