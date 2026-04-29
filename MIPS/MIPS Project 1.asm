#Ediberto Chacon	819022445l
#MIPS version of C-program

.data
	array1:		.space		6000
	array2:		.space		6000

.text 
	addi $t0, $t0, 0
		add	$t0,	array1($t0)
	
	