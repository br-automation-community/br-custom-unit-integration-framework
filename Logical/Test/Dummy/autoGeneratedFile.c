/*
UnitTest: This is generated code.
Do not edit! Do not move!
Description: UnitTest Testprogramm infrastructure (List of TestSets).
LastUpdated: 2025-08-06 12:45:20
*/

#include "UnitTest.h"
#include "UITmacro.h"

externUNIT_TEST_SET Set_Testcases;
externUNIT_TEST_SET TestTimer;

externTEST_CASE(Set_Testcases);
externTEST_CASE(TestTimer);

defUNIT_TEST_SET(utTestSets, 2);

initTEST_SET()
{
    callTEST_CASE(Set_Testcases);
    callTEST_CASE(TestTimer);

    utTestSets[0].active = enabledTEST;
    utTestSets[0].set = (TestCallerRef)&Set_Testcases;

    utTestSets[1].active = enabledTEST;
    utTestSets[1].set = (TestCallerRef)&TestTimer;
}
defUNIT_TEST_SET_HANDLER();
