/******************************************************************************

CompE 271 - Project v2.0

Ediberto Chacon, redID: 819022445

*******************************************************************************/
#include <stdio.h>
#include <stdlib.h>
#include <time.h>

//GAME GRID SIZE
const int GAME_BOUNDS_Y = 20;
const int GAME_BOUNDS_X = 30;

//LIST OF FUNCTIONS
void showGrid (char array[GAME_BOUNDS_Y][GAME_BOUNDS_X],
	       char array2[GAME_BOUNDS_Y][GAME_BOUNDS_X], int start, int *end,
	       int *playerY, int *playerX, int *score);
void hiddenGrid (char array2[GAME_BOUNDS_Y][GAME_BOUNDS_X]);

void fillArray (char array[GAME_BOUNDS_Y][GAME_BOUNDS_X]);
void placePlayer (char array[GAME_BOUNDS_Y][GAME_BOUNDS_X],
		  char array2[GAME_BOUNDS_Y][GAME_BOUNDS_X], int start,
		  int *end, int *playerY, int *playerX, int *score);
void movePlayer (char array[GAME_BOUNDS_Y][GAME_BOUNDS_X],
		 char array2[GAME_BOUNDS_Y][GAME_BOUNDS_X], int *y, int *x,
		 int *end, int *score);
void clearPlayer (char array[GAME_BOUNDS_Y][GAME_BOUNDS_X], int *playerY,
		  int *playerX);
void Start (int *start, int *end);

void conditionCheck (char array[GAME_BOUNDS_Y][GAME_BOUNDS_X],
		     char array2[GAME_BOUNDS_Y][GAME_BOUNDS_X], int *y,
		     int *x, int *score);
void proxReveal (char array[GAME_BOUNDS_Y][GAME_BOUNDS_X],
		 char array2[GAME_BOUNDS_Y][GAME_BOUNDS_X], int *y, int *x);
void reshuffleGoals (char array[GAME_BOUNDS_Y][GAME_BOUNDS_X],
		     char array2[GAME_BOUNDS_Y][GAME_BOUNDS_X], int *y,
		     int *x);



int
main ()
{
  //DECLARE ARRAYS
  char hiddenARRAY[GAME_BOUNDS_Y][GAME_BOUNDS_X];
  char displayedARRAY[GAME_BOUNDS_Y][GAME_BOUNDS_X];
  //DECLARE INITIAL VALUES
  int playerY = ((GAME_BOUNDS_Y / 4) * 3);
  int playerX = (GAME_BOUNDS_X / 2);
  srand (time (0));
  int start = 0;
  int end = 0;

  int score = 0;
  //PRINT GAME GRID
  showGrid (displayedARRAY, hiddenARRAY, start, &end, &playerY, &playerX,
	    &score);

  //PROMPT TO START
  Start (&start, &end);

  //START PLAYING
  printf ("\n\tUse WASD to move\n\t\t");
  showGrid (displayedARRAY, hiddenARRAY, start, &end, &playerY, &playerX,
	    &score);

  return 0;
}



//WAIT FOR USER TO PRESS 'ENTER'
void
Start (int *start, int *end)
{
  char enterStart;
  printf ("\n\tPress ENTER to start");

  scanf ("%c", &enterStart);
  if (enterStart == '\n')
    {
      *start = 1;
      *end = 1;
    }
  else
    *start = 0;
}

//PRINT GRID
void
showGrid (char array[GAME_BOUNDS_Y][GAME_BOUNDS_X],
	  char array2[GAME_BOUNDS_Y][GAME_BOUNDS_X], int start, int *end,
	  int *playerY, int *playerX, int *score)
{
  fillArray (array);
  hiddenGrid (array2);

  do
    {
      placePlayer (array, array2, start, end, playerY, playerX, score);


      for (int i = 0; i < GAME_BOUNDS_Y; i++)
	{
	  for (int j = 0; j < GAME_BOUNDS_X; j++)
	    {
	      printf ("%c", array[i][j]);
	    }
	  printf ("\n");
	}
      clearPlayer (array, playerY, playerX);
    }
  while (*end != 0);
}

void
hiddenGrid (char array2[GAME_BOUNDS_Y][GAME_BOUNDS_X])
{
  fillArray (array2);
  for (int i = 0; i < 5; i++)
    {
      array2[rand () % GAME_BOUNDS_Y + 1][rand () % GAME_BOUNDS_X + 1] = 'Q';
      array2[rand () % GAME_BOUNDS_Y + 1][rand () % GAME_BOUNDS_X + 1] = 'G';
    }
}

//FILL EDGES OF ARRAY WITH '*' AND INSIDE WITH ' '
void
fillArray (char array[GAME_BOUNDS_Y][GAME_BOUNDS_X])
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
      array[GAME_BOUNDS_Y - 1][i] = '*';
    }
  for (int i = 0; i < GAME_BOUNDS_Y; i++)
    {
      array[i][0] = '*';
      array[i][GAME_BOUNDS_X - 1] = '*';
    }
}

//PLACE THE PLAYER, '0', IN THE LOWER CENTER OF THE GRID AND CALL MOVEPLAYER()
void
placePlayer (char array[GAME_BOUNDS_Y][GAME_BOUNDS_X],
	     char array2[GAME_BOUNDS_Y][GAME_BOUNDS_X], int start, int *end,
	     int *playerY, int *playerX, int *score)
{
  if (start == 1)
    {
      movePlayer (array, array2, playerY, playerX, end, score);
      proxReveal (array, array2, playerY, playerX);
      printf ("\n\n\n\n\n\n\n\n\n\n\n\n");
      printf ("\nYour score is: %d\n", *score);
    }
  array[*playerY][*playerX] = '0';
}

//RECEIVE WASD INPUT TO CHANGE PLAYER POSITION VALUE
void
movePlayer (char array[GAME_BOUNDS_Y][GAME_BOUNDS_X],
	    char array2[GAME_BOUNDS_Y][GAME_BOUNDS_X], int *y, int *x,
	    int *end, int *score)
{
  char movement;

  scanf ("%c", &movement);
  while (getchar () != '\n');

  if (movement == 'w' || movement == 'W')
    {
      *y += -1;
      if (array[*y][*x] == '*')
	*y += 1;
      else
	conditionCheck (array, array2, y, x, score);
    }
  else if (movement == 'a' || movement == 'A')
    {
      *x += -1;
      if (array[*y][*x] == '*')
	*x += 1;
      else
	conditionCheck (array, array2, y, x, score);
    }
  else if (movement == 's' || movement == 'S')
    {
      *y += 1;
      if (array[*y][*x] == '*')
	*y += -1;
      else
	conditionCheck (array, array2, y, x, score);
    }
  else if (movement == 'd' || movement == 'D')
    {
      *x += 1;
      if (array[*y][*x] == '*')
	*x += -1;
      else
	conditionCheck (array, array2, y, x, score);
    }
  else if (movement == '0')
    *end = 0;
}

//REPLACE PREVIOUS PLAYER POSITION WITH ' '
void
clearPlayer (char array[GAME_BOUNDS_Y][GAME_BOUNDS_X], int *playerY,
	     int *playerX)
{
  array[*playerY][*playerX] = ' ';
}

void
conditionCheck (char array[GAME_BOUNDS_Y][GAME_BOUNDS_X],
		char array2[GAME_BOUNDS_Y][GAME_BOUNDS_X], int *y, int *x,
		int *score)
{
// WHEN GOAL IS PICKED UP
  if (array2[*y][*x] == 'G')
    {
      *score += 1;
      reshuffleGoals (array, array2, y, x);
    }
// WHEN STEPPING ON A TRAP DOOR
  if (array2[*y][*x] == 'Q')
    {
      array[*y][*x] = 'Q';
      *y = (rand () % GAME_BOUNDS_Y) + 1;
      *x = (rand () % GAME_BOUNDS_X) + 1;
      while (array[*y][*x] == '*')
	{
	  *y = (rand () % GAME_BOUNDS_Y) + 1;
	  *x = (rand () % GAME_BOUNDS_X) + 1;
	}
    }

}


void
proxReveal (char array[GAME_BOUNDS_Y][GAME_BOUNDS_X],
	    char array2[GAME_BOUNDS_Y][GAME_BOUNDS_X], int *y, int *x)
{
  // conditional check to see if player is near objective, sets objective's position in shownGrid to print in printed array
  int printG = 0;
  for (int i = 0; i <= 3; i++)
    {
      for (int j = 0; j <= 3; j++)
	{
	  if (array2[(*y + j)][(*x + i)] == 'G')
	    {
	      array[(*y + j)][(*x + i)] = 'G';
	      printG = 1;
	    }
	  else if (array2[*y + j][*x - i] == 'G')
	    {
	      array[(*y + j)][(*x - i)] = 'G';
	      printG = 1;
	    }
	  else if (array2[(*y - j)][(*x + i)] == 'G')
	    {
	      array[(*y - j)][(*x + i)] = 'G';
	      printG = 1;
	    }
	  else if (array2[(*y - j)][(*x - i)] == 'G')
	    {
	      array[(*y - j)][(*x - i)] = 'G';
	      printG = 1;
	    }

	  for (int i = -3; i <= 3; i++)
	    {
	      if (array2[*y + 3][*x + i] == 'G')
		{
		  array[*y + 3][*x + i] = ' ';
		  printG = 1;
		}
	      else if (array2[*y - 3][*x + i] == 'G')
		{
		  array[*y - 3][*x + i] = ' ';
		  printG = 1;
		}
	      else if (array2[*y + i][*x + 3] == 'G')
		{
		  array[*y + i][*x + 3] = ' ';
		  printG = 1;
		}
	      else if (array2[*y + i][*x - 3] == 'G')
		{
		  array[*y + i][*x - 3] = ' ';
		  printG = 1;
		}
	    }
	  if (printG == 1)
	    return;
	}

    }
}

void
reshuffleGoals (char array[GAME_BOUNDS_Y][GAME_BOUNDS_X],
		char array2[GAME_BOUNDS_Y][GAME_BOUNDS_X], int *y, int *x)
{
  int rand_X;
  int rand_Y;
  // reprint goals in random places as they are picked up
  if (array2[*y][*x] == 'G')
    {
      array2[*y][*x] = ' ';
      rand_X = rand () % GAME_BOUNDS_X + 1;
      rand_Y = rand () % GAME_BOUNDS_Y + 1;
      while (array2[rand_Y][rand_X] == '*')
	{
	  rand_X = rand () % GAME_BOUNDS_X + 1;
	  rand_Y = rand () % GAME_BOUNDS_Y + 1;
	}
      array2[rand_Y][rand_X] = 'G';
    }
}

void
mazeWalls (char array[GAME_BOUNDS_Y][GAME_BOUNDS_X],
	   char array2[GAME_BOUNDS_Y][GAME_BOUNDS_X])
{
  // add walls to the middle of the grid to act as a maze
}

