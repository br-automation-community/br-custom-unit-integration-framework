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

#ifndef __UNIT_TEST_GENERAL_H__
#define __UNIT_TEST_GENERAL_H__

/* Step variable*/
unsigned int stepCount_;
unsigned long currentTime_, startTime_, timeOut_;
unsigned char result_, timeRecorded_, timeoutOccured_;
unsigned char resultCmpOperator_;
unsigned char abortTestCaseSet_;
unsigned long nextStrCatAdr_;
unsigned long cycleCounter_;
signed long resultCmpWstr_;
unsigned char varDataTypeExpect_, varDataTypeActual_;
unsigned char resultVarDataType_;
char testMessage_[512];

#define VAR_OTHER 0
#define VAR_UNSIGNED 1
#define VAR_SIGNED 2
#define VAR_FLOAT 3
#define VAR_DOUBLE 4

#define VarSignType(x) _Generic((x),      \
    _Bool: VAR_UNSIGNED,                  \
    unsigned char: VAR_UNSIGNED,          \
    char: VAR_SIGNED,                     \
    signed char: VAR_SIGNED,              \
    short int: VAR_SIGNED,                \
    unsigned short int: VAR_UNSIGNED,     \
    int: VAR_SIGNED,                      \
    unsigned int: VAR_UNSIGNED,           \
    long int: VAR_SIGNED,                 \
    unsigned long int: VAR_UNSIGNED,      \
    long long int: VAR_SIGNED,            \
    unsigned long long int: VAR_UNSIGNED, \
    float: VAR_FLOAT,                     \
    double: VAR_DOUBLE,                   \
    default: VAR_OTHER)

#define TypeNameString(x) _Generic((x),               \
    _Bool: "bool",                                    \
    unsigned char: "unsigned char",                   \
    char: "char",                                     \
    signed char: "signed char",                       \
    short int: "short int",                           \
    unsigned short int: "unsigned short int",         \
    int: "int",                                       \
    unsigned int: "unsigned int",                     \
    long int: "long int",                             \
    unsigned long int: "unsigned long int",           \
    long long int: "long long int",                   \
    unsigned long long int: "unsigned long long int", \
    float: "float",                                   \
    double: "double",                                 \
    long double: "long double",                       \
    default: "unknown")

/* Increment step variable by count of one*/
#define nextStep() \
    ++stepCount_

/* Read current value of step variable*/
#define step() \
    stepCount_

/* Setting current value of step variable*/
#define gotoStep(step) \
    stepCount_ = step

/* Clear testMessage string*/
#define CLEAR_MESSAGE_STRING                                         \
    brsmemset((unsigned long)testMessage_, 0, sizeof(testMessage_)); \
    nextStrCatAdr_ = (unsigned long)&testMessage_

// #define MESSAGE_ADD(message) \
//     nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, message)

#define RESET_EXCEPT_STEP_VARIABLE \
    timeoutOccured_ = false;       \
    timeRecorded_ = false;         \
    startTime_ = 0

#define RESET_STEP_VARIABLE \
    stepCount_ = 0

#define RESET_VARIABLES         \
    RESET_EXCEPT_STEP_VARIABLE; \
    RESET_STEP_VARIABLE

/* Test done to be used when all required test are performed by user */
#define unitTEST_DONE() \
    RESET_VARIABLES;    \
    TEST_DONE

/* Test Failure to be used when user would like to add message */
#define unitTEST_FAILURE(message) \
    addFailure(message, __LINE__, __FILE__)

/* Test Set/Case Abort to be used when user would like to end test set/case abruptly */
/* default is unitTEST_SET_ABORT untill and unless setAbortTestCaseSet(abortTEST_CASE) is used */
#define unitTEST_ABORT(message)       \
    if (abortTestCaseSet_)            \
    {                                 \
        unitTEST_CASE_ABORT(message); \
    }                                 \
    else                              \
    {                                 \
        unitTEST_SET_ABORT(message);  \
    }

/* Test Set Abort to be used when user would like to end test set abruptly */
#define unitTEST_SET_ABORT(message) \
    RESET_VARIABLES;                \
    TEST_ABORT_MSG(message)

/* Test Case Abort to be used when user would like to end test case abruptly */
#define unitTEST_CASE_ABORT(message) \
    RESET_VARIABLES;                 \
    unitTEST_FAILURE(message);       \
    TEST_DONE

/* Message information with position */
#define MESSAGE_INFO(message) \
    addInfo(message, __LINE__, __FILE__)

/* Setting timeout for asynchronous test */
#define setTimeout(timeout)                     \
    TEST_INFO("Timeout set to " #timeout "ms"); \
    timeOut_ = timeout

/* Setting abort for suite TEST_SET or TEST_CASE */
#define setAbortTestSuite(abortWhat)                                                     \
    if (abortWhat == abortTEST_CASE)                                                     \
    {                                                                                    \
        TEST_INFO("abort only TEST_CASE, abort message will be treated as \"failure\""); \
        abortTestCaseSet_ = abortTEST_CASE;                                              \
    }                                                                                    \
    else if (abortWhat == abortTEST_SET)                                                 \
    {                                                                                    \
        TEST_INFO("abort entire TEST_SET, abort message will be treated as \"error\"");  \
        abortTestCaseSet_ = abortTEST_SET;                                               \
    }

// return true when numCycles are executed
inline unsigned char waitCycles_(const unsigned long numCycles)
{
    if (cycleCounter_ >= numCycles)
    {
        cycleCounter_ = 0;
        return true;
    }
    cycleCounter_++;
    return false;
}

#define findDataType(expected, actual)                                                     \
    varDataTypeExpect_ = VarSignType(expected);                                            \
    varDataTypeActual_ = VarSignType(actual);                                              \
    if ((varDataTypeExpect_ == VAR_DOUBLE) || (varDataTypeActual_ == VAR_DOUBLE))          \
    {                                                                                      \
        resultVarDataType_ = VAR_DOUBLE;                                                   \
    }                                                                                      \
    else if ((varDataTypeExpect_ == VAR_FLOAT) || (varDataTypeActual_ == VAR_FLOAT))       \
    {                                                                                      \
        resultVarDataType_ = VAR_FLOAT;                                                    \
    }                                                                                      \
    else if ((varDataTypeExpect_ == VAR_UNSIGNED) && (varDataTypeActual_ == VAR_UNSIGNED)) \
    {                                                                                      \
        resultVarDataType_ = VAR_UNSIGNED;                                                 \
    }                                                                                      \
    else                                                                                   \
    {                                                                                      \
        resultVarDataType_ = VAR_SIGNED;                                                   \
    }

#define abortTEST_CASE 1
#define abortTEST_SET 0

#define enabledTEST 1
#define disabledTEST 0

#define dummyTEST_CASE(testStatus, testDescription, testName)
#define dummyCYCLIC_SET()
#define dummySETUP_SET()
#define dummyTEARDOWN_SET()
#define dummySETUP_TEST()
#define dummyTEARDOWN_TEST()

#define TEST_SET(testStatus, testDescription)
// testStatus = enabledTEST or disabledTEST

#define TEST_CASE(testStatus, testDescription, testName) \
    static testStatusEnum testName(void) // testStatus = enabledTEST or disabledTEST

#define externUNIT_TEST_SET extern TestCaller

#define externUNIT_TEST_CASE extern TestFixture

#define defUNIT_TEST_CASE(fixtures, count) \
	static TestFixture fixtures[count]

#define initTEST_CASE(name) \
    void initTEST_CASE_##name()

#define externTEST_CASE(name) \
    extern void initTEST_CASE_##name()

#define callTEST_CASE(name) \
    initTEST_CASE_##name()

#define defUNIT_TEST_SET_CALLER(testSet, testSetName, setupTestSuite, teardownTestSuite, fixtures, setupSetSuite, teardownSetSuite, cyclicSetCallerSuite) \
    TestCaller testSet =                                                                                                                                  \
        {                                                                                                                                                 \
            (TestImplement *)&TestCallerImplement,                                                                                                        \
            testSetName,                                                                                                                                  \
            stateStart,                                                                                                                                   \
            0,                                                                                                                                            \
            setupTestSuite,                                                                                                                               \
            teardownTestSuite,                                                                                                                            \
            sizeof(fixtures) / sizeof(fixtures[0]),                                                                                                       \
            (TestFixture *)fixtures,                                                                                                                      \
            setupSetSuite,                                                                                                                                \
            teardownSetSuite,                                                                                                                             \
            cyclicSetCallerSuite,                                                                                                                         \
            1}

#define defUNIT_TEST_SET(fixtures, count) \
    static TestSetActive fixtures[count];

#define initTEST_SET() \
    void initialiseTEST_SET()
    
#define externTEST_SET() \
    extern void initialisetTEST_SET()

#define callTEST_SET() \
    initialiseTEST_SET()

#define defUNIT_TEST_SET_HANDLER()                  \
    TestSetList setList = {                         \
        sizeof(utTestSets) / sizeof(TestSetActive), \
        0,                                          \
        (TestSetActive *)&utTestSets}
        
#endif