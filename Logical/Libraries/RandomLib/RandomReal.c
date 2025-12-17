/********************************************************************
 * COPYRIGHT -- Bernecker + Rainer
 ********************************************************************
 * Library: RandLib
 * File: RandValue.c
 * Author: manentiv
 * Created: December 20, 2011
 ********************************************************************
 * Implementation of library RandLib
 ********************************************************************/

#include <bur/plctypes.h>
#ifdef __cplusplus
	extern "C"
	{
#endif

	#include "RandomLib.h"
	#include <stdlib.h>

#ifdef __cplusplus
	};
#endif

/* TODO: Add your comment here */
REAL RandomREAL(REAL min, REAL max)
{
	REAL x;

	x = (float)(rand() % (int)(max-min+1)) + (float)min;

	return x;
}
