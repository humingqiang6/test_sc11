; x86汇编程序：使用寄存器计算和
section .data
    ; 数据段（可选）

section .bss
    ; 未初始化数据段

section .text
    global _start

_start:
    ; 使用寄存器进行加法运算
    mov eax, 5       ; 将数值5加载到EAX寄存器
    mov ebx, 7       ; 将数值7加载到EBX寄存器
    mov ecx, 3       ; 将数值3加载到ECX寄存器
    add eax, ebx     ; EAX = EAX + EBX (5 + 7 = 12)
    add eax, ecx     ; EAX = EAX + ECX (12 + 3 = 15)
    
    ; 此时EAX寄存器包含三个数的和：15
    
    ; 将结果保存到内存位置（可选）
    mov [result_location], eax
    
    ; 退出程序
    mov eax, 1       ; sys_exit系统调用号
    mov ebx, 0       ; 退出状态
    int 0x80         ; 调用内核

section .data
    result_location dd 0    ; 用于存储结果的内存位置