; Lizogubova Anastassiya IT - 2808
section .data
    ; Part A
    byte_value    db 0x2A                 
    word_value    dw 0x1234              
    dword_value   dd 0x12345678           
    qword_value   dq 0x1122334455667788   

    first_number  dq 125                  
    second_number dq 8                  
    signed_number dq -37                 

    MULTIPLIER    equ 3                  

section .bss
 
    out_byte      resq 1
    out_word      resq 1
    out_dword     resq 1
    out_qword     resq 1
    out_first     resq 1
    out_second    resq 1

 
    add_result    resq 1                 
    sub_result    resq 1                  
    mul_result    resq 1                 
    div_quotient  resq 1                 
    div_remainder resq 1                  
    signed_result resq 1                 

section .text
    global main

main:
    ; Part B
    movzx rax, byte [byte_value]         
    mov   [out_byte], rax

    movzx rbx, word [word_value]          
    mov   [out_word], rbx

    mov   eax, [dword_value]             
    mov   [out_dword], rax

    mov   rcx, [qword_value]             
    mov   [out_qword], rcx

    mov   r8,  [first_number]             
    mov   r9,  [second_number]            
    mov   [out_first], r8
    mov   [out_second], r9

    ; Part C
 
    mov   rax, r8
    add   rax, r9
    mov   [add_result], rax

    
    mov   rax, r8
    sub   rax, r9
    mov   [sub_result], rax

   
    mov   rax, r8
    imul  rax, r9
    mov   [mul_result], rax


    xor   rdx, rdx                        
    mov   rax, r8
    div   r9                             
    mov   [div_quotient], rax
    mov   [div_remainder], rdx


    mov   rax, [signed_number]
    add   rax, r9
    mov   [signed_result], rax

    xor   eax, eax                       
    ret
