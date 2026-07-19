bits 64

section .data
    msg db "Result: ", 0

section .text
global _start
global _add
global _sub
global _mul
global _div

_start:
    mov rax, 5
    mov rdi, 10
    call _add        ; rax = 5 + 10 = 15
    mov rbx, rax     ; save result
    
    mov rax, 60      ; exit syscall
    mov rdi, 143
    syscall

_add:
    add rax, rdi     ; rax = rax + rdi
    mov rbx, rax     ; save result

    mov rax, 1
    mov rdi, 1
    mov rsi, msg
    mov rdx, 8
    syscall           ; write "Result: " to stdout
    ret

_sub:
    sub rax, rdi     ; rax = rax - rdi
    ret

_mul:
    mul rdi          ; rax = rax * rdi
    ret

_div:
    div rdi          ; rax = rax / rdi (remainder in rdx)
    ret