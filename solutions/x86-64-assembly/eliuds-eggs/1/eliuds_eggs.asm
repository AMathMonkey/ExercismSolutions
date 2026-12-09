section .text
global egg_count
egg_count:
    mov rax, 0
loop:
    cmp rdi, 0
    je loop_end
    mov r10, rdi
    and r10, 1
    add rax, r10
    shr rdi, 1
    jmp loop
loop_end:
    ret

%ifidn __OUTPUT_FORMAT__,elf64
section .note.GNU-stack noalloc noexec nowrite progbits
%endif
