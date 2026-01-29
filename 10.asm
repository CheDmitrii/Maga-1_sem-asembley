global _main

section .data

section .text
align 4
_main:
    push rbx

    mov rcx, 0

    jrcxz .rcx_is_zero       ; Специальная инструкция для проверки rcx == 0
    ; Если rcx != 0, выполняем обычный цикл суммирования
    xor rax, rax
    mov rbx, 1

.normal_sum_loop:
    add rax, rbx
    inc rbx
    loop .normal_sum_loop
    jmp .end

.rcx_is_zero:
    mov rax, -1

.end:
    pop rbx
    ret
; nasm -f macho64 1.asm -o 1.o
; gcc 1.o -o 1