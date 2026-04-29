/******************************************************************************
Ediberto_Chacon_RedID:819022445_HW1.c
*******************************************************************************/
#include <stdio.h>
#include <math.h>
#include <string.h>

float computeArea(int* v1, int* v2, int shape);
int numTimesAppear(char* mystring, char ch);

int main()
{
    int option;
    int value1, value2;
    int shape;
    
    const int strMAX = 60;
    char myString[strMAX];
    char ch;
    
    do{
    //Select betweeen first function or second function
    printf("\n\tWould you like option 1 or option 2?\n");
    printf("\tEnter 0 to End program.\n\t");
    scanf("%d", &option);
    
    //clear input buffer
    while (getchar() != '\n');
    
    //Exception Catching
    if (option < 0 || option > 2)
        printf("\n\tInvalid selection!\n");
    else if (option == 0)
        break;
    
    //Perform computeArea function
    if (option == 1)
            {do
                {
                
                printf("\tPlease enter a number between 1 and 3\n\tfor the shape you would like to find the area of\n");
                printf("\t1: Triangle\n");
                printf("\t2: Rectangle/Square\n");
                printf("\t3: Circle\n");
                printf("\t0: To quit\n\t");
                scanf("%d", &shape);
                
                //Exception Catching
                if (shape < 0 || shape > 3)
                    printf("\tThat is NOT between 1 and 3!\n");
                else if (shape == 0)
                    break;
                
                //Take measurements of shapes
                if (shape >=1 && shape <= 3){
                    printf("\tNow enter the measurements for your shape!\n");
                    switch (shape){
                        case 1: //TRIANGLE
                            printf("\tbase: ");
                            scanf("%d", &value1);
                            printf("\theight: ");
                            scanf("%d", &value2);
                            break;
                        case 2: //RECTANGLE/SQUARE
                            printf("\tlength: ");
                            scanf("%d",&value1);
                            printf("\twidth: ");
                            scanf("%d", &value2);
                            break;
                        case 3: //CIRCLE
                            printf("\tdiameter: ");
                            scanf("%d", &value1);
                            value2 = 0;
                            break;
                    }
                    //Print the Area
                    printf("\n\tThe area of your shape is: %f\n\n", computeArea(&value1, &value2, shape));
                }
            }
            //Condition Checking
            while (shape != 0);
        }
    //Perform numTimesAppear function
    else if (option == 2)
        {
            //get string input with spaces
            printf("\tPlease enter a string:\n\t");
            fgets(myString, strMAX,stdin);
            
            //get character input
            printf("\tNow enter a character to count in your string:\n\t");
            ch = getchar();
            
            //print number of times character appears in string
            printf("\n\tThe number of times your character appears in your string is: %d\n\t", numTimesAppear(myString, ch));
        }
        
    }while (option != 0);
    return 0;
}

float computeArea(int* v1, int* v2, int shape)
{   
    //hard coded value of PI
    const float PI = 3.14159;
    float Area;
    switch (shape) {
        case 1: //triangle
        Area = (*v1) * (*v2) * 0.5;
        break;
        case 2: //rectangle/square
        Area = (*v1) * (*v2);
        break;
        case 3: //circle
        Area = (PI) * pow(((*v1)/2), 2);
        break;
        
        //Exception Catching
        default:
            printf("Please enter a number between 1 and 3: \n");
        
}
    return Area;
}

int numTimesAppear(char* mystring, char ch)
{
    int counter = 0;
    
    //interate for length of string
    for (int i = 0; i < strlen(mystring); i++)
        {   
            //compare character with each element of array
            if (mystring[i] == ch)
                counter++;
            else
                continue;
        }
    return counter;
}

