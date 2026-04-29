# EDIBERTO CHACON, Red ID: 819022445
# CompE271
#########################################################################################################
.data
ARRAY1:		.space	600			# MAKE SPACE FOR 600 BYTE DISPLAYED ARRAY
ARRAY2: 	.space  600			# MAKE SPACE FOR 600 BYTE HIDDEN ARRAY
ARRAY_ROW_SIZE:	.word	20			# ARRAY ROW SIZE SET TO 30
ARRAY_COL_SIZE:	.word	30			# ARRAY COLUMN SIZE SET TO 20

ROW1:		.ascii "******************************"
ROW2:		.ascii "*                            *"
ROW3:		.ascii "* ** * * ****                *"
ROW4:		.ascii "* ** * *                     *"
ROW5:		.ascii "* ** * * **                  *"
ROW6:		.ascii "*    * *                     *"
ROW7:		.ascii "* **** ****                  *"
ROW8:		.ascii "*                            *"
ROW9:		.ascii "*                            *"
ROW10:		.ascii "*                            *"
ROW11:		.ascii "*                            *"
ROW12:		.ascii "*                            *"
ROW13:		.ascii "*                            *"
ROW14:		.ascii "*                            *"
ROW15:		.ascii "*                            *"
ROW16:		.ascii "*                            *"
ROW17:		.ascii "*                            *"
ROW18:		.ascii "*                            *"
ROW19:		.ascii "*                            *"
ROW20:		.ascii "*                            *"
ROW21:		.ascii "*                            *"
ROW22:		.ascii "*                            *"
ROW23:		.ascii "*                            *"
ROW24:		.ascii "*                            *"
ROW25:		.ascii "*                            *"
ROW26:		.ascii "*                            *"
ROW27:		.ascii "*                            *"
ROW28:		.ascii "*                            *"
ROW29:		.ascii "*                            *"
ROW30:		.ascii "******************************"



ASTERISK:	.ascii "*"			# CREATE ASTERISK LABEL
NL:		.ascii	"\n"			# CREATE NEWLINE LABEL
SPACE:		.ascii " "			# CREATE SPACE LABEL
#########################################################################################################
.text

addi	$t0, $zero, 0 				# SET ARRAY INDEX VARIABLE

addi	$t1, $zero, 0				# SET I FOR LOOP COUNTER
lw	$t2, ARRAY_ROW_SIZE			# SET ARRAY ROW SIZE FOR LOOP MAXIMUM
lw	$t3, ARRAY_COL_SIZE			# SET ARRAY COLUMN SIZE FOR LOOP MAXIMUM

lb	$t6, SPACE				# SET $t3 TO ASCII VALUE FOR ' '
lb	$t7, ASTERISK				# SET $t3 TO ASCII VALUE FOR '*'

MAIN:
	jal	SHOWGRID			# JUMP TO [SHOW GRID] FUNCTION
	jal	end				# JUMP TO [END]
#FILL ARRAY FUNCTION####################################################################################
FILL_ARRAY:	
Row_While1:	
	bge	$t1, $t2, STEP2			# (int i = 0; i < ARRAY_ROW_SIZE; i++) GOTO STEP2
	addi	$t4, $zero, 0			# SET J FOR INNER LOOP COUNTER
Col_While1:	bge	$t4, $t3, NEXT_ROW1	# (int j = 0; j < ARRAY_COL_SIZE; j++)

		sb	$t6, ARRAY1($t0)	# STORE SPACE IN ARRAY

		addi	$t0, $t0, 1		# ADD OFFSET TO INDEX VARIABLE
		addi	$t4, $t4, 1		# INCREMENT j BY 1
		
		j	Col_While1		# REPEAT INNER LOOP
NEXT_ROW1:
	addi	$t1, $t1, 1			# INCREMENT i BY 1
	j	Row_While1			# REPEAT OUTER LOOP

STEP2:
	addi	$t0, $zero, 0			# RESET ARRAY INDEX VARIABLE
	addi	$t1, $zero, 0			# RESET i FOR LOOP
	la	$t8, ARRAY1($t0)		# LOAD ARRAY ADDRESS TO $t8
	addi	$t8, $t8, 570			# ADD OFFSET FOR LAST ROW IN ARRAY
	
Col_While2:
	bge	$t1, $t3, STEP3			#  for (int i = 0; i < GAME_BOUNDS_X; i++) GOTO STEP 3
	
	sb	$t7, ARRAY1($t0)		# array[0][i] = '*';
	sb	$t7, 0($t8)			# array[GAME_BOUNDS_Y - 1][i] = '*';
	
	addi	$t0, $t0, 1			# INCREMENT ARRAY INDEX VARIABLE BY 1
	addi	$t8, $t8, 1			# INCREMENT OFFESET-ARRAY INDEX VARIABLE BY 1
	
	addi	$t1, $t1, 1			# INCREMENT i BY 1
	
	j	Col_While2			# REPEART LOOP

STEP3:
	addi	$t0, $zero, 0			# RESET ARRAY INDEX VARIABLE 
	addi	$t1, $zero, 0			# RESET i FOR NEW LOOP

	addi	$t8, $zero, 30			# CREATE OFFSET VARIABLE TO INCREMENT ROWS
	
Row_While3:
	bge	$t1, $t2, After			# for (int i = 0; i < GAME_BOUNDS_Y; i++) GOTO After
	
	sb	$t7, ARRAY1($t0)		# array[i][0] = '*';
	sb	$t7, ARRAY1+29($t0)		# array[i][GAME_BOUNDS_X - 1] = '*';
	
	mul	$t0, $t8, $t1			# INCREMENT $t0 BY MULTIPLES OF 20
	
	addi	$t1, $t1, 1			# INCREMENT i BY 1
	
	j	Row_While3			# REPEAT LOOP

After:
	jr	$ra				# RETURN TO SHOWGRID
#########################################################################################################
SHOWGRID:
	sw	$ra, -4($sp)			# PRESERVE RETURN ADDRESS FOR [MAIN] FUNCTION
	jal	FILL_ARRAY			# JUMP AND LINK TO [FILL ARRAY] FUNCTION
	addi	$t0, $zero, 0			# RESET ARRAY INDEX VARIABLE
	addi	$t1, $zero, 0			# RESET i VARIABLE
Row_While4:	
	bge	$t1, $t2, After2		# (int i = 0; i < ARRAY_ROW_SIZE; i++) GOTO After2
	addi	$t4, $zero, 0			# SET J FOR INNER LOOP COUNTER
Col_While4:	
		bge	$t4, $t3, NEXT_ROW4	# (int j = 0; j < ARRAY_COL_SIZE; j++)
		
		lb	$a0, ARRAY1($t0)	#  printf ("%c", array[i][j]);
		li	$v0, 11
		syscall
		
		addi	$t0, $t0, 1		# INCREMENT ARRAY INDEX VARIABLE
		addi	$t4, $t4, 1		# INCREMENT j BY 1
		
		j	Col_While4		# REPEAT INNER LOOP
NEXT_ROW4:
	lb	$a0, NL				# printf ("\n");
	li	$v0, 11
	syscall
	
	addi	$t1, $t1, 1			# INCREMENT i BY 1
	
	j	Row_While4			# REPEAT OUTER LOOP
	
After2:
	lw	$ra, -4($sp)			# LOAD ADDRESS FOR [MAIN] FUNCTION
	jr	$ra				# JUMP TO [MAIN]

#########################################################################################################
end:
	li	$v0, 10				# EXIT 
