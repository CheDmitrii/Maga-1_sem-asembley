global _main

section .data

section .text
align 4
_main:
    push rbx
    mov rax, 15
    mov rbx, 25
    cmp rax, rbx
    jg .greater
    jmp .lower

.lower:
    mov rcx, -1
    jmp .end
.greater:
    mov rcx, 1
.end:
    pop rbx
    ret

; nasm -f macho64 1.asm -o 1.o
; gcc 1.o -o 1