# EDIBERTO CHACON, Red ID: 819022445


.data
ARRAY1:	.space	600
ARRAY2: .space 600
ARRAY_ROW_SIZE:	.word	30
ARRAY_COL_SIZE:	.word	20
NL:	.ascii	"\n"
.text

addi	$t0, $zero, 0 	# SET ARRAY OFFSET VARIABLE

addi	$t1, $zero, 0	# SET I FOR LOOP COUNTER
lw	$t2, ARRAY_ROW_SIZE	# SET ARRAY ROW SIZE FOR LOOP MAXIMUM
lw	$t3, ARRAY_COL_SIZE	# SET ARRAY COLUMN SIZE FOR LOOP MAXIMUM

addi	$t6, $zero, 42	# SET $t3 TO ASCII VALUE FOR '*'

FILL_ARRAY:	
Row_While:	
	bge	$t1, $t2, After	# (int i = 0; i <= ARRAY_ROW_SIZE; i++)
	addi	$t4, $zero, 0	#SET J FOR INNER LOOP COUNTER
Col_While:	bge	$t4, $t3, NEXT_ROW	# (int j = 0; j <= ARRAY_COL_SIZE; j++)
	
		sb	$t6, ARRAY1($t0)	# STORE ASTERISK IN STACK ADDRESS
		
		lb	$a0, ARRAY1($t0)
		li	$v0, 11
		syscall
		
		addi	$t0, $t0, 1	# ADD OFFSET TO STACK POINTER
		addi	$t4, $t4, 1	# INCREMENT j BY 1
		
		j	Col_While
NEXT_ROW:
	lb	$a0, NL
	li	$v0, 11
	syscall
	addi	$t1, $t1, 1	
	j	Row_While
After:
	li	$v0, 10	# EXIT 
	
	
