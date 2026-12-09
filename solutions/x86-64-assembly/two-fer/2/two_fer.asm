default rel
section .data
    s1 DB "One for "
    s1len EQU $-s1
    s2 DB ", one for me.", 0
    s2len EQU $-s2
    def DB "you", 0

section .text
global two_fer
two_fer:
    mov r10, rdi
    mov rdi, rsi
    lea rsi, [s1]
    mov rcx, s1len
    rep movsb
    mov rsi, r10
    cmp r10, 0
    jne loop
    lea rsi, [def]
loop:
    cmp [rsi], byte 0
    je done
    movsb
    jmp loop
done:
    lea rsi, [s2]
    mov rcx, s2len
    rep movsb
    ret

%ifidn __OUTPUT_FORMAT__,elf64
section .note.GNU-stack noalloc noexec nowrite progbits
%endif
