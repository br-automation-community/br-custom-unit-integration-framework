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

#ifndef __UNIT_TEST_TEXT_MESSAGE_H__
#define __UNIT_TEST_TEXT_MESSAGE_H__

// Text Message generation is used in AWAIT, ASSERT and EXPECT
#define TEXT_MESSAGE_TRUE_FALSE(msgType, cmdOperator, condition) \
    CLEAR_MESSAGE_STRING;                                        \
    textMessageTrueFalse(msgType, cmdOperator, #condition, testMessage_)

// Text Message generation is used in AWAIT, ASSERT and EXPECT
#define TEXT_MESSAGE_SIGNED(msgType, cmdOperator, expected, actual, delta)            \
    CLEAR_MESSAGE_STRING;                                                             \
    textMessageSigned(msgType, cmdOperator,                                           \
                      (signed long)expected, (signed long)actual, (signed long)delta, \
                      #expected, #actual, testMessage_)

// Text Message generation is used in AWAIT, ASSERT and EXPECT
#define TEXT_MESSAGE_UNSIGNED(msgType, cmdOperator, expected, actual, delta)                  \
    CLEAR_MESSAGE_STRING;                                                                     \
    textMessageUnsigned(msgType, cmdOperator,                                                 \
                        (unsigned long)expected, (unsigned long)actual, (unsigned long)delta, \
                        #expected, #actual, testMessage_)

// Text Message generation is used in AWAIT, ASSERT and EXPECT
#define TEXT_MESSAGE_FLOAT(msgType, cmdOperator, expected, actual, delta) \
    CLEAR_MESSAGE_STRING;                                                 \
    textMessageFloat(msgType, cmdOperator,                                \
                     (float)expected, (float)actual, (float)delta,        \
                     #expected, #actual, testMessage_)

// Text Message generation is used in AWAIT, ASSERT and EXPECT
#define TEXT_MESSAGE_DOUBLE(msgType, cmdOperator, expected, actual, delta) \
    CLEAR_MESSAGE_STRING;                                                  \
    textMessageDouble(msgType, cmdOperator,                                \
                      (double)expected, (double)actual, (double)delta,     \
                      #expected, #actual, testMessage_)

// Text Message generation is used in AWAIT, ASSERT and EXPECT
#define TEXT_MESSAGE_STRING(msgType, cmdOperator, expected, actual) \
    CLEAR_MESSAGE_STRING;                                           \
    textMessageString(msgType, cmdOperator,                         \
                      expected, actual,                             \
                      #expected, #actual, testMessage_)

// Text Message generation is used in AWAIT, ASSERT and EXPECT
#define TEXT_MESSAGE_WSTRING(msgType, cmdOperator, expected, actual) \
    CLEAR_MESSAGE_STRING;                                            \
    textMessageWString(msgType, cmdOperator,                         \
                       expected, actual,                             \
                       #expected, #actual, testMessage_)

#endif
