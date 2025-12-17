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
//#include "AsIecCon.h"
#include "AsBrWStr.h"
#include "CustAssert.h"
#include "UITGeneral.h"
#include "UITTextMsg.h"

#ifndef __UNIT_TEST_AWAIT_H__
#define __UNIT_TEST_AWAIT_H__

#define OPERATION_AWAIT_TRUE_FALSE(cmdOperator, condition)                 \
    checkTimeout(&timeRecorded_, &timeoutOccured_, timeOut_, &startTime_); \
    switch (cmdOperator)                                                   \
    {                                                                      \
    case OPERATOR_FALSE:                                                   \
        resultCmpOperator_ = !condition;                                   \
        break;                                                             \
    case OPERATOR_TRUE:                                                    \
        resultCmpOperator_ = condition;                                    \
        break;                                                             \
    }                                                                      \
    if (!resultCmpOperator_)                                               \
    {                                                                      \
        if (timeoutOccured_)                                               \
        {                                                                  \
            TEXT_MESSAGE_TRUE_FALSE(MSG_AWAIT, cmdOperator, condition);    \
            unitTEST_ABORT(testMessage_);                                  \
        }                                                                  \
        else                                                               \
        {                                                                  \
            TEST_BUSY;                                                     \
        }                                                                  \
    }                                                                      \
    else                                                                   \
    {                                                                      \
        RESET_EXCEPT_STEP_VARIABLE;                                        \
    }

#define OPERATION_AWAIT_SIGNED(cmdOperator, expected, actual, tolerance)                \
    checkTimeout(&timeRecorded_, &timeoutOccured_, timeOut_, &startTime_);              \
    resultCmpOperator_ = checkCompareSigned(cmdOperator,                                \
                                            (signed long)expected, (signed long)actual, \
                                            (signed long)tolerance);                    \
    if (!resultCmpOperator_)                                                            \
    {                                                                                   \
        if (timeoutOccured_)                                                            \
        {                                                                               \
            TEXT_MESSAGE_SIGNED(MSG_AWAIT, cmdOperator, expected, actual, tolerance);   \
            unitTEST_ABORT(testMessage_);                                               \
        }                                                                               \
        else                                                                            \
        {                                                                               \
            TEST_BUSY;                                                                  \
        }                                                                               \
    }                                                                                   \
    else                                                                                \
    {                                                                                   \
        RESET_EXCEPT_STEP_VARIABLE;                                                     \
    }

#define OPERATION_AWAIT_UNSIGNED(cmdOperator, expected, actual, tolerance)                    \
    checkTimeout(&timeRecorded_, &timeoutOccured_, timeOut_, &startTime_);                    \
    resultCmpOperator_ = checkCompareUnsigned(cmdOperator,                                    \
                                              (unsigned long)expected, (unsigned long)actual, \
                                              (unsigned long)tolerance);                      \
    if (!resultCmpOperator_)                                                                  \
    {                                                                                         \
        if (timeoutOccured_)                                                                  \
        {                                                                                     \
            TEXT_MESSAGE_UNSIGNED(MSG_AWAIT, cmdOperator, expected, actual, tolerance);       \
            unitTEST_ABORT(testMessage_);                                                     \
        }                                                                                     \
        else                                                                                  \
        {                                                                                     \
            TEST_BUSY;                                                                        \
        }                                                                                     \
    }                                                                                         \
    else                                                                                      \
    {                                                                                         \
        RESET_EXCEPT_STEP_VARIABLE;                                                           \
    }

#define OPERATION_AWAIT(operator, expected, actual, tolerance)                                              \
    findDataType(expected, actual);                                                                         \
    checkTimeout(&timeRecorded_, &timeoutOccured_, timeOut_, &startTime_);                                  \
    switch (resultVarDataType_)                                                                             \
    {                                                                                                       \
    case VAR_DOUBLE:                                                                                        \
        resultCmpOperator_ = checkCompareDouble(operator,(double) expected, (double)actual,                 \
                                                (double)tolerance);                                         \
        break;                                                                                              \
    case VAR_FLOAT:                                                                                         \
        resultCmpOperator_ = checkCompareFloat(operator,(float) expected, (float)actual,                    \
                                               (float)tolerance);                                           \
        break;                                                                                              \
    case VAR_UNSIGNED:                                                                                      \
        resultCmpOperator_ = checkCompareUnsigned(operator,(unsigned long) expected, (unsigned long)actual, \
                                                  (unsigned long)tolerance);                                \
        break;                                                                                              \
    case VAR_SIGNED:                                                                                        \
        resultCmpOperator_ = checkCompareSigned(operator,(signed long) expected, (signed long)actual,       \
                                                (signed long)tolerance);                                    \
        break;                                                                                              \
    }                                                                                                       \
    if (!resultCmpOperator_)                                                                                \
    {                                                                                                       \
        if (timeoutOccured_)                                                                                \
        {                                                                                                   \
            switch (resultVarDataType_)                                                                     \
            {                                                                                               \
            case VAR_DOUBLE:                                                                                \
                TEXT_MESSAGE_DOUBLE(MSG_AWAIT, operator, expected, actual, tolerance);                      \
                break;                                                                                      \
            case VAR_FLOAT:                                                                                 \
                TEXT_MESSAGE_FLOAT(MSG_AWAIT, operator, expected, actual, tolerance);                       \
                break;                                                                                      \
            case VAR_UNSIGNED:                                                                              \
                TEXT_MESSAGE_UNSIGNED(MSG_AWAIT, operator, expected, actual, tolerance);                    \
                break;                                                                                      \
            case VAR_SIGNED:                                                                                \
                TEXT_MESSAGE_SIGNED(MSG_AWAIT, operator, expected, actual, tolerance);                      \
                break;                                                                                      \
            }                                                                                               \
            unitTEST_ABORT(testMessage_);                                                                   \
        }                                                                                                   \
        else                                                                                                \
        {                                                                                                   \
            TEST_BUSY;                                                                                      \
        }                                                                                                   \
    }                                                                                                       \
    else                                                                                                    \
    {                                                                                                       \
        RESET_EXCEPT_STEP_VARIABLE;                                                                         \
    }

#define OPERATION_AWAIT_FLOAT(cmdOperator, expected, actual, tolerance)              \
    checkTimeout(&timeRecorded_, &timeoutOccured_, timeOut_, &startTime_);           \
    resultCmpOperator_ = checkCompareFloat(cmdOperator,                              \
                                           (float)expected, (float)actual,           \
                                           (float)tolerance);                        \
    if (!resultCmpOperator_)                                                         \
    {                                                                                \
        if (timeoutOccured_)                                                         \
        {                                                                            \
            TEXT_MESSAGE_FLOAT(MSG_AWAIT, cmdOperator, expected, actual, tolerance); \
            unitTEST_ABORT(testMessage_);                                            \
        }                                                                            \
        else                                                                         \
        {                                                                            \
            TEST_BUSY;                                                               \
        }                                                                            \
    }                                                                                \
    else                                                                             \
    {                                                                                \
        RESET_EXCEPT_STEP_VARIABLE;                                                  \
    }

#define OPERATION_AWAIT_DOUBLE(cmdOperator, expected, actual, tolerance)              \
    checkTimeout(&timeRecorded_, &timeoutOccured_, timeOut_, &startTime_);            \
    resultCmpOperator_ = checkCompareDouble(cmdOperator,                              \
                                            (double)expected, (double)actual,         \
                                            (double)tolerance);                       \
    if (!resultCmpOperator_)                                                          \
    {                                                                                 \
        if (timeoutOccured_)                                                          \
        {                                                                             \
            TEXT_MESSAGE_DOUBLE(MSG_AWAIT, cmdOperator, expected, actual, tolerance); \
            unitTEST_ABORT(testMessage_);                                             \
        }                                                                             \
        else                                                                          \
        {                                                                             \
            TEST_BUSY;                                                                \
        }                                                                             \
    }                                                                                 \
    else                                                                              \
    {                                                                                 \
        RESET_EXCEPT_STEP_VARIABLE;                                                   \
    }

#define OPERATION_AWAIT_STRING(cmdOperator, expected, actual)              \
    checkTimeout(&timeRecorded_, &timeoutOccured_, timeOut_, &startTime_); \
    resultCmpOperator_ = checkCompareString(cmdOperator,                   \
                                            expected, actual);             \
    if (!resultCmpOperator_)                                               \
    {                                                                      \
        if (timeoutOccured_)                                               \
        {                                                                  \
            TEXT_MESSAGE_STRING(MSG_AWAIT, cmdOperator, expected, actual); \
            unitTEST_ABORT(testMessage_);                                  \
        }                                                                  \
        else                                                               \
        {                                                                  \
            TEST_BUSY;                                                     \
        }                                                                  \
    }                                                                      \
    else                                                                   \
    {                                                                      \
        RESET_EXCEPT_STEP_VARIABLE;                                        \
    }

#define OPERATION_AWAIT_WSTRING(cmdOperator, expected, actual)              \
    checkTimeout(&timeRecorded_, &timeoutOccured_, timeOut_, &startTime_);  \
    resultCmpWstr_ = brwcscmp(expected, actual);                            \
    switch (cmdOperator)                                                    \
    {                                                                       \
    case OPERATOR_EQ:                                                       \
        resultCmpOperator_ = (resultCmpWstr_ == 0);                         \
        break;                                                              \
    case OPERATOR_NE:                                                       \
        resultCmpOperator_ = (resultCmpWstr_ != 0);                         \
        break;                                                              \
    }                                                                       \
    if (!resultCmpOperator_)                                                \
    {                                                                       \
        if (timeoutOccured_)                                                \
        {                                                                   \
            TEXT_MESSAGE_WSTRING(MSG_AWAIT, cmdOperator, expected, actual); \
            unitTEST_ABORT(testMessage_);                                   \
        }                                                                   \
        else                                                                \
        {                                                                   \
            TEST_BUSY;                                                      \
        }                                                                   \
    }                                                                       \
    else                                                                    \
    {                                                                       \
        RESET_EXCEPT_STEP_VARIABLE;                                         \
    }

/***********************************************************************************/
/* ASYNCHRONOUS TEST - AWAIT CONDITIONS FOR BOOLEAN                                */
/***********************************************************************************/

/* Asynchronous test, waiting for condition to turn TRUE, Aborted */
#define AWAIT_TRUE(condition) \
    OPERATION_AWAIT_TRUE_FALSE(OPERATOR_TRUE, condition)

/* Asynchronous test, waiting for condition to turn FALSE, Aborted*/
#define AWAIT_FALSE(condition) \
    OPERATION_AWAIT_TRUE_FALSE(OPERATOR_FALSE, condition)

/***********************************************************************************/
/* ASYNCHRONOUS TEST - AWAIT CONDITIONS FOR SIGNED AND UNSIGNED                    */
/***********************************************************************************/

/* Asynchronous test, waiting for condition to match Expected = Actual, Aborted */
#define AWAIT_EQ(expected, actual) \
    OPERATION_AWAIT(OPERATOR_EQ, expected, actual, 0)

/* Asynchronous test, waiting for condition to match Expected != Actual, Aborted */
#define AWAIT_NE(expected, actual) \
    OPERATION_AWAIT(OPERATOR_NE, expected, actual, 0)

/* Asynchronous test, waiting for condition to match Expected > Actual, Aborted */
#define AWAIT_GT(expected, actual) \
    OPERATION_AWAIT(OPERATOR_GT, expected, actual, 0)

/* Asynchronous test, waiting for condition to match Expected >= Actual, Aborted */
#define AWAIT_GE(expected, actual) \
    OPERATION_AWAIT(OPERATOR_GE, expected, actual, 0)

/* Asynchronous test, waiting for condition to match Expected < Actual, Aborted */
#define AWAIT_LT(expected, actual) \
    OPERATION_AWAIT(OPERATOR_LT, expected, actual, 0)

/* Asynchronous test, waiting for condition to match Expected <= Actual, Aborted */
#define AWAIT_LE(expected, actual) \
    OPERATION_AWAIT(OPERATOR_LE, expected, actual, 0)

/* Asynchronous test, waiting for condition to match abs(Delta) >= abs(Expected - Actual), Aborted */
#define AWAIT_NEAR(expected, actual, tolerance) \
    OPERATION_AWAIT(OPERATOR_NEAR, expected, actual, tolerance)

/***********************************************************************************/
/* ASYNCHRONOUS TEST - AWAIT CONDITIONS FOR SIGNED                                 */
/***********************************************************************************/

/* Asynchronous test, waiting for condition to match Expected = Actual, Aborted */
#define AWAIT_SIGNED_EQ(expected, actual) \
    OPERATION_AWAIT_SIGNED(OPERATOR_EQ, expected, actual, 0)

/* Asynchronous test, waiting for condition to match Expected != Actual, Aborted */
#define AWAIT_SIGNED_NE(expected, actual) \
    OPERATION_AWAIT_SIGNED(OPERATOR_NE, expected, actual, 0)

/* Asynchronous test, waiting for condition to match Expected > Actual, Aborted */
#define AWAIT_SIGNED_GT(expected, actual) \
    OPERATION_AWAIT_SIGNED(OPERATOR_GT, expected, actual, 0)

/* Asynchronous test, waiting for condition to match Expected >= Actual, Aborted */
#define AWAIT_SIGNED_GE(expected, actual) \
    OPERATION_AWAIT_SIGNED(OPERATOR_GE, expected, actual, 0)

/* Asynchronous test, waiting for condition to match Expected < Actual, Aborted */
#define AWAIT_SIGNED_LT(expected, actual) \
    OPERATION_AWAIT_SIGNED(OPERATOR_LT, expected, actual, 0)

/* Asynchronous test, waiting for condition to match Expected <= Actual, Aborted */
#define AWAIT_SIGNED_LE(expected, actual) \
    OPERATION_AWAIT_SIGNED(OPERATOR_LE, expected, actual, 0)

/* Asynchronous test, waiting for condition to match abs(Delta) >= abs(Expected - Actual), Aborted */
#define AWAIT_SIGNED_NEAR(expected, actual, tolerance) \
    OPERATION_AWAIT_SIGNED(OPERATOR_NEAR, expected, actual, tolerance)

/***********************************************************************************/
/* ASYNCHRONOUS TEST - AWAIT CONDITIONS FOR UNSIGNED                               */
/***********************************************************************************/

/* Asynchronous test, waiting for condition to match Expected = Actual, Aborted */
#define AWAIT_UNSIGNED_EQ(expected, actual) \
    OPERATION_AWAIT_UNSIGNED(OPERATOR_EQ, expected, actual, 0)

/* Asynchronous test, waiting for condition to match Expected != Actual, Aborted */
#define AWAIT_UNSIGNED_NE(expected, actual) \
    OPERATION_AWAIT_UNSIGNED(OPERATOR_NE, expected, actual, 0)

/* Asynchronous test, waiting for condition to match Expected > Actual, Aborted */
#define AWAIT_UNSIGNED_GT(expected, actual) \
    OPERATION_AWAIT_UNSIGNED(OPERATOR_GT, expected, actual, 0)

/* Asynchronous test, waiting for condition to match Expected >= Actual, Aborted */
#define AWAIT_UNSIGNED_GE(expected, actual) \
    OPERATION_AWAIT_UNSIGNED(OPERATOR_GE, expected, actual, 0)

/* Asynchronous test, waiting for condition to match Expected < Actual, Aborted */
#define AWAIT_UNSIGNED_LT(expected, actual) \
    OPERATION_AWAIT_UNSIGNED(OPERATOR_LT, expected, actual, 0)

/* Asynchronous test, waiting for condition to match Expected <= Actual, Aborted */
#define AWAIT_UNSIGNED_LE(expected, actual) \
    OPERATION_AWAIT_UNSIGNED(OPERATOR_LE, expected, actual, 0)

/* Asynchronous test, waiting for condition to match Delta >= abs(Expected - Actual), Aborted */
#define AWAIT_UNSIGNED_NEAR(expected, actual, tolerance) \
    OPERATION_AWAIT_UNSIGNED(OPERATOR_NEAR, expected, actual, tolerance)

#endif
