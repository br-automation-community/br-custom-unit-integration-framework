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
#include "AsBrWStr.h"
#include "CustAssert.h"
#include "UITGeneral.h"
#include "UITTextMsg.h"
#include "UITAwait.h"
#include "UITAssert.h"
#include "UITExpect.h"

#ifdef __cplusplus
extern "C"
{
#endif

/* Dummies for smart edit autocompletion.  */
#ifdef _SMART_EDIT_DUMMY_
    void nextStep();
    void step();
    void gotoStep(step);

    void setTimeout(TimeoutInMs);
    //setTimeout(10000); //10000ms is timeout for AWAIT_*********
    void setAbortTestSuite(abortTEST_CASE / abortTEST_SET);
    //setAbortTestSuite(abortTEST_CASE); //Abort TestCase but Continues TestSet by executing next TestCase
    //setAbortTestSuite(abortTEST_SET);  //Abort entire TestSet

    void TEST_CASE(testStatus, testDescription, testName);
    //TEST_CASE(enabledTEST, "testDescription", testName); //Ideally, testDescription = "testName"
    //TEST_CASE(disbledTEST, "testDescription", testName); //Ideally, testDescription = "testName
    void TEST_SET(testStatus, testDescription);
    //TEST_SET(enabledTEST, "testDescription"); //Ideally, testDescription = "testSetName"
    //TEST_SET(disbledTEST, "testDescription"); //Ideally, testDescription = "testSetName"

    /*When user uses header file for common setup, teardown or testcases*/
    /*User should define those in task using dummy******* so that script identifies it*/
    void dummyTEST_CASE(testStatus, testDescription, testName);
    //dummyTEST_CASE(enabledTEST, "testDescription", testName); //Ideally, testDescription = "testName"
    //dummyTEST_CASE(disbledTEST, "testDescription", testName); //Ideally, testDescription = "testName"
    void dummyCYCLIC_SET();
    void dummySETUP_SET();
    void dummyTEARDOWN_SET();
    void dummySETUP_TEST();
    void dummyTEARDOWN_TEST();
        
    void MESSAGE_INFO(message);
    /***********************************************************************************/
    /* ASYNCHRONOUS TEST - AWAIT CONDITIONS FOR BOOLEAN                                */
    /***********************************************************************************/
    /* Asynchronous test, waiting for condition to turn TRUE, Aborted */
    void AWAIT_TRUE(condition);

    /* Asynchronous test, waiting for condition to turn FALSE, Aborted*/
    void AWAIT_FALSE(condition);

    /***********************************************************************************/
    /* ASYNCHRONOUS TEST - AWAIT CONDITIONS FOR SIGNED AND UNSIGNED                    */
    /***********************************************************************************/
    /* Asynchronous test, waiting for condition to match Expected = Actual, Aborted */
    void AWAIT_EQ(expected, actual);

    /* Asynchronous test, waiting for condition to match Expected != Actual, Aborted */
    void AWAIT_NE(expected, actual);

    /* Asynchronous test, waiting for condition to match Expected > Actual, Aborted */
    void AWAIT_GT(expected, actual);

    /* Asynchronous test, waiting for condition to match Expected >= Actual, Aborted */
    void AWAIT_GE(expected, actual);

    /* Asynchronous test, waiting for condition to match Expected < Actual, Aborted */
    void AWAIT_LT(expected, actual);

    /* Asynchronous test, waiting for condition to match Expected <= Actual, Aborted */
    void AWAIT_LE(expected, actual);

    /* Asynchronous test, waiting for condition to match abs(Delta) >= abs(Expected - Actual), Aborted */
    void AWAIT_NEAR(expected, actual, tolerance);

    /***********************************************************************************/
    /* ASYNCHRONOUS TEST - AWAIT CONDITIONS FOR SIGNED                                 */
    /***********************************************************************************/
    /* Asynchronous test, waiting for condition to match Expected = Actual, Aborted */
    void AWAIT_SIGNED_EQ(expected, actual);

    /* Asynchronous test, waiting for condition to match Expected != Actual, Aborted */
    void AWAIT_SIGNED_NE(expected, actual);

    /* Asynchronous test, waiting for condition to match Expected > Actual, Aborted */
    void AWAIT_SIGNED_GT(expected, actual);

    /* Asynchronous test, waiting for condition to match Expected >= Actual, Aborted */
    void AWAIT_SIGNED_GE(expected, actual);

    /* Asynchronous test, waiting for condition to match Expected < Actual, Aborted */
    void AWAIT_SIGNED_LT(expected, actual);

    /* Asynchronous test, waiting for condition to match Expected <= Actual, Aborted */
    void AWAIT_SIGNED_LE(expected, actual);

    /* Asynchronous test, waiting for condition to match abs(Delta) >= abs(Expected - Actual), Aborted */
    void AWAIT_SIGNED_NEAR(expected, actual, tolerance);

    /***********************************************************************************/
    /* ASYNCHRONOUS TEST - AWAIT CONDITIONS FOR UNSIGNED                               */
    /***********************************************************************************/
    /* Asynchronous test, waiting for condition to match Expected = Actual, Aborted */
    void AWAIT_UNSIGNED_EQ(expected, actual);

    /* Asynchronous test, waiting for condition to match Expected != Actual, Aborted */
    void AWAIT_UNSIGNED_NE(expected, actual);

    /* Asynchronous test, waiting for condition to match Expected > Actual, Aborted */
    void AWAIT_UNSIGNED_GT(expected, actual);

    /* Asynchronous test, waiting for condition to match Expected >= Actual, Aborted */
    void AWAIT_UNSIGNED_GE(expected, actual);

    /* Asynchronous test, waiting for condition to match Expected < Actual, Aborted */
    void AWAIT_UNSIGNED_LT(expected, actual);

    /* Asynchronous test, waiting for condition to match Expected <= Actual, Aborted */
    void AWAIT_UNSIGNED_LE(expected, actual);

    /* Asynchronous test, waiting for condition to match Delta >= abs(Expected - Actual), Aborted */
    void AWAIT_UNSIGNED_NEAR(expected, actual, tolerance);

    /***********************************************************************************/
    /* SYNCHRONOUS TEST - ASSERT (FATAL) CONDITIONS FOR BOOLEAN                        */
    /***********************************************************************************/
    /* Synchronous test, Check if condition is TRUE, Aborted */
    void ASSERT_TRUE(condition);

    /* Synchronous test, Check if condition is FALSE, Aborted */
    void ASSERT_FALSE(condition);

    /***********************************************************************************/
    /* SYNCHRONOUS TEST - ASSERT (FATAL) CONDITIONS FOR SIGNED AND UNSIGNED            */
    /***********************************************************************************/

    /* Synchronous test, Check if expected = actual, Aborted */
    void ASSERT_EQ(expected, actual);

    /* Synchronous test, Check if expected != actual, Aborted */
    void ASSERT_NE(expected, actual);

    /* Synchronous test, Check if expected > actual, Aborted */
    void ASSERT_GT(expected, actual);

    /* Synchronous test, Check if expected >= actual, Aborted */
    void ASSERT_GE(expected, actual);

    /* Synchronous test, Check if expected < actual, Aborted */
    void ASSERT_LT(expected, actual);

    /* Synchronous test, Check if expected <= actual, Aborted */
    void ASSERT_LE(expected, actual);

    /* Synchronous test, Check if abs(error) >= abs(expected - actual), Aborted */
    void ASSERT_NEAR(expected, actual, abs_error);

    /***********************************************************************************/
    /* SYNCHRONOUS TEST - ASSERT (FATAL) CONDITIONS FOR SIGNED                         */
    /***********************************************************************************/

    /* Synchronous test, Check if expected = actual, Aborted */
    void ASSERT_SIGNED_EQ(expected, actual);

    /* Synchronous test, Check if expected != actual, Aborted */
    void ASSERT_SIGNED_NE(expected, actual);

    /* Synchronous test, Check if expected > actual, Aborted */
    void ASSERT_SIGNED_GT(expected, actual);

    /* Synchronous test, Check if expected >= actual, Aborted */
    void ASSERT_SIGNED_GE(expected, actual);

    /* Synchronous test, Check if expected < actual, Aborted */
    void ASSERT_SIGNED_LT(expected, actual);

    /* Synchronous test, Check if expected <= actual, Aborted */
    void ASSERT_SIGNED_LE(expected, actual);

    /* Synchronous test, Check if abs(error) >= abs(expected - actual), Aborted */
    void ASSERT_SIGNED_NEAR(expected, actual, abs_error);

    /***********************************************************************************/
    /* SYNCHRONOUS TEST - ASSERT (FATAL) CONDITIONS FOR UNSIGNED                       */
    /***********************************************************************************/

    /* Synchronous test, Check if expected = actual, Aborted */
    void ASSERT_UNSIGNED_EQ(expected, actual);

    /* Synchronous test, Check if expected != actual, Aborted */
    void ASSERT_UNSIGNED_NE(expected, actual);

    /* Synchronous test, Check if expected > actual, Aborted */
    void ASSERT_UNSIGNED_GT(expected, actual);

    /* Synchronous test, Check if expected >= actual, Aborted */
    void ASSERT_UNSIGNED_GE(expected, actual);

    /* Synchronous test, Check if expected < actual, Aborted */
    void ASSERT_UNSIGNED_LT(expected, actual);

    /* Synchronous test, Check if expected <= actual, Aborted */
    void ASSERT_UNSIGNED_LE(expected, actual);

    /* Synchronous test, Check if abs(error) >= abs(expected - actual), Aborted */
    void ASSERT_UNSIGNED_NEAR(expected, actual, abs_error);

    /***********************************************************************************/
    /* SYNCHRONOUS TEST - ASSERT (FATAL) CONDITIONS FOR FLOAT                          */
    /***********************************************************************************/

    /* Synchronous test, Check if expect = actual, Aborted */
    void ASSERT_FLOAT_EQ(expected, actual);

    /* Synchronous test, Check if expect != actual, Aborted */
    void ASSERT_FLOAT_NE(expected, actual);

    /* Synchronous test, Check if abs(error) >= abs(expected - actual), Aborted */
    void ASSERT_FLOAT_NEAR(expected, actual, abs_error);

    /***********************************************************************************/
    /* SYNCHRONOUS TEST - ASSERT (FATAL) CONDITIONS FOR REAL                           */
    /***********************************************************************************/

    /* Synchronous test, Check if expect = actual, Aborted */
    void ASSERT_REAL_EQ(expected, actual);

    /* Synchronous test, Check if expect != actual, Aborted */
    void ASSERT_REAL_NE(expected, actual);

    /* Synchronous test, Check if abs(error) >= abs(expected - actual), Aborted */
    void ASSERT_REAL_NEAR(expected, actual, abs_error);

    /***********************************************************************************/
    /* SYNCHRONOUS TEST - ASSERT (FATAL) CONDITIONS FOR DOUBLE                         */
    /***********************************************************************************/

    /* Synchronous test, Check if expect = actual, Aborted */
    void ASSERT_DOUBLE_EQ(expected, actual);

    /* Synchronous test, Check if expect != actual, Aborted */
    void ASSERT_DOUBLE_NE(expected, actual);

    /* Synchronous test, Check if abs(error) >= abs(expected - actual), Aborted */
    void ASSERT_DOUBLE_NEAR(expected, actual, abs_error);

    /***********************************************************************************/
    /* SYNCHRONOUS TEST - ASSERT (FATAL) CONDITIONS FOR LREAL                          */
    /***********************************************************************************/

    /* Synchronous test, Check if expect = actual, Aborted */
    void ASSERT_LREAL_EQ(expected, actual);

    /* Synchronous test, Check if expect != actual, Aborted */
    void ASSERT_LREAL_NE(expected, actual);

    /* Synchronous test, Check if abs(error) >= abs(expected - actual), Aborted */
    void ASSERT_LREAL_NEAR(expected, actual, abs_error);

    /***********************************************************************************/
    /* SYNCHRONOUS TEST - ASSERT (FATAL) CONDITIONS FOR STRING                         */
    /***********************************************************************************/

    /* Synchronous test, Check if expect = actual, Aborted */
    void ASSERT_STRING_EQ(expected, actual);

    /* Synchronous test, Check if expect != actual, Aborted */
    void ASSERT_STRING_NE(expected, actual);

    /* Synchronous test, Check while ignoring case if expect = actual, Aborted */
    void ASSERT_STRING_CASEEQ(expected, actual);

    /* Synchronous test, Check while ignoring case if expect != actual, Aborted */
    void ASSERT_STRING_CASENE(expected, actual);

    /***********************************************************************************/
    /* SYNCHRONOUS TEST - ASSERT (FATAL) CONDITIONS FOR WSTRING                        */
    /***********************************************************************************/

    /* Synchronous test, Check if expect = actual, Aborted */
    void ASSERT_WSTRING_EQ(expected, actual);

    /* Synchronous test, Check if expect != actual, Aborted */
    void ASSERT_WSTRING_NE(expected, actual);

    /***********************************************************************************/
    /* SYNCHRONOUS TEST - EXPECT (NON-FATAL) CONDITIONS FOR BOOLEAN                    */
    /***********************************************************************************/

    /* Synchronous test, Check if condition is TRUE, Failed */
    void EXPECT_TRUE(condition);

    /* Synchronous test, Check if condition is FALSE, Failed */
    void EXPECT_FALSE(condition);

    /***********************************************************************************/
    /* SYNCHRONOUS TEST - EXPECT (NON-FATAL) CONDITIONS FOR SIGNED AND UNSIGNED        */
    /***********************************************************************************/
    /* Synchronous test, Check if expect = actual, Failed */
    void EXPECT_EQ(expected, actual);

    /* Synchronous test, Check if expect != actual, Failed */
    void EXPECT_NE(expected, actual);

    /* Synchronous test, Check if expect > actual, Failed */
    void EXPECT_GT(expected, actual);

    /* Synchronous test, Check if expect >= actual, Failed */
    void EXPECT_GE(expected, actual);

    /* Synchronous test, Check if expect < actual, Failed */
    void EXPECT_LT(expected, actual);

    /* Synchronous test, Check if expect <= actual, Failed */
    void EXPECT_LE(expected, actual);

    /* Synchronous test, Check if abs(error) >= abs(expected - actual), Failed */
    void EXPECT_NEAR(expected, actual, abs_error);

    /***********************************************************************************/
    /* SYNCHRONOUS TEST - EXPECT (NON-FATAL) CONDITIONS FOR SIGNED                     */
    /***********************************************************************************/

    /* Synchronous test, Check if expect = actual, Failed */
    void EXPECT_SIGNED_EQ(expected, actual);

    /* Synchronous test, Check if expect != actual, Failed */
    void EXPECT_SIGNED_NE(expected, actual);

    /* Synchronous test, Check if expect > actual, Failed */
    void EXPECT_SIGNED_GT(expected, actual);

    /* Synchronous test, Check if expect >= actual, Failed */
    void EXPECT_SIGNED_GE(expected, actual);

    /* Synchronous test, Check if expect < actual, Failed */
    void EXPECT_SIGNED_LT(expected, actual);

    /* Synchronous test, Check if expect <= actual, Failed */
    void EXPECT_SIGNED_LE(expected, actual);

    /* Synchronous test, Check if abs(error) >= abs(expected - actual), Failed */
    void EXPECT_SIGNED_NEAR(expected, actual, abs_error);

    /***********************************************************************************/
    /* SYNCHRONOUS TEST - EXPECT (NON-FATAL) CONDITIONS FOR UNSIGNED                   */
    /***********************************************************************************/

    /* Synchronous test, Check if expect = actual, Failed */
    void EXPECT_UNSIGNED_EQ(expected, actual);

    /* Synchronous test, Check if expect = actual, Failed */
    void EXPECT_UNSIGNED_NE(expected, actual);

    /* Synchronous test, Check if expect = actual, Failed */
    void EXPECT_UNSIGNED_GT(expected, actual);

    /* Synchronous test, Check if expect = actual, Failed */
    void EXPECT_UNSIGNED_GE(expected, actual);

    /* Synchronous test, Check if expect = actual, Failed */
    void EXPECT_UNSIGNED_LT(expected, actual);

    /* Synchronous test, Check if expect = actual, Failed */
    void EXPECT_UNSIGNED_LE(expected, actual);

    /* Synchronous test, Check if abs(error) >= abs(expected - actual), Failed */
    void EXPECT_UNSIGNED_NEAR(expected, actual, abs_error);

    /***********************************************************************************/
    /* SYNCHRONOUS TEST - EXPECT (NON-FATAL) CONDITIONS FOR FLOAT                      */
    /***********************************************************************************/

    /* Synchronous test, Check if expect = actual, Failed */
    void EXPECT_FLOAT_EQ(expected, actual);

    /* Synchronous test, Check if expect != actual, Failed */
    void EXPECT_FLOAT_NE(expected, actual);

    /* Synchronous test, Check if abs(error) >= abs(expected - actual), Failed */
    void EXPECT_FLOAT_NEAR(expected, actual, abs_error);

    /***********************************************************************************/
    /* SYNCHRONOUS TEST - EXPECT (NON-FATAL) CONDITIONS FOR REAL                       */
    /***********************************************************************************/

    /* Synchronous test, Check if expect = actual, Failed */
    void EXPECT_REAL_EQ(expected, actual);

    /* Synchronous test, Check if expect != actual, Failed */
    void EXPECT_REAL_NE(expected, actual);

    /* Synchronous test, Check if abs(error) >= abs(expected - actual), Failed */
    void EXPECT_REAL_NEAR(expected, actual, abs_error);

    /***********************************************************************************/
    /* SYNCHRONOUS TEST - EXPECT (NON-FATAL) CONDITIONS FOR DOUBLE                     */
    /***********************************************************************************/

    /* Synchronous test, Check if expect = actual, Failed */
    void EXPECT_DOUBLE_EQ(expected, actual);

    /* Synchronous test, Check if expect != actual, Failed */
    void EXPECT_DOUBLE_NE(expected, actual);

    /* Synchronous test, Check if abs(error) >= abs(expected - actual), Failed */
    void EXPECT_DOUBLE_NEAR(expected, actual, abs_error);

    /***********************************************************************************/
    /* SYNCHRONOUS TEST - EXPECT (NON-FATAL) CONDITIONS FOR LREAL                      */
    /***********************************************************************************/

    /* Synchronous test, Check if expect = actual, Failed */
    void EXPECT_LREAL_EQ(expected, actual);

    /* Synchronous test, Check if expect != actual, Failed */
    void EXPECT_LREAL_NE(expected, actual);

    /* Synchronous test, Check if abs(error) >= abs(expected - actual), Failed */
    void EXPECT_LREAL_NEAR(expected, actual, abs_error);

    /***********************************************************************************/
    /* SYNCHRONOUS TEST - EXPECT (NON-FATAL) CONDITIONS FOR STRING                     */
    /***********************************************************************************/

    /* Synchronous test, Check if expect = actual, Failed */
    void EXPECT_STRING_EQ(expected, actual);

    /* Synchronous test, Check if expect != actual, Failed */
    void EXPECT_STRING_NE(expected, actual);

    /* Synchronous test, Check while ignoring case if expect = actual, Failed */
    void EXPECT_STRING_CASEEQ(expected, actual);

    /* Synchronous test, Check while ignoring case if expect != actual, Failed */
    void EXPECT_STRING_CASENE(expected, actual);

    /***********************************************************************************/
    /* SYNCHRONOUS TEST - EXPECT (NON-FATAL) CONDITIONS FOR WSTRING                    */
    /***********************************************************************************/

    /* Synchronous test, Check if expect = actual, Failed */
    void EXPECT_WSTRING_EQ(expected, actual);

    /* Synchronous test, Check if expect != actual, Failed */
    void EXPECT_WSTRING_NE(expected, actual);

#endif

#ifdef __cplusplus
};
#endif
