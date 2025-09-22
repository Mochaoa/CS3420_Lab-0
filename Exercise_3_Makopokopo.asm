.data
prompt: .asciz "Enter the quantity of grains in litres: "
result: .asciz " Makokopo, Remaining litres: "

.text
.globl _start
_start:
    #Prompt user for input
    li a7, 4 # syscall:print string
    la a0, prompt # store prompt in register a0
    ecall

    #Read input
    li a7, 5 # syscall:read integer
    ecall
    mv t0, a0 #t0 = quantity of grains in litres

    #calculate makokopo and remaining litres
    li t1, 20 #t1 = 20L
    div t2, t0, t1 #t2 = number of makokopo
    rem t3, t0, t1 #t3 = remaining litres

    #Print result
    li a7, 1 #syscall:print integer
    mv a0, t2 #number of makokopo
    ecall
    li a7, 4 #syscall:print string
    la a0, result
    ecall

    li a7, 1 #syscall for print integer
    mv a0, t3 #remaining litres
    ecall

    li a7, 10 #syscall for exit
    ecall
