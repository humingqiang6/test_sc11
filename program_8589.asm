section .data
    ; 定义要相加的数值
    num1 dd 10
    num2 dd 20

section .text
    global _start

_start:
    ; 使用寄存器计算和
    mov eax, [num1]    ; 将num1加载到eax寄存器
    add eax, [num2]    ; 将num2加到eax寄存器（结果在eax中）
    
    ; 退出程序
    mov ebx, eax       ; 将结果保存到ebx作为退出状态码
    mov eax, 1         ; 系统调用号：sys_exit
    int 0x80           ; 调用内核