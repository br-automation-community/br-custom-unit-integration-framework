/*
UnitTest: This is generated code.
Do not edit! Do not move!
Description: UnitTest Testprogramm infrastructure (List of TestSets).
LastUpdated: 2025-08-06 12:45:20
*/

#include "UnitTest.h"
#include "UITmacro.h"

externUNIT_TEST_SET TestTimerA;
externUNIT_TEST_SET TestTimerC;

externTEST_CASE(TestTimerA);
externTEST_CASE(TestTimerC);

defUNIT_TEST_SET(utTestSets, 2);

initTEST_SET()
{
    callTEST_CASE(TestTimerA);
    callTEST_CASE(TestTimerC);

    utTestSets[0].active = enabledTEST;
    utTestSets[0].set = (TestCallerRef)&TestTimerA;

    utTestSets[1].active = enabledTEST;
    utTestSets[1].set = (TestCallerRef)&TestTimerC;
}
defUNIT_TEST_SET_HANDLER();
