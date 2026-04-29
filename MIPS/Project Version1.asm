.data
ARRAY_SIZE:	.word	600
ARRAY_ROW_SIZE:	.word	30
ARRAY_COL_SIZE:	.word	20
NL:	.ascii	"\n"
.text

lw	$t0, ARRAY_SIZE	# SET ARRAY SIZE (30x20)
sll	$t0, $t0, 2	# MULTIPLY BY 4 FOR ALIGNMENT
sub	$sp, $sp, $t0	# ALLOCATE SPACE ON THE STACK FOR ARRAY

addi	$t1, $zero, 0	# SET I FOR LOOP COUNTER
lw	$t2, ARRAY_ROW_SIZE	# SET ARRAY ROW SIZE FOR LOOP MAXIMUM
lw	$t3, ARRAY_COL_SIZE	# SET ARRAY COLUMN SIZE FOR LOOP MAXIMUM

addi	$t6, $zero, 42	# SET $t3 TO ASCII VALUE FOR '*'

FILL_ARRAY:	
Row_While:	
	bge	$t1, $t2, After	# (int i = 0; i <= ARRAY_ROW_SIZE; i++)
	addi	$t4, $zero, 0	#SET J FOR INNER LOOP COUNTER
Col_While:	bge	$t4, $t3, NEXT_ROW	# (int j = 0; j <= ARRAY_COL_SIZE; j++)
		#mul	$t5, $t4, 4	# MULTIPLY j VALUE BY 4 FOR MEMORY ALIGNMENT
		addi	$sp, $sp, 4	# ADD OFFSET TO STACK POINTER
		sw	$t6, 0($sp)	# STORE ASTERISK IN STACK ADDRESS
		
		lb	$a0, 0($sp)
		li	$v0, 11
		syscall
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
	
	