Assignment 1: Numeric Data Inspector

A. Project Overview
This assignment is an introduction to x86-64 assembly programming using NASM syntax. The goal of task1.asm is to show how numbers of different sizes are stored in memory, how data is moved between memory and registers, and how basic math operations work on the CPU. In the program, I declare a few variables and a constant, load them into registers, copy them into .bss output variables, run addition, subtraction, multiplication, unsigned division, and one signed addition, and save all results back to memory.

B. Environment and Program Structure
I used SASM with NASM in x86-64 mode. The program has three main sections: section .data for initialized variables and the MULTIPLIER constant, section .bss for uninitialized output and result space using resq 1, and section .text with global main and main: as the entry point. Registers hold values the CPU is actively working on, while memory stores data across the program. Moving data usually goes from memory to a register and then to memory because x86-64 does not allow direct memory-to-memory mov.

C. Data Representation
Declared variables and sizes: byte_value is 1 byte, word_value is 2 bytes, dword_value is 4 bytes, qword_value is 8 bytes, first_number is 8 bytes, second_number is 8 bytes, signed_number is 8 bytes, and MULTIPLIER is a constant that does not take memory as a variable.

Questions and answers:


1.	Decimal is base-10, binary is base-2, and hexadecimal is base-16, which is a shorter way to read binary because one hex digit is 4 bits.
2.	42 in binary is 101010, and in hex it is 0x2A.
3.	A byte is 8 bits, a word is 16 bits, a doubleword is 32 bits, and a quadword is 64 bits.
4.	Unsigned integers only represent zero and positive numbers, while signed integers can also represent negative numbers.
5.	In two's complement, a negative number is made by inverting all bits of the positive value and adding 1.
6.	x86-64 uses little-endian, so the least significant byte is at the lowest memory address. For qword_value, the bytes in memory from lowest to highest address are 88 77 66 55 44 33 22 11. It makes hardware design simpler when reading smaller parts of a value from the same address.
7.	Registers are small, very fast storage inside the CPU, while memory is much larger, slower, and addressed by byte.
8.	MOVZX loads a smaller value into a larger register and fills the remaining upper bits with zeros.
9.	MOV copies matching operand sizes, while MOVZX explicitly zero-extends a smaller source into a larger destination.
10.	The instruction pointer tracks the address of the next instruction to run, and general-purpose registers hold operands, addresses, and intermediate math results.
D. Implementation and Results
For data transfers, I used movzx for byte_value and word_value into rax and rbx, and mov for dword_value, qword_value, first_number, and second_number, then stored them into the .bss variables. For arithmetic, I used add, sub, imul on first_number and second_number, div after clearing rdx with xor rdx, rdx so rdx:rax held the dividend, and add for signed_number plus second_number.

Assignment 1: Numeric Data Inspector

A. Project Overview
This assignment is an introduction to x86-64 assembly programming using NASM syntax. The goal of task1 is to show how numbers of different sizes are stored in memory, how data is moved between memory and registers, and how basic math operations work on the CPU. In the program, I declare a few variables and a constant, load them into registers, copy them into .bss output variables, run addition, subtraction, multiplication, unsigned division, and one signed addition, and save all results back to memory.

B. Environment and Program Structure
I used SASM with NASM in x86-64 mode. The program has three main sections: section .data for initialized variables and the MULTIPLIER constant, section .bss for uninitialized output and result space using resq 1, and section .text with global main and main: as the entry point. Registers hold values the CPU is actively working on, while memory stores data across the program. Moving data usually goes from memory to a register and then to memory because x86-64 does not allow direct memory-to-memory mov.

C. Data Representation
Declared variables and sizes: byte_value is 1 byte, word_value is 2 bytes, dword_value is 4 bytes, qword_value is 8 bytes, first_number is 8 bytes, second_number  is 8 bytes, signed_number is 8 bytes, and MULTIPLIER is a constant that does not take memory as a variable.

Questions and answers:


1.	Decimal is base-10, binary is base-2, and hexadecimal is base-16, which is a shorter way to read binary because one hex digit is 4 bits.
2.	42 in binary is 101010, and in hex it is 0x2A.
3.	A byte is 8 bits, a word is 16 bits, a doubleword is 32 bits, and a quadword is 64 bits.
4.	Unsigned integers only represent zero and positive numbers, while signed integers can also represent negative numbers.
5.	In two's complement, a negative number is made by inverting all bits of the positive value and adding 1.
6.	x86-64 uses little-endian, so the least significant byte is at the lowest memory address. For qword_value the bytes in memory from lowest to highest address are 88 77 66 55 44 33 22 11. It makes hardware design simpler when reading smaller parts of a value from the same address.
7.	Registers are small, very fast storage inside the CPU, while memory is much larger, slower, and addressed by byte.
8.	MOVZX loads a smaller value into a larger register and fills the remaining upper bits with zeros.
9.	MOV copies matching operand sizes, while MOVZX explicitly zero-extends a smaller source into a larger destination.
10.	The instruction pointer tracks the address of the next instruction to run, and general-purpose registers hold operands, addresses, and intermediate math results.
D. Implementation and Results
For data transfers, I used movzx for byte_value and word_value into rax and rbx, and mov for dword_value, qword_value, first_number, and second_number, then stored them into the .bss variables. For arithmetic, I used add, sub, imul on first_number and second_number, div after clearing rdx with xor rdx, rdx so rdx:rax held the dividend, and add for signed_number plus second_number.

Results:
`out_byte`: expected '0x2A'
`out_word`: expected '0x1234'
`out_dword`: expected '0x12345678'
`out_qword`: expected '0x1122334455667788'
`add_result` (125 + 8): expected '133'
`sub_result` (125 - 8): expected '117'
`mul_result` (125 * 8): expected '1000'
`div_quotient` (125 / 8): expected '15'
`div_remainder` (125 % 8): expected '5' 
`signed_result` (-37 + 8): expected '-29' 

 
E. Instructions to Assemble and Run
Open SASM, set the mode to x86-64 with NASM selected, open, build and run the program, and check the register and memory panes to verify the results.

F. Reflection
Working on this assignment showed me how much a high-level language hides. Even basic math like division needs proper register setup and careful operand sizes so there is no garbage in the upper bits.

I also saw how tightly registers, memory, and instructions fit together: every step has to be explicit, and one wrong size or uninitialized register breaks the result. Assembly is slower to write and easier to mess up than high-level languages, but checking it in SASM made what the CPU actually does much easier to understand.

 
E. Instructions to Assemble and Run
Open SASM, set the mode to x86-64 with NASM selected, open, build and run the program, and check the register and memory panes to verify the results.

F. Reflection
Working on this assignment showed me how much a high-level language hides. Even basic math like division needs proper register setup and careful operand sizes so there is no garbage in the upper bits.

I also saw how tightly registers, memory, and instructions fit together: every step has to be explicit, and one wrong size or uninitialized register breaks the result. Assembly is slower to write and easier to mess up than high-level languages, but checking it in SASM made what the CPU actually does much easier to understand.
 

