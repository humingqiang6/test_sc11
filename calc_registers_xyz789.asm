; x86汇编程序 - 使用寄存器计算和并保存结果
; 使用nasm汇编器编译

section .data
    ; 数据段（如果需要输出可以使用）

section .bss
    ; 未初始化数据段
    result resb 4        ; 用于保存计算结果

section .text
    global _start

_start:
    ; 设置寄存器初值
    mov eax, 5           ; EAX = 5
    mov ebx, 15          ; EBX = 15
    mov ecx, 25          ; ECX = 25
    mov edx, 35          ; EDX = 35

    ; 将寄存器值相加
    mov esi, eax         ; 将EAX的值保存到ESI作为起始值
    add esi, ebx         ; ESI = ESI + EBX = 5 + 15 = 20
    add esi, ecx         ; ESI = ESI + ECX = 20 + 25 = 45
    add esi, edx         ; ESI = ESI + EDX = 45 + 35 = 80

    ; 将最终结果保存到内存位置
    mov [result], esi    ; 将ESI中的和保存到result内存位置

    ; 程序正常退出
    mov eax, 1           ; 系统调用号 (sys_exit)
    xor ebx, ebx         ; 设置退出状态为0
    int 0x80             ; 调用内核