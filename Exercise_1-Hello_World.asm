.data #Declaring initialized data 
msg: .asciz "Hello World\n" 
.text #provides an area below for exacutable code

_start: #code execution begins
	la a0, msg #load msg to register a0
	li a7, 4 #print string "Hello world"
	ecall
	li a7, 10 #exit
	ecall #call  register a0 and a7 to print msg
	
	