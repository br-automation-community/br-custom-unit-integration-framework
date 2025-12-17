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
// #include "AsIecCon.h"
#include "AsBrWStr.h"
#include "CustAssert.h"
#include "UITGeneral.h"
#include "UITTextMsg.h"

#ifndef __UNIT_TEST_ASSERT_H__
#define __UNIT_TEST_ASSERT_H__

#define OPERATION_ASSERT_TRUE_FALSE(operator, condition)          \
    switch (operator)                                             \
    {                                                             \
    case OPERATOR_FALSE:                                          \
        resultCmpOperator_ = condition;                           \
        break;                                                    \
    case OPERATOR_TRUE:                                           \
        resultCmpOperator_ = !condition;                          \
        break;                                                    \
    }                                                             \
    if (resultCmpOperator_)                                      \
    {                                                             \
        TEXT_MESSAGE_TRUE_FALSE(MSG_ASSERT, operator, condition); \
        unitTEST_ABORT(testMessage_);                             \
    }

#define OPERATION_ASSERT_SIGNED(operator, expected, actual, tolerance)              \
    resultCmpOperator_ = checkCompareSigned(operator,(long) expected, (long)actual, \
                                            (long)tolerance);                       \
    if (!resultCmpOperator_)                                                        \
    {                                                                               \
        TEXT_MESSAGE_SIGNED(MSG_ASSERT, operator, expected, actual, tolerance);     \
        unitTEST_ABORT(testMessage_);                                               \
    }

#define OPERATION_ASSERT_UNSIGNED(operator, expected, actual, tolerance)                                \
    resultCmpOperator_ = checkCompareUnsigned(operator,(unsigned long) expected, (unsigned long)actual, \
                                              (unsigned long)tolerance);                                \
    if (!resultCmpOperator_)                                                                            \
    {                                                                                                   \
        TEXT_MESSAGE_UNSIGNED(MSG_ASSERT, operator, expected, actual, tolerance);                       \
        unitTEST_ABORT(testMessage_);                                                                   \
    }

#define OPERATION_ASSERT_FLOAT(operator, expected, actual, tolerance)                \
    resultCmpOperator_ = checkCompareFloat(operator,(float) expected, (float)actual, \
                                           (float)tolerance);                        \
    if (!resultCmpOperator_)                                                         \
    {                                                                                \
        TEXT_MESSAGE_FLOAT(MSG_ASSERT, operator, expected, actual, tolerance);       \
        unitTEST_ABORT(testMessage_);                                                \
    }

#define OPERATION_ASSERT_DOUBLE(operator, expected, actual, tolerance)                  \
    resultCmpOperator_ = checkCompareDouble(operator,(double) expected, (double)actual, \
                                            (double)tolerance);                         \
    if (!resultCmpOperator_)                                                            \
    {                                                                                   \
        TEXT_MESSAGE_DOUBLE(MSG_ASSERT, operator, expected, actual, tolerance);         \
        unitTEST_ABORT(testMessage_);                                                   \
    }

#define OPERATION_ASSERT(operator, expected, actual, tolerance)           \
    findDataType(expected, actual);                                       \
    switch (resultVarDataType_)                                           \
    {                                                                     \
    case VAR_DOUBLE:                                                      \
        OPERATION_ASSERT_DOUBLE(operator, expected, actual, tolerance);   \
        break;                                                            \
    case VAR_FLOAT:                                                       \
        OPERATION_ASSERT_FLOAT(operator, expected, actual, tolerance);    \
        break;                                                            \
    case VAR_UNSIGNED:                                                    \
        OPERATION_ASSERT_UNSIGNED(operator, expected, actual, tolerance); \
        break;                                                            \
    case VAR_SIGNED:                                                      \
        OPERATION_ASSERT_SIGNED(operator, expected, actual, tolerance);   \
        break;                                                            \
    }

#define OPERATION_ASSERT_STRING(operator, expected, actual)              \
    resultCmpOperator_ = checkCompareString(operator, expected, actual); \
    if (!resultCmpOperator_)                                             \
    {                                                                    \
        TEXT_MESSAGE_STRING(MSG_ASSERT, operator, expected, actual);     \
        unitTEST_ABORT(testMessage_);                                    \
    }

#define OPERATION_ASSERT_WSTRING(operator, expected, actual)          \
    resultCmpWstr_ = brwcscmp(expected, actual);                      \
    switch (operator)                                                 \
    {                                                                 \
    case OPERATOR_EQ:                                                 \
        resultCmpOperator_ = (resultCmpWstr_ == 0);                   \
        break;                                                        \
    case OPERATOR_NE:                                                 \
        resultCmpOperator_ = (resultCmpWstr_ != 0);                   \
        break;                                                        \
    }                                                                 \
    if (!resultCmpOperator_)                                          \
    {                                                                 \
        TEXT_MESSAGE_WSTRING(MSG_ASSERT, operator, expected, actual); \
        unitTEST_ABORT(testMessage_);                                 \
    }

/***********************************************************************************/
/* SYNCHRONOUS TEST - ASSERT CONDITIONS FOR BOOLEAN                                */
/***********************************************************************************/
/* Synchronous test, Check if condition is TRUE, Aborted */
#define ASSERT_TRUE(condition) \
    OPERATION_ASSERT_TRUE_FALSE(OPERATOR_TRUE, condition)

// #define ASSERT_TRUE(condition)                                         \
//     if (!condition)                                                    \
//     {                                                                  \
//         TEXT_MESSAGE_TRUE_FALSE(MSG_ASSERT, OPERATOR_TRUE, condition); \
//         unitTEST_SET_ABORT(testMessage_);                              \
//     }

/* Synchronous test, Check if condition is FALSE, Aborted */
#define ASSERT_FALSE(condition) \
    OPERATION_ASSERT_TRUE_FALSE(OPERATOR_FALSE, condition)

// #define ASSERT_FALSE(condition)                                         \
//     if (condition)                                                      \
//     {                                                                   \
//         TEXT_MESSAGE_TRUE_FALSE(MSG_ASSERT, OPERATOR_FALSE, condition); \
//         unitTEST_SET_ABORT(testMessage_);                               \
//     }

/***********************************************************************************/
/* SYNCHRONOUS TEST - EXPECT CONDITIONS FOR SIGNED AND UNSIGNED                    */
/***********************************************************************************/

/* Synchronous test, Check if expected = actual, Aborted */
#define ASSERT_EQ(expected, actual) \
    OPERATION_ASSERT(OPERATOR_EQ, expected, actual, 0)

/* Synchronous test, Check if expected != actual, Aborted */
#define ASSERT_NE(expected, actual) \
    OPERATION_ASSERT(OPERATOR_NE, expected, actual, 0)

/* Synchronous test, Check if expected > actual, Aborted */
#define ASSERT_GT(expected, actual) \
    OPERATION_ASSERT(OPERATOR_GT, expected, actual, 0)

/* Synchronous test, Check if expected >= actual, Aborted */
#define ASSERT_GE(expected, actual) \
    OPERATION_ASSERT(OPERATOR_GE, expected, actual, 0)

/* Synchronous test, Check if expected < actual, Aborted */
#define ASSERT_LT(expected, actual) \
    OPERATION_ASSERT(OPERATOR_LT, expected, actual, 0)

/* Synchronous test, Check if expected <= actual, Aborted */
#define ASSERT_LE(expected, actual) \
    OPERATION_ASSERT(OPERATOR_LE, expected, actual, 0)

/* Synchronous test, Check if abs(error) >= abs(expected - actual), Aborted */
#define ASSERT_NEAR(expected, actual, abs_error) \
    OPERATION_ASSERT(OPERATOR_NEAR, expected, actual, abs_error)

/***********************************************************************************/
/* SYNCHRONOUS TEST - EXPECT CONDITIONS FOR SIGNED                                 */
/***********************************************************************************/

/* Synchronous test, Check if expected = actual, Aborted */
#define ASSERT_SIGNED_EQ(expected, actual) \
    OPERATION_ASSERT_SIGNED(OPERATOR_EQ, expected, actual, 0)

/* Synchronous test, Check if expected != actual, Aborted */
#define ASSERT_SIGNED_NE(expected, actual) \
    OPERATION_ASSERT_SIGNED(OPERATOR_NE, expected, actual, 0)

/* Synchronous test, Check if expected > actual, Aborted */
#define ASSERT_SIGNED_GT(expected, actual) \
    OPERATION_ASSERT_SIGNED(OPERATOR_GT, expected, actual, 0)

/* Synchronous test, Check if expected >= actual, Aborted */
#define ASSERT_SIGNED_GE(expected, actual) \
    OPERATION_ASSERT_SIGNED(OPERATOR_GE, expected, actual, 0)

/* Synchronous test, Check if expected < actual, Aborted */
#define ASSERT_SIGNED_LT(expected, actual) \
    OPERATION_ASSERT_SIGNED(OPERATOR_LT, expected, actual, 0)

/* Synchronous test, Check if expected <= actual, Aborted */
#define ASSERT_SIGNED_LE(expected, actual) \
    OPERATION_ASSERT_SIGNED(OPERATOR_LE, expected, actual, 0)

/* Synchronous test, Check if abs(error) >= abs(expected - actual), Aborted */
#define ASSERT_SIGNED_NEAR(expected, actual, abs_error) \
    OPERATION_ASSERT_SIGNED(OPERATOR_NEAR, expected, actual, abs_error)

/***********************************************************************************/
/* SYNCHRONOUS TEST - EXPECT CONDITIONS FOR UNSIGNED                               */
/***********************************************************************************/

/* Synchronous test, Check if expected = actual, Aborted */
#define ASSERT_UNSIGNED_EQ(expected, actual) \
    OPERATION_ASSERT_UNSIGNED(OPERATOR_EQ, expected, actual, 0)

/* Synchronous test, Check if expected != actual, Aborted */
#define ASSERT_UNSIGNED_NE(expected, actual) \
    OPERATION_ASSERT_UNSIGNED(OPERATOR_NE, expected, actual, 0)

/* Synchronous test, Check if expected > actual, Aborted */
#define ASSERT_UNSIGNED_GT(expected, actual) \
    OPERATION_ASSERT_UNSIGNED(OPERATOR_GT, expected, actual, 0)

/* Synchronous test, Check if expected >= actual, Aborted */
#define ASSERT_UNSIGNED_GE(expected, actual) \
    OPERATION_ASSERT_UNSIGNED(OPERATOR_GE, expected, actual, 0)

/* Synchronous test, Check if expected < actual, Aborted */
#define ASSERT_UNSIGNED_LT(expected, actual) \
    OPERATION_ASSERT_UNSIGNED(OPERATOR_LT, expected, actual, 0)

/* Synchronous test, Check if expected <= actual, Aborted */
#define ASSERT_UNSIGNED_LE(expected, actual) \
    OPERATION_ASSERT_UNSIGNED(OPERATOR_LE, expected, actual, 0)

/* Synchronous test, Check if abs(error) >= abs(expected - actual), Aborted */
#define ASSERT_UNSIGNED_NEAR(expected, actual, abs_error) \
    OPERATION_ASSERT_UNSIGNED(OPERATOR_NEAR, expected, actual, abs_error)

/***********************************************************************************/
/* SYNCHRONOUS TEST - EXPECT CONDITIONS FOR FLOAT                                  */
/***********************************************************************************/

/* Synchronous test, Check if expect = actual, Aborted */
#define ASSERT_FLOAT_EQ(expected, actual) \
    OPERATION_ASSERT_FLOAT(OPERATOR_EQ, expected, actual, (float)expected *(float)TEST_FLOAT_PRECISION)

/* Synchronous test, Check if expect != actual, Aborted */
#define ASSERT_FLOAT_NE(expected, actual) \
    OPERATION_ASSERT_FLOAT(OPERATOR_NE, expected, actual, (float)expected *(float)TEST_FLOAT_PRECISION)

/* Synchronous test, Check if Abs(error) >= abs(expected - actual), Aborted */
#define ASSERT_FLOAT_NEAR(expected, actual, abs_error) \
    OPERATION_ASSERT_FLOAT(OPERATOR_NEAR, expected, actual, abs_error)

/***********************************************************************************/
/* SYNCHRONOUS TEST - EXPECT CONDITIONS FOR REAL                                   */
/***********************************************************************************/

/* Synchronous test, Check if expect = actual, Aborted */
#define ASSERT_REAL_EQ(expected, actual) \
    ASSERT_FLOAT_EQ(expected, actual)

/* Synchronous test, Check if expect != actual, Aborted */
#define ASSERT_REAL_NE(expected, actual) \
    ASSERT_FLOAT_NE(expected, actual)

/* Synchronous test, Check if abs(error) >= abs(expected - actual), Aborted */
#define ASSERT_REAL_NEAR(expected, actual, abs_error) \
    ASSERT_FLOAT_NEAR(expected, actual, abs_error)

/***********************************************************************************/
/* SYNCHRONOUS TEST - EXPECT CONDITIONS FOR DOUBLE                                 */
/***********************************************************************************/

/* Synchronous test, Check if expect = actual, Aborted */
#define ASSERT_DOUBLE_EQ(expected, actual) \
    OPERATION_ASSERT_DOUBLE(OPERATOR_EQ, expected, actual, (double)expected *(double)TEST_DOUBLE_PRECISION)

/* Synchronous test, Check if expect != actual, Aborted */
#define ASSERT_DOUBLE_NE(expected, actual) \
    OPERATION_ASSERT_DOUBLE(OPERATOR_NE, expected, actual, (double)expected *(double)TEST_DOUBLE_PRECISION)

/* Synchronous test, Check if abs(error) >= abs(expected - actual), Aborted */
#define ASSERT_DOUBLE_NEAR(expected, actual, abs_error) \
    OPERATION_ASSERT_DOUBLE(OPERATOR_NEAR, expected, actual, abs_error)

/***********************************************************************************/
/* SYNCHRONOUS TEST - EXPECT CONDITIONS FOR LREAL                                  */
/***********************************************************************************/

/* Synchronous test, Check if expect = actual, Aborted */
#define ASSERT_LREAL_EQ(expected, actual) \
    ASSERT_DOUBLE_EQ(expected, actual)

/* Synchronous test, Check if expect != actual, Aborted */
#define ASSERT_LREAL_NE(expected, actual) \
    ASSERT_DOUBLE_NE(expected, actual)

/* Synchronous test, Check if abs(error) >= abs(expected - actual), Aborted */
#define ASSERT_LREAL_NEAR(expected, actual, abs_error) \
    ASSERT_DOUBLE_NEAR(expected, actual, abs_error)

/***********************************************************************************/
/* SYNCHRONOUS TEST - EXPECT CONDITIONS FOR STRING                                 */
/***********************************************************************************/

/* Synchronous test, Check if expect = actual, Aborted */
#define ASSERT_STRING_EQ(expected, actual) \
    OPERATION_ASSERT_STRING(OPERATOR_EQ, expected, actual)

/* Synchronous test, Check if expect != actual, Aborted */
#define ASSERT_STRING_NE(expected, actual) \
    OPERATION_ASSERT_STRING(OPERATOR_NE, expected, actual)

/* Synchronous test, Check while ignoring case if expect = actual, Aborted */
#define ASSERT_STRING_CASEEQ(expected, actual) \
    OPERATION_ASSERT_STRING(OPERATOR_CASE_EQ, expected, actual)

/* Synchronous test, Check while ignoring case if expect != actual, Aborted */
#define ASSERT_STRING_CASENE(expected, actual) \
    OPERATION_ASSERT_STRING(OPERATOR_CASE_NE, expected, actual)

/***********************************************************************************/
/* SYNCHRONOUS TEST - EXPECT CONDITIONS FOR WSTRING                                */
/***********************************************************************************/

/* Synchronous test, Check if expect = actual, Aborted */
#define ASSERT_WSTRING_EQ(expected, actual) \
    OPERATION_ASSERT_WSTRING(OPERATOR_EQ, expected, actual)

/* Synchronous test, Check if expect != actual, Aborted */
#define ASSERT_WSTRING_NE(expected, actual) \
    OPERATION_ASSERT_WSTRING(OPERATOR_NE, expected, actual)

#endif
