/******************************************************************************

CompE 271 - Project v1.0

*******************************************************************************/
#include <stdio.h>
#include <stdlib.h>

//GAME GRID SIZE
const int GAME_BOUNDS_Y= 30;
const int GAME_BOUNDS_X = 50;

//LIST OF FUNCTIONS
void showGrid(char array[GAME_BOUNDS_Y][GAME_BOUNDS_X], int start, int *end, int *playerY, int *playerX);
void fillArray(char array[GAME_BOUNDS_Y][GAME_BOUNDS_X]);
void placePlayer(char array[GAME_BOUNDS_Y][GAME_BOUNDS_X], int start, int *end, int *playerY, int *playerX);
void movePlayer(int *y, int *x, int *end);
void clearPlayer(char array[GAME_BOUNDS_Y][GAME_BOUNDS_X], int *playerY, int *playerX);
void Start(int *start, int *end);

int main()
{
    //DECLARE ARRAYS
    char hiddenARRAY[GAME_BOUNDS_Y][GAME_BOUNDS_X];
    char displayedARRAY[GAME_BOUNDS_Y][GAME_BOUNDS_X];
    //DECLARE INITIAL VALUES
    int playerY = ((GAME_BOUNDS_Y/4)*3);
    int playerX = (GAME_BOUNDS_X/2); 
    int start = 0;
    int end = 0;
    
    //PRINT GAME GRID
    showGrid(displayedARRAY, start, &end, &playerY, &playerX);
    
    //PROMPT TO START
    Start(&start, &end);
    
    //START PLAYING
    printf("\n\tUse WASD to move\n\t\t");
    showGrid(displayedARRAY, start, &end, &playerY, &playerX);
    
    return 0;
}



//WAIT FOR USER TO PRESS 'ENTER'
void Start(int *start, int *end)
{
    char enterStart;
    printf("\n\tPress ENTER to start");
    
    scanf("%c", &enterStart);
    if (enterStart == '\n')
    {
        *start = 1;
        *end = 1;
    }
    else
        *start = 0;
}

//PRINT GRID
void showGrid(char array[GAME_BOUNDS_Y][GAME_BOUNDS_X], int start, int *end, int *playerY, int *playerX)
{
    fillArray(array);
    
    do{
    placePlayer(array, start, end, playerY, playerX);
    
    
    for (int i = 0; i < GAME_BOUNDS_Y; i++)
        {
            for (int j = 0; j < GAME_BOUNDS_X; j++)
            {
                printf("%c", array[i][j]);
            }
            printf("\n");
        }
    clearPlayer(array, playerY, playerX);
    } while(*end != 0);
}

//FILL EDGES OF ARRAY WITH '*' AND INSIDE WITH ' '
void fillArray(char array[GAME_BOUNDS_Y][GAME_BOUNDS_X])
{
    for (int i = 0; i < GAME_BOUNDS_Y; i++)
        {
            for (int j = 0; j < GAME_BOUNDS_X; j++)
            {
                array[i][j] = ' ';
            }
        }
        
    for (int i = 0; i < GAME_BOUNDS_X; i++)
        {
            array[0][i] = '*';
            array[GAME_BOUNDS_Y-1][i] = '*';
        }
    for (int i = 0; i < GAME_BOUNDS_Y; i++)
    {
        array[i][0] = '*';
        array[i][GAME_BOUNDS_X-1] = '*';
    }
}

//PLACE THE PLAYER, '0', IN THE LOWER CENTER OF THE GRID AND CALL MOVEPLAYER()
void placePlayer(char array[GAME_BOUNDS_Y][GAME_BOUNDS_X], int start, int *end, int *playerY, int *playerX)
{
    if (start == 1)
    {
        movePlayer(playerY, playerX, end);
        printf("\n\n\n\n\n\n\n\n\n\n\n\n");
    }
    array[*playerY][*playerX] = '0';
}

//RECEIVE WASD INPUT TO CHANGE PLAYER POSITION VALUE
void movePlayer(int *y, int *x, int *end)
{
    char movement;
    
    scanf("%c", &movement);
    while(getchar() != '\n');
    
    if (movement == 'w' || movement == 'W')
        *y += -1;
    else if (movement == 'a' || movement == 'A')
        *x += -1;
    else if (movement == 's' || movement == 'S')
        *y += 1;
    else if (movement == 'd' || movement == 'D')
        *x += 1;
    else if (movement == '0')
        *end = 0;
}

//REPLACE PREVIOUS PLAYER POSITION WITH ' '
void clearPlayer(char array[GAME_BOUNDS_Y][GAME_BOUNDS_X], int *playerY, int *playerX)
{
    array[*playerY][*playerX] = ' ';
}





