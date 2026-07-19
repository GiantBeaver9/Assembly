
section .data

data_items:
    dq 3, 67, 5, 234, 66, 23, 1, 5132, 4
data_length equ ($ - data_items) / 8 ; calculate the number of items in the array

section .text
global _start
global _start_loop
global _exit_loop
_start:
    mov rsi, 0          ; move 0 into the index register
    lea rbx, [rel data_items] ; load the address of the data_items array into rbx
    mov rcx, data_length    ; set the length of the data_items array
    mov rdx, 0

_start_loop:

    cmp rsi, rcx
    jge _exit_loop
    
    mov  rax, [rbx + rsi * 8] ; move the next item into rax

    inc rsi
    cmp  rax, rdx        ; compare the current item with the max value
    jle _start_loop      ; jump back to the start of the loop

    mov rdx, rax        ; if the current item is greater, move it into rdx
    jmp _start_loop      ; jump back to the start of the loop

_exit_loop:
    mov rax, 60
    mov rdi, rdx
    syscall
