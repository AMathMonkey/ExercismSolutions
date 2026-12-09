section .text
global square_root
square_root:
    mov r10, 0
loop:
    inc r10
    mov rax, r10
    mov rdx, r10
    mul rdx
    cmp rax, rdi
    jne loop
    mov rax, r10
    ret

%ifidn __OUTPUT_FORMAT__,elf64
section .note.GNU-stack noalloc noexec nowrite progbits
%endif
