section .text
global leap_year
leap_year:
    mov rdx, 0
    mov rax, rdi
    mov r10, 4
    div r10
    cmp rdx, 0
    jne false
    mov rdx, 0
    mov rax, rdi
    mov r10, 100
    div r10
    cmp rdx, 0
    jne true
    mov rdx, 0
    mov rax, rdi
    mov r10, 400
    div r10
    cmp rdx, 0
    je true
false:
    mov rax, 0
    ret
true:
    mov rax, 1
    ret

%ifidn __OUTPUT_FORMAT__,elf64
section .note.GNU-stack noalloc noexec nowrite progbits
%endif
