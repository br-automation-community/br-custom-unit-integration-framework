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

/* TaskGlobalSetup(setupSet):  add code running before test set here */
_SETUP_SET(void)
{
    switch (step())
    {
    case 0:
        setTimeout(5000);
        setAbortTestSuite(abortTEST_CASE);
        MESSAGE_INFO("Global - _SETUP_SET - Set_SetupTeardown - Started");
        nextStep();
        break;
    case 1:
        MESSAGE_INFO("Global - _SETUP_SET - Set_SetupTeardown - Middled");
        nextStep();
        break;
    case 2:
        MESSAGE_INFO("Global - _SETUP_SET - Set_SetupTeardown - Finished");
        nextStep();
        break;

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
        MESSAGE_INFO("Global - _TEARDOWN_SET - Set_SetupTeardown - Started");
        nextStep();
        break;
    case 1:
        MESSAGE_INFO("Global - _TEARDOWN_SET - Set_SetupTeardown - Middled");
        nextStep();
        break;
    case 2:
        MESSAGE_INFO("Global - _TEARDOWN_SET - Set_SetupTeardown - Finished");
        nextStep();
        break;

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
        MESSAGE_INFO("EachTest - TestSetup - _SETUP_TEST - Set_SetupTeardown - Started");
        nextStep();
        break;
    case 1:
        MESSAGE_INFO("EachTest - TestSetup - _SETUP_TEST - Set_SetupTeardown - Middled");
        nextStep();
        break;
    case 2:
        MESSAGE_INFO("EachTest - TestSetup - _SETUP_TEST - Set_SetupTeardown - Finished");
        nextStep();
        break;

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
        MESSAGE_INFO("EachTest - TestSetup - _TEARDOWN_TEST - Set_SetupTeardown - Started");
        nextStep();
        break;
    case 1:
        MESSAGE_INFO("EachTest - TestSetup - _TEARDOWN_TEST - Set_SetupTeardown - Middled");
        nextStep();
        break;
    case 2:
        MESSAGE_INFO("EachTest - TestSetup - _TEARDOWN_TEST - Set_SetupTeardown - Finished");
        nextStep();
        break;

    default:
        unitTEST_DONE();
        break;
    }
}

/* TestCase:  add assertions here */
_TEST WaitForCondition(void)
{
    switch (step())
    {
    case 0:
        MESSAGE_INFO("MESSAGE Info Text - WaitForCondition - Started");
        // AWAIT_TRUE();  // Wait till boolean input becomes true, else time-out and abort
        // AWAIT_FALSE(); // Wait till boolean input becomes false, else time-out and abort
        nextStep();
        break;
    case 1:
        // AWAIT_TRUE(BusyCondition);
        AWAIT_FALSE(BusyCondition);

        // AWAIT_EQ(Udint1, 123);
        // AWAIT_EQ(Udint1, (UDINT)123);

        // AWAIT_EQ(Dint1, Dint2);
        // AWAIT_NE(Dint1, Dint2);
        // AWAIT_GT(Dint1, Dint2);
        // AWAIT_GE(Dint1, Dint2);
        // AWAIT_LT(Dint1, Dint2);
        // AWAIT_LE(Dint1, Dint2);
        // AWAIT_NEAR(Dint1, Dint2, 10);

        // AWAIT_EQ(Udint1, Udint2);
        // AWAIT_NE(Udint1, Udint2);
        // AWAIT_GT(Udint1, Udint2);
        // AWAIT_GE(Udint1, Udint2);
        // AWAIT_LT(Udint1, Udint2);
        // AWAIT_LE(Udint1, Udint2);
        // AWAIT_NEAR(Udint1, Udint2, 10);

        // AWAIT_SIGNED_EQ(Dint1, Dint2);
        // AWAIT_SIGNED_NE(Dint1, Dint2);
        // AWAIT_SIGNED_GT(Dint1, Dint2);
        // AWAIT_SIGNED_GE(Dint1, Dint2);
        // AWAIT_SIGNED_LT(Dint1, Dint2);
        // AWAIT_SIGNED_LE(Dint1, Dint2);
        // AWAIT_SIGNED_NEAR(Dint1, Dint2, 10);

        // AWAIT_UNSIGNED_EQ(Udint1, Udint2);
        // AWAIT_UNSIGNED_NE(Udint1, Udint2);
        // AWAIT_UNSIGNED_GT(Udint1, Udint2);
        // AWAIT_UNSIGNED_GE(Udint1, Udint2);
        // AWAIT_UNSIGNED_LT(Udint1, Udint2);
        // AWAIT_UNSIGNED_LE(Udint1, Udint2);
        // AWAIT_UNSIGNED_NEAR(Udint1, Udint2, 10);

        MESSAGE_INFO("Info Text - WaitForCondition - Middled");
        nextStep();
        break;
    case 2:
        MESSAGE_INFO("Info Text - WaitForCondition - Case 2");

        // ASSERT_TRUE(BusyCondition);
        // ASSERT_FALSE(!BusyCondition);

        // ASSERT_EQ(Udint1, 123);
        // ASSERT_EQ(Udint1, (UDINT)123);

        // ASSERT_EQ(Dint1, Dint2);
        // ASSERT_NE(Dint1, Dint2);
        // ASSERT_GT(Dint1, Dint2);
        // ASSERT_GE(Dint1, Dint2);
        // ASSERT_LT(Dint1, Dint2);
        // ASSERT_LE(Dint1, Dint2);
        // ASSERT_NEAR(Dint1, Dint2, 10);

        // ASSERT_EQ(Udint1, Udint2);
        // ASSERT_NE(Udint1, Udint2);
        // ASSERT_GT(Udint1, Udint2);
        // ASSERT_GE(Udint1, Udint2);
        // ASSERT_LT(Udint1, Udint2);
        // ASSERT_LE(Udint1, Udint2);
        // ASSERT_NEAR(Udint1, Udint2, 10);

        // ASSERT_SIGNED_EQ(Dint1, Dint2);
        // ASSERT_SIGNED_NE(Dint1, Dint2);
        // ASSERT_SIGNED_GT(Dint1, Dint2);
        // ASSERT_SIGNED_GE(Dint1, Dint2);
        // ASSERT_SIGNED_LT(Dint1, Dint2);
        // ASSERT_SIGNED_LE(Dint1, Dint2);
        // ASSERT_SIGNED_NEAR(Dint1, Dint2, 10);

        // ASSERT_UNSIGNED_EQ(Udint1, Udint2);
        // ASSERT_UNSIGNED_NE(Udint1, Udint2);
        // ASSERT_UNSIGNED_GT(Udint1, Udint2);
        // ASSERT_UNSIGNED_GE(Udint1, Udint2);
        // ASSERT_UNSIGNED_LT(Udint1, Udint2);
        // ASSERT_UNSIGNED_LE(Udint1, Udint2);
        // ASSERT_UNSIGNED_NEAR(Udint1, Udint2, 10);

        // ASSERT_FLOAT_EQ(FloatVar1, FloatVar2);
        // ASSERT_FLOAT_NE(FloatVar1, FloatVar2);
        // ASSERT_FLOAT_NEAR(FloatVar1, FloatVar2, 0.2f);

        // ASSERT_REAL_EQ(FloatVar1, FloatVar2);
        // ASSERT_REAL_NE(FloatVar1, FloatVar2);
        // ASSERT_REAL_NEAR(FloatVar1, FloatVar2, 0.2f);

        // ASSERT_DOUBLE_EQ(DoubleVar1, DoubleVar2);
        // ASSERT_DOUBLE_NE(DoubleVar1, DoubleVar2);
        // ASSERT_DOUBLE_NEAR(DoubleVar1, DoubleVar2, 0.2);

        // ASSERT_LREAL_EQ(DoubleVar1, DoubleVar2);
        // ASSERT_LREAL_NE(DoubleVar1, DoubleVar2);
        // ASSERT_LREAL_NEAR(DoubleVar1, DoubleVar2, 0.2);

        // ASSERT_STRING_EQ(Str1, Str2);
        // ASSERT_STRING_NE(Str1, Str2);
        // ASSERT_STRING_CASEEQ(Str1, Str2);
        // ASSERT_STRING_CASENE(Str1, Str2);

        // ASSERT_WSTRING_EQ(wStr1, wStr2);
        // ASSERT_WSTRING_NE(wStr1, wStr2);
        nextStep();
        break;
    case 3:
        MESSAGE_INFO("Info Text - WaitForCondition - Case 3");

        EXPECT_TRUE(BusyCondition);
        EXPECT_FALSE(!BusyCondition);

        EXPECT_EQ(Udint1, 123);        // non fractional value considered as Int/Dint if not type casted
        EXPECT_EQ(Udint1, (UDINT)123); // Always perform type cast for constant values

        EXPECT_EQ(Dint1, Dint2);
        EXPECT_NE(Dint1, Dint2);
        EXPECT_GT(Dint1, Dint2);
        EXPECT_GE(Dint1, Dint2);
        EXPECT_LT(Dint1, Dint2);
        EXPECT_LE(Dint1, Dint2);
        EXPECT_NEAR(Dint1, Dint2, 10); // One signed expected or actual makes abs_error type casting as Dint

        EXPECT_EQ(Udint1, Udint2);
        EXPECT_NE(Udint1, Udint2);
        EXPECT_GT(Udint1, Udint2);
        EXPECT_GE(Udint1, Udint2);
        EXPECT_LT(Udint1, Udint2);
        EXPECT_LE(Udint1, Udint2);
        EXPECT_NEAR(Udint1, Udint2, 10); // Both unsigned expected and actual makes abs_error type casting as Udint

        EXPECT_SIGNED_EQ(Dint1, Dint2);
        EXPECT_SIGNED_NE(Dint1, Dint2);
        EXPECT_SIGNED_GT(Dint1, Dint2);
        EXPECT_SIGNED_GE(Dint1, Dint2);
        EXPECT_SIGNED_LT(Dint1, Dint2);
        EXPECT_SIGNED_LE(Dint1, Dint2);
        EXPECT_SIGNED_NEAR(Dint1, Dint2, 10); // expected, actual and abs_error are type casted as Dint

        EXPECT_UNSIGNED_EQ(Udint1, Udint2);
        EXPECT_UNSIGNED_NE(Udint1, Udint2);
        EXPECT_UNSIGNED_GT(Udint1, Udint2);
        EXPECT_UNSIGNED_GE(Udint1, Udint2);
        EXPECT_UNSIGNED_LT(Udint1, Udint2);
        EXPECT_UNSIGNED_LE(Udint1, Udint2);
        EXPECT_UNSIGNED_NEAR(Udint1, Udint2, 10); // expected, actual and abs_error are type casted as Udint

        EXPECT_FLOAT_EQ(FloatVar1, FloatVar2);
        EXPECT_FLOAT_NE(FloatVar1, FloatVar2);
        EXPECT_FLOAT_NEAR(FloatVar1, FloatVar2, 0.2f); // expected, actual and abs_error are type casted as Float/Real

        EXPECT_REAL_EQ(FloatVar1, FloatVar2);
        EXPECT_REAL_NE(FloatVar1, FloatVar2);
        EXPECT_REAL_NEAR(FloatVar1, FloatVar2, 0.2f); // expected, actual and abs_error are type casted as Float/Real

        EXPECT_DOUBLE_EQ(DoubleVar1, DoubleVar2);
        EXPECT_DOUBLE_NE(DoubleVar1, DoubleVar2);
        EXPECT_DOUBLE_NEAR(DoubleVar1, DoubleVar2, 0.2); // expected, actual and abs_error are type casted as Double

        EXPECT_LREAL_EQ(DoubleVar1, DoubleVar2);
        EXPECT_LREAL_NE(DoubleVar1, DoubleVar2);
        EXPECT_LREAL_NEAR(DoubleVar1, DoubleVar2, 0.2); // expected, actual and abs_error are type casted as Double

        EXPECT_STRING_EQ(Str1, Str2);
        EXPECT_STRING_NE(Str1, Str2);
        EXPECT_STRING_CASEEQ(Str1, Str2);
        EXPECT_STRING_CASENE(Str1, Str2);

        EXPECT_WSTRING_EQ(wStr1, wStr2);
        EXPECT_WSTRING_NE(wStr1, wStr2);

        nextStep();
        break;
    case 4:
        MESSAGE_INFO("Info Text - WaitForCondition - Finished");
        nextStep();
        break;

    default:
        unitTEST_DONE();
        break;
    }
}

/* TestCase:  add assertions here */
_TEST WaitForConditionAnotherTest(void)
{

    MESSAGE_INFO("Info Text - WaitForConditionAnotherTest");
    TEST_FAIL("TestFailMsg");
    /* test is done */
    unitTEST_DONE();
}

/* TestCase:  add assertions here */
_TEST TestPassed(void)
{

    MESSAGE_INFO("Info Text - TestPassed");

    addInfo("addInfo", __LINE__, __FILE__);
    addPassed(" ", __LINE__, __FILE__);
    addFailure("addFail", __LINE__, __FILE__);
    addAbort("AddAbort", __LINE__, __FILE__);

    /* test is done */
    unitTEST_DONE();
}

/*
UnitTest: This is generated code.
Do not edit! Do not move!
User should not write any test code below.
LastUpdated: 2025-08-06 12:45:20
*/

defUNIT_TEST_CASE(fixtures, 3);

initTEST_CASE(TestTimer)
{

    fixtures[0].name = "WaitForCondition";
    fixtures[0].mode = enabledTEST;
    fixtures[0].test = WaitForCondition;

    fixtures[1].name = "WaitForConditionAnotherTest";
    fixtures[1].mode = enabledTEST;
    fixtures[1].test = WaitForConditionAnotherTest;

    fixtures[2].name = "TestPassed";
    fixtures[2].mode = enabledTEST;
    fixtures[2].test = TestPassed;
}
defUNIT_TEST_SET_CALLER(TestTimer, "TestTimer", setupTest, teardownTest, fixtures, setupSet, teardownSet, cyclicSetCaller);
