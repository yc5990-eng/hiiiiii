    .text
    .globl sumOfPowers
sumOfPowers:
    xorl %eax, %eax
    movl %edi, %ecx
    movl $1, %esi
.Lloop:
    cmpl %ecx, %esi
    jg  .Ldone
    movl %esi, %edx
    imull %esi, %edx
    addl %edx, %eax
    incl %esi
    jmp .Lloop
.Ldone:
    ret
