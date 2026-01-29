global _main            ; делаем метку метку _main видимой извне

section .data
src DD 50
dst DD 0

section .text           ; объявление секции кода
align 4                 ; для программ для MacOS необходимо выравнивание
_main:                  ; объявление метки _main - точки входа в программу
    mov eax, [rel src]
    mov [rel dst], eax  ; echo $? Для просмотра результата что в dst
    mov eax, [rel dst]
    ret
; nasm -f macho64 1.asm -o 1.o
; gcc 1.o -o 1