# EDIBERTO CHACON, Red ID: 819022445
# CompE271
#########################################################################################################
.data
ARRAY1:		.space	600			# MAKE SPACE FOR 600 BYTE DISPLAYED ARRAY
ARRAY2: 	.space  600			# MAKE SPACE FOR 600 BYTE HIDDEN ARRAY
ARRAY_ROW_SIZE:	.word	20			# ARRAY ROW SIZE SET TO 30
ARRAY_COL_SIZE:	.word	30			# ARRAY COLUMN SIZE SET TO 20

ROW1:		.ascii "*******************************"
ROW2:		.ascii "*                             *"
ROW3:		.ascii "* ** * * **** *** **** * * ** *"
ROW4:		.ascii "* ** * *      ***      * * ** *"
ROW5:		.ascii "* ** * * ** *     * ** * * ** *"
ROW6:		.ascii "*    * *    * *** *    * *    *"
ROW7:		.ascii "* **** **** *     * **** **** *"
ROW8:		.ascii "*           * * * *           *"
ROW9:		.ascii "*** * *** * * * * * * *** * ***"
ROW10:		.ascii "*** * *** * *     * * *** * ***"
ROW11:		.ascii "*** *     * * *** * *     * ***"
ROW12:		.ascii "*** ******* *     * ******* ***"
ROW13:		.ascii "*                             *"
ROW14:		.ascii "* ** **** * ******* * **** ** *"
ROW15:		.ascii "*           *******           *"
ROW16:		.ascii "* ** * **** ******* **** * ** *"
ROW17:		.ascii "* ** *   **         **   * ** *"
ROW18:		.ascii "* ** *** ** *** *** ** *** ** *"
ROW19:		.ascii "*                             *"
ROW20:		.ascii "*******************************"



ASTERISK:	.ascii "*"			# CREATE ASTERISK LABEL
NL:		.ascii "\n"			# CREATE NEWLINE LABEL
SPACE:		.ascii " "			# CREATE SPACE LABEL

START_PROMPT:	.asciiz "\n\tPress ENTER to start"	# CREATE LABEL TO STARTING PROMPT
INSTRUCTIONS:	.asciiz	"\n\tUse WASD to move\n\t\t"	# CREATE LABEL TO MOVEMENT INSTRUCTIONS
PLAYGAP:	.asciiz	"\n\n\n\n\n\n\n\n\n\n\n\n"	# CREATE LABEL TO PLAYGAP TO SPACE PRINTED GRIDS
SCORE:		.asciiz "\nYour score is: "		# CREATE LABEL TO SCORE
#########################################################################################################
.text

	addi	$t0, $zero, 0 				# SET ARRAY INDEX VARIABLE
	la	$t0, ARRAY1				# SET $T0 TO ADDRESS OF FIRST ARRAY

	lw	$t2, ARRAY_ROW_SIZE			# SET ARRAY ROW SIZE FOR LOOP MAXIMUM
	lw	$t3, ARRAY_COL_SIZE			# SET ARRAY COLUMN SIZE FOR LOOP MAXIMUM

	lb	$t6, SPACE				# SET $t3 TO ASCII VALUE FOR ' '
	lb	$t7, ASTERISK				# SET $t3 TO ASCII VALUE FOR '*'

MAIN:
	jal	FILL_ARRAY			# JUMP AND LINK TO [FILL ARRAY] FUNCTION
	jal	HIDDEN_GRID			# JUMP AND LINK TO (HIDDEN GRID) FUNCTION
	
	addi	$t6, $zero, 0			# INITIALIZE "END" VARIABLE
	la	$t8, ARRAY1+495			# SET $t8 TO ADDRESS LOCATION OF PLAYER STARTING LOCATION IN ARRAY
	jal	SHOWGRID			# JUMP TO [SHOW GRID] FUNCTION
	addi	$t1, $zero, 0			# INITIALIZE "START" VARIABLE 
	jal	START				# JUMP TO [START] FUNCTION
	la	$t0, ARRAY1			# RESET $t0 TO ADDRESS OF "ARRAY1"
	la	$a0, INSTRUCTIONS
	la	$v0, 4
	syscall
	
	jal	SHOWGRID			# JUMP TO [SHOW GRID] FUNCTION
	jal	end				# JUMP TO [END]
#########################################################################################################
START:						# USES $t0, $t1

	la	$a0, START_PROMPT		# SET $a0 TO START PROMPT LABEL
	li	$v0, 4				# PRINT PROMPT STRING
	syscall 
	
	li	$v0, 12				# WAIT FOR "ENTER" INPUT
	syscall
	
	move	$t0, $v0			# SET $t0 TO "ENTER" ASCII VALUE: '10'
	
	bne	$t0, 10, START_ELSE		# if (enterStart == '\n')
	addi	$t1, $zero, 1			# *start = 1;
	addi	$t6, $zero, 1			# *end = 1;
	
	jr	$ra				# RETURN TO [MAIN] FUNCTION
	
START_ELSE:
	addi	$t1, $zero, 0			# *start = 0;
	
	jr	$ra				# RETURN TO [MAIN] FUNCTION
#########################################################################################################
FILL_ARRAY:					# USES $t0, $t1, $t2, $t3, $t4, $t6, $t7, $t8, $t9

	la	$t9, 0($t0)			# RESET ARRAY INDEX VARIABLE
	addi	$t1, $zero, 0			# SET I FOR LOOP COUNTER
Row_While1:	
	bge	$t1, $t2, STEP2			# (int i = 0; i < ARRAY_ROW_SIZE; i++) GOTO STEP2
	addi	$t4, $zero, 0			# SET J FOR INNER LOOP COUNTER
Col_While1:	bge	$t4, $t3, NEXT_ROW1	# (int j = 0; j < ARRAY_COL_SIZE; j++)

		sb	$t6, 0($t9)		# STORE SPACE IN ARRAY

		addi	$t9, $t9, 1		# ADD OFFSET TO INDEX VARIABLE
		addi	$t4, $t4, 1		# INCREMENT j BY 1
		
		j	Col_While1		# REPEAT INNER LOOP
NEXT_ROW1:
	addi	$t1, $t1, 1			# INCREMENT i BY 1
	j	Row_While1			# REPEAT OUTER LOOP

STEP2:
	la	$t9, 0($t0)			# RESET ARRAY INDEX VARIABLE
	addi	$t1, $zero, 0			# RESET i FOR LOOP
	la	$t8, 0($t0)			# LOAD ARRAY ADDRESS TO $t8
	addi	$t8, $t8, 570			# ADD OFFSET FOR LAST ROW IN ARRAY
	
Col_While2:
	bge	$t1, $t3, STEP3			#  for (int i = 0; i < GAME_BOUNDS_X; i++) GOTO STEP 3
	
	sb	$t7, 0($t9)			# array[0][i] = '*';
	sb	$t7, 0($t8)			# array[GAME_BOUNDS_Y - 1][i] = '*';
	
	addi	$t9, $t9, 1			# INCREMENT ARRAY INDEX VARIABLE BY 1
	addi	$t8, $t8, 1			# INCREMENT OFFESET-ARRAY INDEX VARIABLE BY 1
	
	addi	$t1, $t1, 1			# INCREMENT i BY 1
	
	j	Col_While2			# REPEART LOOP

STEP3:
	la	$t9, 0($t0)			# RESET ARRAY INDEX VARIABLE 
	addi	$t1, $zero, 0			# RESET i FOR NEW LOOP

Row_While3:
	bge	$t1, $t2, After			# for (int i = 0; i < GAME_BOUNDS_Y; i++) GOTO After
	
	sb	$t7, 0($t9)			# array[i][0] = '*';
	sb	$t7, 29($t9)			# array[i][GAME_BOUNDS_X - 1] = '*';
	
	addi	$t9, $t9, 30			# ADD 30 TO MOVE TO NEXT ROW
	
	addi	$t1, $t1, 1			# INCREMENT i BY 1
	
	j	Row_While3			# REPEAT LOOP

After:
	jr	$ra				# RETURN TO SHOWGRID
#########################################################################################################
HIDDEN_GRID:						# USES $t0
		
		la	$t0, ARRAY2			# LOAD $t0 WITH ADDRESS OF ARRAY2
		
		addi	$sp, $sp, -4
		sw	$ra, 0($sp)			# PUT RETURN ADDRESS ON THE STACK
		jal	FILL_ARRAY			# JUMP TO (FILL_ARRAY) FUNCTION
		
		lw	$ra, 0($sp)			# ASSIGN RETURN ADDRESS TO LOCKATION SAVED ON STACK
		addi	$sp, $sp, 4
		jr	$ra				# JUMP BACK TO [SHOW GRID] FUNCTION
#########################################################################################################
SHOWGRID:					# USES $t0, $t2, $t3, $t4, $t6, $t7
	addi	$sp, $sp, -8
	sw	$ra, 0($sp)			# PRESERVE RETURN ADDRESS FOR [MAIN] FUNCTION
SHOW_LOOP:					# BEING DO-WHILE
	jal	PLACE_PLAYER			# JUMP TO [PLACE PLAYER] FUNCTION
	addi	$t0, $zero, 0			# RESET ARRAY INDEX VARIABLE
	addi	$t7, $zero, 0			# RESET i VARIABLE
Row_While4:	
	bge	$t7, $t2, After2		# (int i = 0; i < ARRAY_ROW_SIZE; i++) GOTO After2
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
	
	addi	$t7, $t7, 1			# INCREMENT i BY 1
	
	j	Row_While4			# REPEAT OUTER LOOP
	
After2:
	beq	$t6, 0,	SHOW_END
	j	SHOW_LOOP
	
SHOW_END:
	lw	$ra, 0($sp)			# LOAD ADDRESS FOR [MAIN] FUNCTION
	addi	$sp, $sp, 8
	jr	$ra				# JUMP TO [MAIN]
	

#########################################################################################################
PLACE_PLAYER:					# USES $t1, $t7, $t9
	
	sw	$ra, 4($sp)			# SAVE RETURN ADDRESS ON STACK
	
	addi	$t7, $zero, 48			# SET $t7 TO '0' IN ASCII (THE PLAYER CHARACTER)
	
	bne	$t1, 1, PLACE_ENDING		# if (start == 1)
	
	jal	MOVE_PLAYER			# JUMP TO [MOVE PLAYER] FUNCTION
	jal	PROX_REVEAL			# JUMP TO [PROXIMITY REVEAL] FUNCTION
	
	la	$a0, PLAYGAP
	li	$v0, 4
	syscall
	la	$a0, SCORE
	li	$v0, 4
	syscall
	
PLACE_ENDING:
	sb	$t7, 0($t8)			# SET PLAYER STARTING LOCATION TO PLAYER CHARACTER CHARACTER VALUE
	
	lw	$ra, 4($sp)			# SET RETURN ADDRESS TO PC ADDRESS IN [SHOW GRID]
	jr	$ra				# JUMP BACK TO [SHOW GRID] FUNCTION
#########################################################################################################
MOVE_PLAYER:					# USES $t6, $t8, $t9
	
	sw	$ra, 8($sp)
	addi	$t9, $zero, 0			# INITIALIZE MOVEMENT VARIABLE
	
	li	$v0, 12
	syscall
	
	move	$t9, $v0
	
W:	bne	$t9, 87, w
	addi	$t6, $zero, -30
	jal	BOUNDS_CHECK
	jal	CONDITION_CHECK
w:	bne	$t9, 119, A
	addi	$t6, $zero, -30
	jal	BOUNDS_CHECK
	jal	CONDITION_CHECK
	
A:	bne	$t9, 65, a
	addi	$t6, $zero, -1
	jal	BOUNDS_CHECK
	jal	CONDITION_CHECK
a:	bne	$t9, 97, S
	addi	$t6, $zero, -1
	jal	BOUNDS_CHECK
	jal	CONDITION_CHECK
	
S:	bne	$t9, 83, s
	addi	$t6, $zero, 30
	jal	BOUNDS_CHECK
	jal	CONDITION_CHECK
s:	bne	$t9, 115, D
	addi	$t6, $zero, 30
	jal	BOUNDS_CHECK
	jal	CONDITION_CHECK
	
D:	bne	$t9, 68, d
	addi	$t6, $zero, 1
	jal	BOUNDS_CHECK
	jal	CONDITION_CHECK
d:	bne	$t9, 100, MOVE_ELSE
	addi	$t6, $zero,1
	jal	BOUNDS_CHECK
	jal	CONDITION_CHECK

MOVE_ELSE:
	bne	$t9, 48, MOVE_RETURN
	addi	$t6, $zero, 0
MOVE_RETURN:
	lw	$ra, 8($sp)
	jr	$ra				# JUMP BACK TO [PLACE PLAYER] FUCNTION
	
#########################################################################################################
BOUNDS_CHECK:
	add	$t8, $t8, $t6
	lb	$t5, 0($t8)
	bne	$t5, 42, BOUNDS_CHECK_END
	sub	$t8, $t8, $t6
BOUNDS_CHECK_END:
	jr	$ra
#########################################################################################################
CONDITION_CHECK:
	jr	$ra
#########################################################################################################
PROX_REVEAL:
	jr	$ra				# JUMP BACK TO [PLACE PLAYER] FUNCTION
#########################################################################################################
end:
	li	$v0, 10				# EXIT 
