# EDIBERTO CHACON, Red ID: 819022445
# NOVEMBER 29TH, 2023
# CompE271
#########################################################################################################
.data
ARRAY1:		.space	600			# MAKE SPACE FOR 600 BYTE DISPLAYED ARRAY
ARRAY2: 	.space  600			# MAKE SPACE FOR 600 BYTE HIDDEN ARRAY
ARRAY_ROW_SIZE:	.word	20			# ARRAY ROW SIZE SET TO 30
ARRAY_COL_SIZE:	.word	30			# ARRAY COLUMN SIZE SET TO 20

Initial_seed:	.word	0x55AAFF00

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
G:		.ascii "G"			# CREATE G LABEL
Q:		.ascii "Q"			# CREATE Q LABEL
NL:		.ascii "\n"			# CREATE NEWLINE LABEL
SPACE:		.ascii " "			# CREATE SPACE LABEL

START_PROMPT:	.asciiz "\n\tPress ENTER to start"	# CREATE LABEL TO STARTING PROMPT
INSTRUCTIONS:	.asciiz	"\n\tUse WASD to move\n\t\t"	# CREATE LABEL TO MOVEMENT INSTRUCTIONS
PLAYGAP:	.asciiz	"\n\n\n\n\n\n\n\n\n\n\n\n"	# CREATE LABEL TO PLAYGAP TO SPACE PRINTED GRIDS
SCORE:		.asciiz "\nYour score is: "		# CREATE LABEL TO SCORE
#########################################################################################################
.text

	addi	$t0, $zero, 0 			# SET ARRAY INDEX VARIABLE
	la	$t0, ARRAY1			# SET $T0 TO ADDRESS OF FIRST ARRAY

	lw	$t2, ARRAY_ROW_SIZE		# SET ARRAY ROW SIZE FOR LOOP MAXIMUM
	lw	$t3, ARRAY_COL_SIZE		# SET ARRAY COLUMN SIZE FOR LOOP MAXIMUM

	lb	$t6, SPACE			# SET $t3 TO ASCII VALUE FOR ' '
	lb	$t7, ASTERISK			# SET $t3 TO ASCII VALUE FOR '*'

MAIN:
	addi	$sp, $sp, -36			# MAKE SPACE ON STACK TO STORE VARIABLES
	
	jal	FILL_ARRAY			# JUMP AND LINK TO [FILL ARRAY] FUNCTION
	jal	HIDDEN_GRID			# JUMP AND LINK TO (HIDDEN GRID) FUNCTION
	
	addi	$t6, $zero, 0			# INITIALIZE "END" VARIABLE
	addi	$t8, $zero, 495			# SET $t8 TO ADDRESS LOCATION OF PLAYER STARTING LOCATION IN ARRAY
	jal	SHOWGRID			# JUMP TO [SHOW GRID] FUNCTION
	addi	$t1, $zero, 0			# INITIALIZE "START" VARIABLE 
	jal	START				# JUMP TO [START] FUNCTION
	
	sw	$zero, 20($sp)			# SET SCORE TO ZERO
	la	$a0, INSTRUCTIONS		# PRINT INSTRUCTIONS
	la	$v0, 4
	syscall
	
	jal	SHOWGRID			# JUMP TO [SHOW GRID] FUNCTION
	addi	$sp, $sp, 36			# POP OFF STACK SPACE
	
	jal	end				# JUMP TO [END]
#########################################################################################################
# PROMPT THE USER TO START THE GAME 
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
# FILLS ARRAY PASSED AS AN ARGUEMENT WITH GAME BOARD CHARACTERS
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
# FILL 2ND ARRAY WITH GAME BOARD
HIDDEN_GRID:						# USES $t0, $t4, $t5, $t7, $t8, $t9
		
		la	$t0, ARRAY2			# LOAD $t0 WITH ADDRESS OF ARRAY2
		
		addi	$sp, $sp, -4
		sw	$ra, 0($sp)			# PUT RETURN ADDRESS ON THE STACK
		jal	FILL_ARRAY			# JUMP TO (FILL_ARRAY) FUNCTION
		
		addi	$t4, $zero, 0			# SET INCREMENTER TO ZERO
		
		li	$v0, 30				# GET SYSTEM TIME FROM SYSCALL
		syscall
		move	$t7, $a0
		
HIDDEN_LOOP:	bge	$t4, 6, HIDDEN_ELSE		# GENERATE ITEMS 5 TIMES
		
		jal	LFSR				# JUMP TO [LFSR] FUNCTION
		
		lb	$t8, G
CHECK_ASK1:	
		lb	$t9, ARRAY2($t5)		# LOAD BYTE AT ARRAY2($t5)
		bne	$t9, 32, RESHUFFLE_G		# IF ARRAY2($t5) == ' '
		sb	$t8, ARRAY2($t5)		# PLACE G IN RANDOM LOCATION
		
		j	PLACE_Q				
RESHUFFLE_G:	
		jal	LFSR				# RESHUFFLE G
		j	CHECK_ASK1

PLACE_Q:
		jal	LFSR				# JUMP TO [LFSR] FUNCTION
		
		lb	$t8, Q
CHECK_ASK2:	
		lb	$t9, ARRAY2($t5)		# LOAD BYTE AT ARRAY2($t5)
		bne	$t9, 32, RESHUFFLE_Q		# IF ARRAY2($t5) == ' '
		sb	$t8, ARRAY2($t5)		# PLACE Q IN RANDOM LOCATION
		
		j	NEXT_ITERATION
RESHUFFLE_Q:	
		jal	LFSR				# RESHUFFLE Q
		j	CHECK_ASK2
		
NEXT_ITERATION:
		add	$t4, $t4, 1			# INCREMENT i BY 1
		
		j	HIDDEN_LOOP			# REPEART FOR LOOP
		
HIDDEN_ELSE:	lw	$ra, 0($sp)			# ASSIGN RETURN ADDRESS TO LOCKATION SAVED ON STACK
		addi	$sp, $sp, 4
		jr	$ra				# JUMP BACK TO [SHOW GRID] FUNCTION
#########################################################################################################
# ITERATES THROUGH ARRAY TO PRINT OUT TO CONSOLE
SHOWGRID:					# USES $t0, $t2, $t3, $t4, $t6, $t7
	sw	$ra, 0($sp)			# PRESERVE RETURN ADDRESS FOR [MAIN] FUNCTION
SHOW_LOOP:					# BEING DO-WHILE
	jal	PLACE_PLAYER			# JUMP TO [PLACE PLAYER] FUNCTION
	
	lw	$t2, ARRAY_ROW_SIZE		# SET ARRAY ROW SIZE FOR LOOP MAXIMUM
	lw	$t3, ARRAY_COL_SIZE		# SET ARRAY COLUMN SIZE FOR LOOP MAXIMUM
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
	beq	$t6, 0,	SHOW_END		# while (*end != 0);

	j	SHOW_LOOP
	
SHOW_END:
	lw	$ra, 0($sp)			# LOAD ADDRESS FOR [MAIN] FUNCTION
	jr	$ra				# JUMP TO [MAIN]
	

#########################################################################################################
# RUNS A SERIES OF FUNCTIONS TO UPDATE GAME PIECES
PLACE_PLAYER:					# USES $t1, $t6, $t7
	
	sw	$ra, 4($sp)			# SAVE RETURN ADDRESS ON STACK
	
	bne	$t1, 1, PLACE_ENDING		# if (start == 1)

	sw	$t1, 12($sp)			# SAVE START VALUE
	sw	$t6, 16($sp)			# SAVE END VALUE
	
	lw	$t1, 20($sp)			# LOAD SCORE VARIABLE VALUE
	jal	MOVE_PLAYER			# JUMP TO [MOVE PLAYER] FUNCTION
	jal	PROX_REVEAL			# JUMP TO [PROXIMITY REVEAL] FUNCTION
	
	la	$a0, PLAYGAP			# LOADS $a0 WITH "PLAYGAP" STRING
	li	$v0, 4	
	syscall
	la	$a0, SCORE			# LOADS $a0 WITH "SCORE" STRING
	li	$v0, 4
	syscall
	la	$a0, 0($t1)			# LOADS $a0 WITH SCORE VARIABLE
	li	$v0, 1
	syscall
	lb	$a0, NL				# PRINTS A NEWLINE AFTER THE SCORE INTEGER
	li	$v0, 11
	syscall
	
	sw	$t1, 20($sp)			# STORE SCORE VARIABLE VALUE ON STACK
	lw	$t1, 12($sp)			# RELOAD START VALUE
	lw	$t6, 16($sp)			# RELOAD END VALUE
PLACE_ENDING:
	addi	$t7, $zero, 48			# SET $t7 TO '0' IN ASCII (THE PLAYER CHARACTER)
	sb	$t7, ARRAY1($t8)		# SET PLAYER STARTING LOCATION TO PLAYER CHARACTER CHARACTER VALUE
	
	lw	$ra, 4($sp)			# SET RETURN ADDRESS TO PC ADDRESS IN [SHOW GRID]
	jr	$ra				# JUMP BACK TO [SHOW GRID] FUNCTION
#########################################################################################################
# TAKE INPUT FROM PLAYER AND UPDATE CHARACTER POSITION
MOVE_PLAYER:					# USES $t5, $t6, $t8, $t9
	
	sw	$ra, 8($sp)
	
	addi	$t9, $zero, 0			# INITIALIZE MOVEMENT VARIABLE
	
	li	$v0, 12				# GET CHARACTER INPUT FOR PLAYER MOVEMENT
	syscall
	
	move	$t9, $v0

	lb	$t5, SPACE			# REPLACE PREVIOUS PLAYER CHARACTER POSITION WITH ' '
	sb	$t5, ARRAY1($t8)
	
W:	bne	$t9, 87, w			# if (movement == 'w' || movement == 'W')
	addi	$t6, $zero, -30			# *y += -1;
	jal	BOUNDS_CHECK			# JUMP TO [BOUNDS CHECK] FUNCTION
	jal	CONDITION_CHECK			# JUMP TO [CONDITION CHECK] FUNCTION
w:	bne	$t9, 119, A			
	addi	$t6, $zero, -30			# *y += -1;
	jal	BOUNDS_CHECK			# JUMP TO [BOUNDS CHECK] FUNCTION
	jal	CONDITION_CHECK			# JUMP TO [CONDITION CHECK] FUNCTION
	
A:	bne	$t9, 65, a			# else if (movement == 'a' || movement == 'A')
	addi	$t6, $zero, -1			# *x += -1;
	jal	BOUNDS_CHECK			# JUMP TO [BOUNDS CHECK] FUNCTION
	jal	CONDITION_CHECK			# JUMP TO [CONDITION CHECK] FUNCTION
a:	bne	$t9, 97, S
	addi	$t6, $zero, -1			# *x += -1;
	jal	BOUNDS_CHECK			# JUMP TO [BOUNDS CHECK] FUNCTION
	jal	CONDITION_CHECK			# JUMP TO [CONDITION CHECK] FUNCTION
	
S:	bne	$t9, 83, s			# else if (movement == 's' || movement == 'S')
	addi	$t6, $zero, 30			# *y += 1;
	jal	BOUNDS_CHECK			# JUMP TO [BOUNDS CHECK] FUNCTION
	jal	CONDITION_CHECK			# JUMP TO [CONDITION CHECK] FUNCTION
s:	bne	$t9, 115, D
	addi	$t6, $zero, 30			# *y += 1;
	jal	BOUNDS_CHECK			# JUMP TO [BOUNDS CHECK] FUNCTION
	jal	CONDITION_CHECK			# JUMP TO [CONDITION CHECK] FUNCTION
	
D:	bne	$t9, 68, d			# else if (movement == 'd' || movement == 'D')
	addi	$t6, $zero, 1			# *x += 1;
	jal	BOUNDS_CHECK			# JUMP TO [BOUNDS CHECK] FUNCTION
	jal	CONDITION_CHECK			# JUMP TO [CONDITION CHECK] FUNCTION
d:	bne	$t9, 100, MOVE_ELSE
	addi	$t6, $zero,1			# *x += 1;
	jal	BOUNDS_CHECK			# JUMP TO [BOUNDS CHECK] FUNCTION
	jal	CONDITION_CHECK			# JUMP TO [CONDITION CHECK] FUNCTION

MOVE_ELSE:
	bne	$t9, 48, MOVE_RETURN		# IF PLAYER ENTERS '0', 'END' VARIABLE IS SET TO ZERO - THE GAME ENDS
	addi	$t6, $zero, 0
	sw	$t6, 16($sp)
MOVE_RETURN:
	lw	$ra, 8($sp)
	jr	$ra				# JUMP BACK TO [PLACE PLAYER] FUCNTION
	
#########################################################################################################
# CHECK TO SEE IF TRYING TO MOVE INTO WALL
BOUNDS_CHECK:					# USES $t5, $t6, $t8
	add	$t8, $t8, $t6			# ADD ADDRESS OFFSET TO PLAYER ADDRESS LOCATION
	lb	$t5, ARRAY2($t8)		# LOAD THE LOWER BYTE OF $t8 INTO $t5
	bne	$t5, 42, BOUNDS_CHECK_END	# if (array[*y][*x] == '*')
	sub	$t8, $t8, $t6			# SUBTRACT ADDRESS OFFSET
BOUNDS_CHECK_END:
	jr	$ra				# JUMP BACK TO [MOVE_PLAYER] FUNCTION
#########################################################################################################
# CHECK FOR GAME CHANGING CONDITIONS		
CONDITION_CHECK:				# USES $t1, $t4, $t5, $t6, $t7, $t8
	sw	$ra, 24($sp)			# STORE RETURN ADDRESS TO [MOVE_PLAYER] FUNCTION
	lb	$t6, ARRAY2($t8)
	bne	$t6, 71, next_condition		# if (array2[*y][*x] == 'G')
	addi	$t1, $t1, 1			# *score += 1;
	addi	$t7, $zero, 32			# SET $t7 TO ' '
	sb	$t7, ARRAY2($t8)		# REPLACE LOCATION OF 'G' CHARACTER WITH ' '
	
	li	$v0, 30				# CALL TIME RETURN SYSTEM CALL
	syscall
	move	$t7, $a0
	sw	$t8, 28($sp)			# STORE PLAYER LOCATION ON STACK
	jal	LFSR				# reshuffleGoals (array, array2, y, x);
COND_CHECK_ASK1:	
	lb	$t4, ARRAY2($t5)
	bne	$t4, 32, COND_RESHUFFLE		# IF ARRAY2($t5) == ' '
	lb	$t4, G
	sb	$t4, ARRAY2($t5)		# array2[rand_Y][rand_X] = 'G';
	
	lw	$t8, 28($sp)			# LOAD PLAYER LOCATION IN $t8
	lw	$ra, 24($sp)
	jr	$ra
COND_RESHUFFLE:
	jal	LFSR				# reshuffleGoals (array, array2, y, x);
	j	COND_CHECK_ASK1
	
next_condition:	
	bne	$t6, 81, DO_NOTHING		# if (array2[*y][*x] == 'Q')
	sb	$t6, ARRAY1($t8)
	
	li	$v0, 30				# CALL TIME RETURN SYSTEM CALL
	syscall
	move	$t7, $a0

	jal	LFSR
COND_CHECK_ASK2:	
	lb	$t4, ARRAY2($t5)
	bne	$t4, 32, COND_RESHUFFLE2	# IF ARRAY2($t5) == ' '
	move	$t8, $t5			# SET $t8 TO NEW PLAYER LOCATION

	lw	$ra, 24($sp)
	jr	$ra
COND_RESHUFFLE2:
	jal	LFSR				# reshuffleGoals (array, array2, y, x);
	j	COND_CHECK_ASK2
	
DO_NOTHING:
	jr	$ra
#########################################################################################################
# CHECKS TO SEE IF THERE ARE OBJECTIVE PIECES NEAR PLAYER CHARACTER
PROX_REVEAL:
	addi	$t4, $zero, 0		# int printG = 0;
	
	addi	$t5, $zero, 0		# INITIALIZE i FOR INNER FOR LOOP
OUT_LOOP:
	bgt	$t5, 3, LOOP_DONE	# for (int i = 0; i <= 3; i++)
	addi	$t6, $zero, 0		# INITIALIZE j FOR OUTER FOR LOOP
IN_LOOP:
		bgt	$t6, 3, NEXT_LOOP	# for (int j = 0; j <= 3; j++)
		
DOWN_RIGHT:	addi	$t7, $zero, 0
		mul	$t7, $t6, 30
		add	$t3, $zero, $t7
		add	$t3, $t3, $t5
		add	$t3, $t8, $t3
		lb	$t2, ARRAY2($t3)
		
		bne	$t2, 71, DOWN_LEFT	# if (array2[(*y + j)][(*x + i)] == 'G')
		sb	$t2, ARRAY1($t3)	# array[(*y + j)][(*x + i)] = 'G';
		addi	$t4, $zero, 1		# printG = 1;
		
DOWN_LEFT:	addi	$t7, $zero, 0
		mul	$t7, $t6, 30
		add	$t3, $zero, $t7
		sub	$t3, $t3, $t5
		add	$t3, $t8, $t3
		lb	$t2, ARRAY2($t3)
		
		bne	$t2, 71, UP_RIGHT	# else if (array2[*y + j][*x - i] == 'G')
		sb	$t2, ARRAY1($t3)
		addi	$t4, $zero, 1
		
UP_RIGHT:	addi	$t7, $zero, 0
		mul	$t7, $t6, -30
		add	$t3, $zero, $t7
		add	$t3, $t3, $t5
		add	$t3, $t8, $t3
		lb	$t2, ARRAY2($t3)
		
		bne	$t2, 71, UP_LEFT	#  else if (array2[(*y - j)][(*x + i)] == 'G')
		sb	$t2, ARRAY1($t3)
		addi	$t4, $zero, 1
		
UP_LEFT:	addi	$t7, $zero, 0
		mul	$t7, $t6, -30
		add	$t3, $zero, $t7
		sub	$t3, $t3, $t5
		add	$t3, $t8, $t3
		lb	$t2, ARRAY2($t3)
		
		bne	$t2, 71, HIDE_G		# else if (array2[(*y - j)][(*x - i)] == 'G')
		sb	$t2, ARRAY1($t3)
		addi	$t4, $zero, 1

HIDE_G:	
		addi	$t9, $zero, -3
HIDE_LOOP:	
		lb	$t7, SPACE
		bgt	$t9, 3,	IF_printG	# for (int i = -3; i <= 3; i++)
		
CHECK_BOTTOM:	
		addi	$t3, $zero, 90
		add	$t3, $t3, $t9
		add	$t3, $t8, $t3
		lb	$t2, ARRAY2($t3)
		
		bne	$t2, 71, CHECK_TOP	# if (array2[*y + 3][*x + i] == 'G')
		sb	$t7, ARRAY1($t3)	#  array[*y + 3][*x + i] = ' ';
		addi	$t4, $zero, 1		# printG = 1;
CHECK_TOP:
		addi	$t3, $zero, -90
		add	$t3, $t3, $t9
		add	$t3, $t8, $t3
		lb	$t2, ARRAY2($t3)
		
		bne	$t2, 71, CHECK_RIGHT	# else if (array2[*y - 3][*x + i] == 'G')
		sb	$t7, ARRAY1($t3)
		addi	$t4, $zero, 1
CHECK_RIGHT:
		mul	$t7, $t9, 30
		add	$t3, $zero, $t7
		add	$t3, $t3, 3
		add	$t3, $t8, $t3
		lb	$t2, ARRAY2($t3)
		
		bne	$t2, 71, CHECK_LEFT	# else if (array2[*y + i][*x + 3] == 'G')
		lb	$t7, SPACE
		sb	$t7, ARRAY1($t3)
		addi	$t4, $zero, 1
CHECK_LEFT:	
		mul	$t7, $t9, 30
		add	$t3, $zero, $t7
		sub	$t3, $t3, 3
		add	$t3, $t8, $t3
		lb	$t2, ARRAY2($t3)
		
		bne	$t2, 71, NEXT_HIDE_LOOP	# else if (array2[*y + i][*x - 3] == 'G')
		lb	$t7, SPACE
		sb	$t7, ARRAY1($t3)
		addi	$t4, $zero, 1

NEXT_HIDE_LOOP:
		add	$t9, $t9, 1
		j	HIDE_LOOP
IF_printG:	
		bne	$t4, 1, NEXT_OUT_LOOP	# if (printG == 1)
		jr	$ra
		
NEXT_OUT_LOOP:
		add	$t6, $t6, 1
		j	IN_LOOP
NEXT_LOOP:	
	add	$t5, $t5, 1
	j	OUT_LOOP 
LOOP_DONE:
	jr	$ra			# JUMP BACK TO [PLACE PLAYER] FUNCTION
#########################################################################################################
LFSR:
	
	addi	$t8, $zero, 0
	beq	$t7, $zero, LFSR_Else	# if (n != 0)
	
	j shift				# JUMP TO SHIFT / XOR OPERATIONS

LFSR_Else:				# else if (n == 0)
	lw	$t7, Initial_seed	# lfsr = initial_seed;
shift:
	srl	$t8, $t7, 1		# (lfsr >> 1)
	srl	$t5, $t7, 2		# (lfsr >> 2)
	
	xor	$t8, $t8, $t5		# (lfsr >> 1) ^ (lfsr >> 2)
	
	srl	$t5, $t7, 22		# (lfsr >> 22)
	
	xor	$t8, $8, $t5		# (lfsr >> 1) ^ (lfsr >> 2) ^ (lfsr >> 22)
	
	srl	$t5, $t7, 31 		# (lfsr >> 32)
	srl	$t5, $t5, 1		# SHIFT BY 1 MORE BECAUSE SHIFT BY 32 WASN'T ALLOWED
	
	xor	$t8, $t8, $t5		# bit = (lfsr >> 1) ^ (lfsr >> 2) ^ (lfsr >> 22) ^ (lfsr >> 32)
	
	and	$t8, $t8, 1
	
	sll	$t8, $t8, 31		# (bit << 31)
	
	srl	$t7, $t7, 1		# (lfsr >> 1)
	
	or	$t7, $t7, $t8		# lfsr = (lfsr >> 1) | (bit << 31);
	
	div	$t5, $t7, 600
	mfhi	$t5
	
	bge	$t5, $zero, LFSR_RETURN
	mul	$t5, $t5, -1		# $t5 = A NUMBER FROM 0 TO 600
	
LFSR_RETURN:	
	jr	$ra
#########################################################################################################	
end:
	li	$v0, 10				# EXIT 
