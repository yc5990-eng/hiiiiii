    .text
    .globl compareAges
compareAges:
    movl 4(%rdi), %eax
    cmpl 4(%rsi), %eax
    sete %al
    movzbl %al, %eax
    ret
