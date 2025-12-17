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

TEST_SET(disabledTEST, "TestTimerC");

/* called when test set is active. */
_CYCLIC_SET()
{
    /* TODO:  add code running cyclically while test set is active here */
    return;
}

/* TaskGlobalSetup(setupSet):  add code running before test set here */
_SETUP_SET(void)
{
    switch (step())
    {
    case 0:
        setTimeout(5000);
        setAbortTestSuite(abortTEST_CASE);
        nextStep();
        break;
    case 1:
        nextStep();
        break;

    //this step will finish _SETUP_SET
    default:
        unitTEST_DONE();
        break;
    }
}

/* TaskGlobalTearDown(teardownSet):  add code running after test set here */
_TEARDOWN_SET(void)
{
    switch (step())
    {
    case 0:
        nextStep();
        break;

    //this step will finish _TEARDOWN_SET
    default:
        unitTEST_DONE();
        break;
    }
}

/* TestCase Setup:  add code running before test case here */
_SETUP_TEST(void)
{
    switch (step())
    {
    case 0:
        nextStep();
        break;

    //this step will finish _SETUP_TEST
    default:
        unitTEST_DONE();
        break;
    }
}

/* TestCase Teardown:  add code running after test case here */
_TEARDOWN_TEST(void)
{
    switch (step())
    {
    case 0:
        nextStep();
        break;

    //this step will finish _TEARDOWN_TEST
    default:
        unitTEST_DONE();
        break;
    }
}

_TEST ExpectTimerOver(void)
{
    switch (step())
    {
    case 0:
        fbTonTimer.IN = true;
        fbTonTimer.PT = 100;
        TON_10ms(&fbTonTimer);
        AWAIT_TRUE(fbTonTimer.Q);
        EXPECT_EQ(99, fbTonTimer.PT);
        nextStep();
        break;
    case 1:
        fbTonTimer.IN = false;
        TON_10ms(&fbTonTimer);
        nextStep();
        break;

    //this step will finish _TEST, TEST_CASE
    default:
        unitTEST_DONE();
        break;
    }
}

//Here, ASSERT_EQ will fail but next TEST_CASE will be executed
TEST_CASE(enabledTEST, "AssertTimerOver", AssertTimerOver)
{
    switch (step())
    {
    case 0:
        fbTonTimer.IN = true;
        fbTonTimer.PT = 100;
        TON_10ms(&fbTonTimer);
        AWAIT_TRUE(fbTonTimer.Q);
        ASSERT_EQ(99, fbTonTimer.PT);
        nextStep();
        break;
    case 1:
        fbTonTimer.IN = false;
        TON_10ms(&fbTonTimer);
        nextStep();
        break;

    //this step will finish _TEST, TEST_CASE
    default:
        unitTEST_DONE();
        break;
    }
}

TEST_CASE(disabledTEST, "WaitForTimerOver", WaitForTimerOver)
{
    switch (step())
    {
    case 0:
        fbTonTimer.IN = true;
        fbTonTimer.PT = 100;
        TON_10ms(&fbTonTimer);
        AWAIT_TRUE(fbTonTimer.Q);
        EXPECT_EQ(100, fbTonTimer.PT);
        nextStep();
        break;
    case 1:
        fbTonTimer.IN = false;
        TON_10ms(&fbTonTimer);
        nextStep();
        break;

    //this step will finish _TEST, TEST_CASE
    default:
        unitTEST_DONE();
        break;
    }
}



/*
UnitTest: This is generated code.
Do not edit! Do not move!
User should not write any test code below.
LastUpdated: 2025-08-06 12:45:20
*/


defUNIT_TEST_CASE(fixtures, 3);

initTEST_CASE(TestTimerC)
{

    fixtures[0].name = "ExpectTimerOver";
    fixtures[0].mode = enabledTEST;
    fixtures[0].test = ExpectTimerOver;

    fixtures[1].name = "AssertTimerOver";
    fixtures[1].mode = enabledTEST;
    fixtures[1].test = AssertTimerOver;

    fixtures[2].name = "WaitForTimerOver";
    fixtures[2].mode = RunDisabledTest;
    fixtures[2].test = WaitForTimerOver;

}
defUNIT_TEST_SET_CALLER(TestTimerC, "TestTimerC", setupTest, teardownTest, fixtures, setupSet, teardownSet, cyclicSetCaller);
