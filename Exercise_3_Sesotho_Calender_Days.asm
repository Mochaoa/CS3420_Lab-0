.data
prompt: .asciz "Enter a digit [1-7] to fine the corresponding Sesotho month: "
month1: .asciz "Pherekhong\n"
month2: .asciz "Hlakola\n"
month3: .asciz "Hlakubele\n"
month4: .asciz "`Mesa\n"
month5: .asciz "Mots`eanong\n"
month6: .asciz "Phuptjane\n"
month7: .asciz "Phupu\n"
invalid_input: .asciz "Invalid input\n"
month_table:
    .word month1, month2, month3, month4, month5, month6, month7

.text
.globl _start
_start:
	#prompt user
	la a0, prompt 
	li a7, 4 #syscall: print string
	ecall
	li a7,5 #syscall: read interger
	ecall
	mv a1,a0 #move a0 to a1
    	#check for valid input (1-7)
    	li t0, 1
    	blt a1, t0, invalid_input_label
    	li t0, 7
    	bgt a1, t0, invalid_input_label
    	#calculate offset for the jump table
    	addi t0, a1, -1  #adjust for 0-based indexing
    	slli t0, t0, 2   #multiply by 4 (size of a word) to get byte offset
    	la t1, month_table
    	add t0, t0, t1 #t0 now holds the address of the desired string pointer
    	# Load the address of the string from the jump table
    	lw a0, 0(t0)
    	li a7, 4 #syscall:print string
    	ecall
    	#exit the program
    	li a7, 10 #syscall:exit
    	ecall
invalid_input_label:
    	la a0, invalid_input
    	li a7, 4 #syscall:print string
    	ecall
    	li a7, 10 #syscall:exit
    	ecall
