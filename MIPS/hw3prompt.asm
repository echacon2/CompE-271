# Author:	Your name
# Date:		July 11, 2021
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