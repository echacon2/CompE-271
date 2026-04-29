###########################################################
# EDIBERTO CHACON, RedID# 819022445
# OCTOBER 16, 2023
# HOMEWORK# 4: LFSR: pseudorandom number generator
###########################################################

.data

Initial_seed:	.word	0x55AAFF00
Prompt:		.asciiz "Please enter an integer to seed the LFSR: "
NL:		.ascii	"\n"

.text

# PROMPT USER FOR SEED INPUT
	li	$v0, 4
	la	$a0, Prompt
	syscall

# GET SEED INPUT FROM THE USER
	li	$v0, 5
	syscall
	move	$a0, $v0
	move	$t1, $a0

# CHECK IF INPUT IS EQUAL TO ZERO
	beq	$t1, $zero, Else	# if (n != 0)
	move	$t7, $t1		# lfsr = n;
	
	j Shift				# JUMP TO SHIFT / XOR OPERATIONS

Else:					# else if (n == 0)
	lw	$t7, Initial_seed	# lfsr = initial_seed;

# BEGIN SHIFT AND XOR CALCULATIONS
# LOOP FUNCTION
	addi	$t3, $zero, 0
Loop:	bge	$t3, 10, End

Shift:
	srl	$t6, $t7, 1		# (lfsr >> 1)
	srl	$t5, $t7, 2		# (lfsr >> 2)
	
	xor	$t6, $t6, $t5		# (lfsr >> 1) ^ (lfsr >> 2)
	
	srl	$t5, $t7, 22		# (lfsr >> 22)
	
	xor	$t6, $t6, $t5		# (lfsr >> 1) ^ (lfsr >> 2) ^ (lfsr >> 22)
	
	srl	$t5, $t7, 31 		# (lfsr >> 32)
	srl	$t5, $t5, 1		# SHIFT BY 1 MORE BECAUSE SHIFT BY 32 WASN'T ALLOWED
	
	xor	$t6, $t6, $t5		# bit = (lfsr >> 1) ^ (lfsr >> 2) ^ (lfsr >> 22) ^ (lfsr >> 32)
	
	and	$t6, $t6, 1
	
	sll	$t6, $t6, 31		# (bit << 31)
	
	srl	$t7, $t7, 1		# (lfsr >> 1)
	
	or	$t7, $t7, $t6		# lfsr = (lfsr >> 1) | (bit << 31);
	
# PRINT THE VALUE OF LFSR
	li	$v0, 34			# PRINT IN HEX
	move	$a0, $t7		# LOAD LFSR VALUE INTO OUTPUT ARGUEMENT
	syscall
	
	li	$v0, 11			# PRINT NEWLINE CHARACTER
	lb	$a0, NL			# LOAD NEWLINE CHARACTER BIT
	syscall
	
	addi	$t3, $t3, 1		# UPDATE LOOP COUNTER
	j	Loop			# JUMP TO TOP OF LOOP
	
End:	
	li	$v0, 10			# EXIT PROGRAM

	

	
