section .text
global leap_year

divisible:
    mov rdx, 0
    mov rax, rdi
    div r10
    cmp rdx, 0
    ret

leap_year:
    mov r10, 4
    call divisible
    jne false
    mov r10, 100
    call divisible
    jne true
    mov r10, 400
    call divisible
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
