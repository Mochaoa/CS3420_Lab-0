.data
prompt: .asciz "Enter number of cattle: "
not_enough: .asciz "Not enough for bohali\n"
small_herd: .asciz "Small herd\n"
wealthy: .asciz "Wealthy cattle owner\n"

.text
.globl _start
_start:
    #Prompt user for input
    li a7, 4 #syscall:print string
    la a0, prompt #load address of prompt to register a0
    ecall
    li a7, 5 #syscall:read integer
    ecall
    mv t0, a0 #t0= number of cattle

    # Classification cattle owner
    li t1, 5 #t1= not enough
    li t2, 20 #t2= small herd

    blt t0,t1, not_enough_label
    blt t0,t2, small_herd_label

wealthy_label:
    li a7,4 # syscall:print string
    la a0,wealthy
    ecall
    j exit

not_enough_label:
    li a7, 4#syscall:print string
    la a0,not_enough
    ecall
    j exit

small_herd_label:
    li a7,4 #syscall:print string
    la a0, small_herd
    ecall

exit:
    li a7,10 #syscall:exit
    ecall
