.data
prompt: .asciz "Enter height of triangle: "
star: .asciz "*"
newline: .asciz "\n"

.text
.globl _start

_start:
    #print prompt
    	la a0, prompt #prompt user 
    	li a7, 4 #syscall: print string
    	ecall
    	#read input
    	li a7, 5 #syscall: print interger
    	ecall
 
    	mv s0,a0 #move a0 to s0
    	# Validate input
    	ble s0, zero, exit_program
    	#initialize variables
    	li t1, 1 # starts at 1
    
outer_loop:
    	#check if we've printed all lines
    	bgt t1, s0, exit_program
    
    	#calculate number of stars for current line (2*line - 1)
    	li t3, 2
    	mul t3, t1, t3 # 2 * line_number
    	addi t3, t3, -1 # 2 * line_number - 1
    
    	#print stars for current line
    	li t2, 0 # star counter for current line
    
print_stars:
    	#check if we've printed enough stars for this line
    	beq t2, t3, print_line_end
    
    	#print a star
    	la a0, star
    	li a7, 4
    	ecall
    
    	#increment star counter
    	addi t2, t2, 1
    	j print_stars
    
print_line_end:
    	#print newline
    	la a0, newline
    	li a7, 4
    	ecall
    
    	#move to next line
    	addi t1, t1, 1
    	j outer_loop

exit_program:
    	li a7, 10
	ecall
