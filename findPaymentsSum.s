    .text
    .globl findPaymentsSum
findPaymentsSum:
    xorl %eax, %eax
    xorl %ecx, %ecx
.Lloop:
    cmpl %esi, %ecx
    jge .Ldone
    movl 8(%rdi,%rcx,4), %edx
    addl %edx, %eax
    incl %ecx
    jmp .Lloop
.Ldone:
    ret
