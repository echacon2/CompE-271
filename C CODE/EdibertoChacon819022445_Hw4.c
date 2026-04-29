/******************************************************************************
Ediberto Chacon, RedID# 819022445
HW# 4: LFSR
*******************************************************************************/
#include <stdio.h>
#include <stdint.h>
int lfsr32 ( int n );

int main()
{
    int seed = 0;
    int randNum;
    
    printf("\n\tPlease enter an integer to seed the LFSR:\t");
    scanf("%d", &seed);                                     // GET SEED FROM USER
    randNum = lfsr32(seed);                                 // SET randNum TO RETURN VALUE FROM lfsr32(int n)
    
    for (int i = 0; i < 10; i++)                            //  OUTPUT 10 TIMES
        {
            printf("\n%0x", randNum);
            randNum = lfsr32(randNum);                      // FEED RESULT OF lfsr32 BACK TO FUNCTION
        }

    return 0;
}

int lfsr32 ( int n )
{
    uint32_t initial_seed =  0x55AAFF00; // START FROM HW DESCRIPTION
    uint32_t lfsr;
    uint32_t bit; // 32 BIT FOR SHIFT LEFT 31

    if (n != 0)
        lfsr = n;
    else if (n == 0)
        lfsr = initial_seed;
    bit = (lfsr >> 1) ^ (lfsr >> 2) ^ (lfsr >> 22) ^ ((lfsr >> 31) >> 1) & 1u;
    lfsr = (lfsr >> 1) | (bit << 31);
    
    return lfsr;
}



