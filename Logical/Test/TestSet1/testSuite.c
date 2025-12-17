/********************************************************************
 * COPYRIGHT --
 ********************************************************************
 * Program: -
 * Author:
 * Created:
 ********************************************************************
 * Test registration and handshake
 ********************************************************************/

#include <bur/plctypes.h>

#ifdef _DEFAULT_INCLUDES
#include <AsDefault.h>
#endif

#include "UnitTest.h"
#include "CustAssert.h"
#include "UITmacro.h"

externTEST_SET();

void _INIT initTestSuite(void)
{
    brsstrcpy(Testsuite.Name, (UDINT)"UnitTestDummy");
    brsstrcpy(Testsuite.Description, (UDINT)"Reference or add this program in the package");
    brsstrcpy(Testsuite.MetaInformation, (UDINT)"(Optional field):To be filled");
    Testsuite.Type = utMgrTEST_TYPE_C;
	utInit(&Testsuite);
}


void _CYCLIC cyclicWithTest(void)
{
    callTEST_SET();
	utCyclic(&Testsuite);
}


void _EXIT exitTestSuite(void)
{
	utExit(&Testsuite);
}


