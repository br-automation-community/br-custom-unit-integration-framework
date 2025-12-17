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

#include "AsBrWStr.h"
#include "math.h"

#ifdef __cplusplus
extern "C"
{
#endif

    void checkTimeout(unsigned char *timeRecorded_, unsigned char *timeoutOccured_,
                      unsigned long timeOut_, unsigned long *startTime_);

    void textMessageTrueFalse(unsigned char type_, unsigned char cmpOperator_,
                              const char *textBoolean_, const char *textMessage_);

    void textMessageSigned(unsigned char type_, unsigned char cmpOperator_,
                           signed long expected_, signed long actual_, signed long delta_,
                           const char *textExpected_, const char *textActual_, const char *textMessage_);

    void textMessageUnsigned(unsigned char type_, unsigned char cmpOperator_,
                             unsigned long expected_, unsigned long actual_, unsigned long delta_,
                             const char *textExpected_, const char *textActual_, const char *textMessage_);

    void textMessageFloat(unsigned char type_, unsigned char cmpOperator_,
                          float expected_, float actual_, float delta_,
                          const char *textExpected_, const char *textActual_, const char *textMessage_);

    void textMessageDouble(unsigned char type_, unsigned char cmpOperator_,
                           double expected_, double actual_, double delta_,
                           const char *textExpected_, const char *textActual_, const char *textMessage_);

    void textMessageString(unsigned char type_, unsigned char cmpOperator_,
                           const char *expected_, const char *actual_,
                           const char *textExpected_, const char *textActual_,
                           const char *textMessage_);

    void textMessageWString(unsigned char type_, unsigned char cmpOperator_,
                            const short *expected_, const short *actual_,
                            const char *textExpected_, const char *textActual_,
                            const char *textMessage_);

    unsigned char checkCompareString(unsigned char cmpOperator_,
                                     const char *str1, const char *str2);

    unsigned char checkCompareUnsigned(unsigned char cmpOperator_,
                                       unsigned long expected_, unsigned long actual_, unsigned long delta_);

    unsigned char checkCompareSigned(unsigned char cmpOperator_,
                                     long expected_, long actual_, long delta_);

    unsigned char checkCompareFloat(unsigned char cmpOperator_,
                                    float expected_, float actual_, float delta_);

    unsigned char checkCompareDouble(unsigned char cmpOperator_,
                                     double expected_, double actual_, double delta_);

    long longAbs(long value);
    short shortAbs(short Value);
    float floatAbs(float value);
    double doubleAbs(double value);

    unsigned short floatToString(float value, char *str);
    unsigned short udintToString(unsigned long value, char *str);
    unsigned short doubleToString(double value, char *str);

    int toLowerCase(char c);
    int checkStrCmpIgnoreCase(const char *str1, const char *str2);
    int checkStrCmpWithCase(const char *str1, const char *str2);

    unsigned char checkCompareString(unsigned char cmpOperator_,
                                     const char *str1, const char *str2);

#define false 0
#define true 1

#define FALSE false
#define TRUE true

#define MSG_AWAIT 0
#define MSG_ASSERT 1
#define MSG_EXPECT 2

#define OPERATOR_FALSE 0
#define OPERATOR_TRUE 1

#define OPERATOR_EQ 0
#define OPERATOR_NE 1
#define OPERATOR_GT 2
#define OPERATOR_GE 3
#define OPERATOR_LT 4
#define OPERATOR_LE 5
#define OPERATOR_NEAR 6

#define OPERATOR_CASE_EQ 10
#define OPERATOR_CASE_NE 11

#ifdef __cplusplus
};
#endif
