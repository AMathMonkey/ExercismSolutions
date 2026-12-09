section .text
global distance
distance:
    mov rax, 0
loop:
    mov r10, [rdi]
    inc rdi
    mov r11, [rsi]
    inc rsi
    cmp r10b, r11b
    je eq
    cmp r10b, 0
    je invalid
    cmp r11b, 0
    je invalid
    inc rax
    jmp loop
invalid:
    mov rax, -1
    ret
eq:
    cmp r10b, 0
    jne loop
    ret

%ifidn __OUTPUT_FORMAT__,elf64
section .note.GNU-stack noalloc noexec nowrite progbits
%endif
