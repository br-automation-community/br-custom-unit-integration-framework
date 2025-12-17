/*
UnitTest: This is generated code.
Do not edit! Do not move!
Description: UnitTest Testprogramm infrastructure (List of TestSets).
LastUpdated: 2025-08-06 12:45:20
*/

#include "UnitTest.h"
#include "UITmacro.h"

externUNIT_TEST_SET TestTimerC;

externTEST_CASE(TestTimerC);

defUNIT_TEST_SET(utTestSets, 1);

initTEST_SET()
{
    callTEST_CASE(TestTimerC);

    utTestSets[0].active = enabledTEST;
    utTestSets[0].set = (TestCallerRef)&TestTimerC;
}
defUNIT_TEST_SET_HANDLER();
