section .data
msg:    db  "Hello, world!", 0x0A
msg_len equ $ - msg

section .text
global _start

_start:
    ; write(1, msg, msg_len)
    mov     rax, 1          ; syscall: sys_write (1)
    mov     rdi, 1          ; fd: stdout
    lea     rsi, [rel msg]  ; buf: address of msg (PIC/rel-safe)
    mov     rdx, msg_len    ; count
    syscall

    ; exit(0)
    mov     rax, 60         ; syscall: sys_exit (60)
    xor     rdi, rdi        ; status 0
    syscall
