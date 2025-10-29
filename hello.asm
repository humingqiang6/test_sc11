.data
hello_msg:
    .ascii "Hello\n"
msg_len = . - hello_msg

.text
    .global _start

_start:
    # Write system call
    movl $4, %eax       # sys_write system call number
    movl $1, %ebx       # file descriptor (stdout)
    movl $hello_msg, %ecx   # pointer to the message
    movl $msg_len, %edx     # length of the message
    int $0x80           # call kernel

    # Exit system call
    movl $1, %eax       # sys_exit system call number
    movl $0, %ebx       # exit status
    int $0x80           # call kernel