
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
    mov rdx, 0  ;
    jmp _decrement_rcx

_start_loop:

    cmp rsi, rcx
    jge _decrement_rcx
    
    mov rax, [rbx + rsi * 8]        ; rax = item[i]
    mov rdx, [rbx + rsi * 8 + 8]    ; rdx = item[i+1]

    cmp  rax, rdx        ; compare the current item with the max value
    jle _no_swap      ; jump back to the start of the loop
    mov [rbx + rsi * 8], rdx       ; store item[i+1] into position i
    mov [rbx + rsi * 8 + 8], rax   ; store item[i] into position i+1

    inc rsi
    
    jmp _start_loop      ; jump back to the start of the loop

_no_swap:
    inc rsi
    cmp rsi, rcx
    jl _start_loop      ; jump back to the start of the loop


_decrement_rcx:
    cmp rcx, 0
    je _exit_loop
    dec rcx
    mov rsi, 0
    jmp _start_loop

_exit_loop:
    mov rax, 60
    mov rdi, rdx
    syscall
