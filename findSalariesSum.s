.text
.globl findSalariesSum
findSalariesSum:
    xorl %eax, %eax
    xorl %ecx, %ecx
.Lloop:
    cmpl %esi, %ecx
    jge .Ldone

    leal (%rcx,%rcx,2), %r8d
    movslq %r8d, %r8
    movl 8(%rdi,%r8,4), %edx
    addl %edx, %eax
    incl %ecx
    jmp .Lloop
.Ldone:
    ret
