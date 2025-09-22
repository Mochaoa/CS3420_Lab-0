.data
prompt: .asciz "Enter a number: "
result_msg: .asciz "Factorial: %d\n"
.text
.globl _start

_start:
    	# Print prompt
    	li a7,4 #syscall for print string
    	la a0,prompt #load address of prompt
    	ecall
    	# Read integer input
    	li a7,5 #syscall for read integer
    	ecall  
    	mv t0,a0 #move input n to t0

    	# Initialize result (factorial = 1)
    	li a0,1 #a0 will hold the result
    
#Loop to calculate factorial
factorial_loop:
    	beqz t0,end_loop #if t0==0,end loop
    	mul a0,a0,t0 #result *= t0
    	addi t0,t0,-1 #t0--
    	j factorial_loop #repeat loop

end_loop:
    	#Print result
    	li a7,1 #syscall print integer
    	ecall #make syscall
    	#Exit
    	li a7,10 #syscall exit
    	ecall #make syscall