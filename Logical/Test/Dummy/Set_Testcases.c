/********************************************************************
 * COPYRIGHT --
 ********************************************************************
 * Program: -
 * Author:
 * Created:
 ********************************************************************
 * Tests for ...
 ********************************************************************/

#include <bur/plctypes.h>

#ifdef _DEFAULT_INCLUDES
#include <AsDefault.h>
#endif

#include "UnitTest.h"
#include "UITmacro.h"

// Sequence follows as below
// TaskGlobalSetup(setupSet) --> TestCase Setup --> TestCase  --> TestCase Teardown --> TaskGlobalTearDown(teardownSet)

/* called when test set is active. */
_CYCLIC_SET()
{

	/* TODO:  add code running cyclically while test set is active here */
	return;
}

_SETUP_SET(void)
{
	setTimeout(10000); // Timeout is in milliseconds
	/* TODO:  add code running before test set here */
	MESSAGE_INFO("Global - _SETUP_SET - Set_Testcases");
	unitTEST_DONE();
}

_TEARDOWN_SET(void)
{
	/* TODO:  add code running after test set here */
	MESSAGE_INFO("Global - _TEARDOWN_SET - Set_Testcases");
	unitTEST_DONE();
}

_SETUP_TEST(void)
{
	/* TODO:  add code running before test case here */
	MESSAGE_INFO("EachTestCase - _SETUP_TEST - Set_Testcases");
	unitTEST_DONE();
}

_TEARDOWN_TEST(void)
{
	/* TODO:  add code running after test case here */
	MESSAGE_INFO("EachTestCase - _TEARDOWN_TEST - Set_Testcases");
	unitTEST_DONE();
}

_TEST DummyCase(void)
{
	MESSAGE_INFO("Info Text - for some comment");
	/* test is done */
	unitTEST_DONE();
}

/*
UnitTest: This is generated code.
Do not edit! Do not move!
User should not write any test code below.
LastUpdated: 2025-08-06 12:45:20
*/

defUNIT_TEST_CASE(fixtures, 1);

initTEST_CASE(Set_Testcases)
{

	fixtures[0].name = "DummyCase";
	fixtures[0].mode = enabledTEST;
	fixtures[0].test = DummyCase;
}
defUNIT_TEST_SET_CALLER(Set_Testcases, "Set_Testcases", setupTest, teardownTest, fixtures, setupSet, teardownSet, cyclicSetCaller);
