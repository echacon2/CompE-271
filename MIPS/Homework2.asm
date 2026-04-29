# Author:	Ediberto Chacon
# Date:		Sept 18, 2023
# Description:	Homework 2

.data			# add this stuff to the data segment

			# load the hello string into data memory
hello:	.asciiz "Ediberto Chacon, 819022445\n" 

int:	.word	4
result: .word 0
.text              	# now we're in the text segment
	
	li   $v0, 4	    # set up print string syscall
	la   $a0, hello	# argument to print string
	syscall		    # tell the OS to do the syscall
	
	li $v0, 5
	la $a0, int
	syscall
	
	lw $t0, int
	sll $t1, $t0, 3
	
	sw $t1, result

	li $v0, 1
	syscall
	
	li   $v0, 10	# set up exit syscall
	syscall		    # tell the OS to do the syscall