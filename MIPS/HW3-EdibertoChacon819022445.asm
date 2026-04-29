# Author:	Ediberto Chacon
# Date:		October 2, 2023
# Description:	Homework #3: Find 2D array content by row/col

.data
askrow:	.asciiz	"Enter row in the range [0..2]: "
askcol:	.asciiz	"Enter column in the range [0..4]: "
print:	.asciiz	"array[row][col] = "

# array oinitialization
array:
	.word	  1, 2, 3, 4, 5
	.word	  6, 7, 8, 9,10
	.word	  11,12,13,14,15

.text
# your code...

calcAdd:
	
	addi 	$t4,	$t4,	5	#add 5 per column
	mult	$t0,	$t4		#multiply row by 5
	
	add	$t0,	$t0,	$t1	#add number of columns to rows times columns
	sll 	$t3,	$t0,	2	#multiply by 4 per address
	
	add	$sp,	$sp,	$t3
	
	move	$a0,	$sp
	
	jr	$ra

main:
	la	$sp,	array
	
	li	$v0,	1
	syscall
	
	move	$t0,	$v0	#input for row
	
	li	$v0,	1
	syscall
	
	move	$t1,	$v0	#input for column
	
	jal calcAdd
	
	li	$v0,	1
	