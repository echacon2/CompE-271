/******************************************************************************
HW #3 
Ediberto Chacon, 819022445

*******************************************************************************/
#include <stdio.h>

int* arrayAddress( int row, int col, int ncolumns, int array[3][5]);

int main()
{
    int array[3][5] = {{1, 2, 3, 4, 5},
                  {6, 7, 8, 9, 10},
                  {11, 12, 13, 14, 15}};
    
    int row;
    int column;
    int ncolumns;
                  
    scanf("%d", &row);
    scanf("%d", &column);
    
    printf("%d\n", array[row][column]);
    printf("%p", arrayAddress(row, column, ncolumns, array));
}

int* arrayAddress( int row, int col, int ncolumns, int array[3][5]) //returns address of array[row][col]
{
    return &array[row][col];
}