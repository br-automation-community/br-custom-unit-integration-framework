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
#include "CustAssert.h"

#define TEST_TYPE_TEXT(type_)                                                                 \
    switch (type_)                                                                            \
    {                                                                                         \
    case MSG_AWAIT:                                                                           \
        nextStrCatAdr_ = brsstrcpy((unsigned long)textMessage_, (unsigned long)"Timeout : "); \
        break;                                                                                \
    case MSG_ASSERT:                                                                          \
        nextStrCatAdr_ = brsstrcpy((unsigned long)textMessage_, (unsigned long)"Aborted : "); \
        break;                                                                                \
    case MSG_EXPECT:                                                                          \
        nextStrCatAdr_ = brsstrcpy((unsigned long)textMessage_, (unsigned long)"Failed : ");  \
        break;                                                                                \
    }

#define OPERATION_COMMAND_TEXT(cmpOperator_)                                               \
    switch (cmpOperator_)                                                                  \
    {                                                                                      \
    case OPERATOR_EQ:                                                                      \
        nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)") = (");                \
        break;                                                                             \
    case OPERATOR_NE:                                                                      \
        nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)") != (");               \
        break;                                                                             \
    case OPERATOR_GT:                                                                      \
        nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)") > (");                \
        break;                                                                             \
    case OPERATOR_GE:                                                                      \
        nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)") >= (");               \
        break;                                                                             \
    case OPERATOR_LT:                                                                      \
        nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)") < (");                \
        break;                                                                             \
    case OPERATOR_LE:                                                                      \
        nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)") <= (");               \
        break;                                                                             \
    case OPERATOR_NEAR:                                                                    \
        nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)") within tolerance ("); \
        break;                                                                             \
    }

long longAbs(long value)
{
    return (value < 0 ? -1 * value : value);
}

short shortAbs(short value)
{
    return (value < 0 ? -1 * value : value);
}

float floatAbs(float value)
{
    return (value < 0.0f ? -1.0f * value : value);
}

double doubleAbs(double value)
{
    return (value < 0.0 ? -1.0 * value : value);
}

unsigned short floatToString(float value, char *str)
{
    short exponent = 0;
    short absExponent = 0;
    float fraction = value;
    short maxNumCount = 10;
    short maxExponentInPos = 6;
    short maxExponentInNeg = 4;
    char decDigits[] = "0123456789";
    short intLen = 0;
    short i;
    char valueInNegative = 0;
    int digit;
    int start, end;
    char temp;

    // Handle the sign
    if (signbit(value))
    {
        valueInNegative = 1;
        fraction = -fraction;
        value = -value;
    }

    // Normalize the fraction to be in the range [1, 10)
    while (fraction >= 10.0)
    {
        fraction /= 10.0;
        exponent++;
        absExponent = exponent;
    }
    while (fraction < 1.0 && fraction != 0.0)
    {
        fraction *= 10.0;
        exponent--;
        absExponent = -exponent;
    }

    if (((exponent >= 0) && (exponent <= maxExponentInPos)) ||
        (absExponent <= maxExponentInNeg))
    {
        // Extract integer part
        long intPart = (long)value;

        // Extract floating part
        float floatPart = value - (float)intPart;

        do
        {
            str[intLen++] = decDigits[intPart % 10];
            intPart /= 10;
        } while (intPart > 0);

        short precision;
        precision = maxNumCount - intLen;

        if (valueInNegative == 1)
        {
            str[intLen++] = '-';
        }

        start = 0;
        end = intLen - 1;
        while (start < end)
        {
            temp = str[start];
            str[start] = str[end];
            str[end] = temp;
            start++;
            end--;
        }

        // Add decimal point
        str[intLen++] = '.';

        // Convert floating part to string
        for (i = 0; i < precision; i++)
        {
            floatPart *= 10.0;
            digit = (int)floatPart;
            str[intLen++] = decDigits[digit];
            floatPart -= digit;
            if (floatPart == 0.0)
            {
                break;
            }
        }
        // Remove trailing zeros
        intLen--;
        while (str[intLen] == '0')
        {
            str[intLen] = '\0';
            --intLen;
        }
        if (str[intLen] == '.')
        {
            ++intLen;
            str[intLen] = '0';
        }
        ++intLen;
    }
    else
    {
        long intPart = (long)fraction;
        fraction -= intPart;

        do
        {
            str[intLen++] = decDigits[intPart % 10];
            intPart /= 10;
        } while (intPart > 0);

        if (valueInNegative == 1)
        {
            str[intLen++] = '-';
        }

        start = 0;
        end = intLen - 1;
        while (start < end)
        {
            temp = str[start];
            str[start] = str[end];
            str[end] = temp;
            start++;
            end--;
        }

        // Add decimal point
        str[intLen++] = '.';

        // Convert the fractional part
        for (i = 0; i < 9; i++)
        { // Adjust precision as needed
            fraction *= 10;
            digit = (int)fraction;
            str[intLen++] = decDigits[digit];
            fraction -= digit;
        }
        // Remove trailing zeros
        intLen--;
        while (str[intLen] == '0')
        {
            str[intLen] = '\0';
            --intLen;
        }
        if (str[intLen] == '.')
        {
            ++intLen;
            str[intLen] = '0';
        }
        ++intLen;
        // Append the exponent part
        str[intLen++] = 'E';

        if (exponent < 0)
        {
            str[intLen++] = '-';
            exponent = -exponent;
        }
        char expStr[10];
        int expStrLen = 0;
        do
        {
            expStr[expStrLen++] = decDigits[exponent % 10];
            exponent /= 10;
        } while (exponent > 0);
        for (i = expStrLen - 1; i >= 0; i--)
        {
            str[intLen++] = expStr[i];
        }
    }

    // Null-terminate the string
    str[intLen] = '\0';
    return intLen;
}

unsigned short doubleToString(double value, char *str)
{
    short exponent = 0;
    short absExponent = 0;
    double fraction = value;
    short maxNumCount = 17;
    short maxExponentInPos = 16;
    short maxExponentInNeg = 4;
    char decDigits[] = "0123456789";
    short intLen = 0;
    short i;
    char valueInNegative = 0;
    int digit;
    long longHigh, longLow;
    int start, end;
    char temp;

    // Handle the sign
    if (signbit(value))
    {
        valueInNegative = 1;
        fraction = -fraction;
        value = -value;
    }

    // Normalize the fraction to be in the range [1, 10)
    while (fraction >= 10.0)
    {
        fraction /= 10.0;
        exponent++;
        absExponent = exponent;
    }
    while (fraction < 1.0 && fraction != 0.0)
    {
        fraction *= 10.0;
        exponent--;
        absExponent = -exponent;
    }

    if (((exponent >= 0) && (exponent <= maxExponentInPos)) ||
        (absExponent <= maxExponentInNeg))
    {
        double intPart, floatPart;
        // converting interger part to string
        floatPart = modf(value, &intPart);
        longLow = (long)(fmod(intPart, (double)1000000000.0));
        longHigh = (long)(intPart / (double)1000000000.0);

        short leadingZeros = 0;
        if (longHigh != 0)
        {
            if (longLow > 100000000)
                leadingZeros = 0;
            else if (longLow > 10000000)
                leadingZeros = 1;
            else if (longLow > 1000000)
                leadingZeros = 2;
            else if (longLow > 100000)
                leadingZeros = 3;
            else if (longLow > 10000)
                leadingZeros = 4;
            else if (longLow > 1000)
                leadingZeros = 5;
            else if (longLow > 100)
                leadingZeros = 6;
            else if (longLow > 10)
                leadingZeros = 7;
            else if (longLow >= 0)
                leadingZeros = 8;
        }

        do
        {
            str[intLen++] = decDigits[longLow % 10];
            longLow /= 10;
        } while (longLow > 0);

        if (longHigh != 0)
        {
            for (i = 0; i < leadingZeros; i++)
            {
                str[intLen++] = '0';
            }

            do
            {
                str[intLen++] = decDigits[longHigh % 10];
                longHigh /= 10;
            } while (longHigh > 0);
        }

        short precision;
        precision = maxNumCount - intLen;

        if (valueInNegative == 1)
        {
            str[intLen++] = '-';
        }

        start = 0;
        end = intLen - 1;
        while (start < end)
        {
            temp = str[start];
            str[start] = str[end];
            str[end] = temp;
            start++;
            end--;
        }

        // Add decimal point
        str[intLen++] = '.';

        // Convert floating part to string
        for (i = 0; i < precision; i++)
        {
            floatPart *= 10.0;
            digit = (int)floatPart;
            str[intLen++] = decDigits[digit];
            floatPart -= digit;
            if (floatPart == 0.0)
            {
                break;
            }
        }
        // Remove trailing zeros
        intLen--;
        while (str[intLen] == '0')
        {
            str[intLen] = '\0';
            --intLen;
        }
        if (str[intLen] == '.')
        {
            ++intLen;
            str[intLen] = '0';
        }
        ++intLen;
    }
    else
    {
        long intPart = (long)fraction;
        fraction -= intPart;

        do
        {
            str[intLen++] = decDigits[intPart % 10];
            intPart /= 10;
        } while (intPart > 0);

        if (valueInNegative == 1)
        {
            str[intLen++] = '-';
        }

        start = 0;
        end = intLen - 1;
        while (start < end)
        {
            temp = str[start];
            str[start] = str[end];
            str[end] = temp;
            start++;
            end--;
        }

        // Add decimal point
        str[intLen++] = '.';

        // Convert the fractional part //16
        for (i = 0; i < 16; i++)
        { // Adjust precision as needed
            fraction *= 10;
            digit = (int)fraction;
            str[intLen++] = decDigits[digit];
            fraction -= digit;
        }
        // Remove trailing zeros
        intLen--;
        while (str[intLen] == '0')
        {
            str[intLen] = '\0';
            --intLen;
        }
        if (str[intLen] == '.')
        {
            ++intLen;
            str[intLen] = '0';
        }
        ++intLen;
        // Append the exponent part
        str[intLen++] = 'E';

        if (exponent < 0)
        {
            str[intLen++] = '-';
            exponent = -exponent;
        }
        char expStr[10];
        int expStrLen = 0;
        do
        {
            expStr[expStrLen++] = decDigits[exponent % 10];
            exponent /= 10;
        } while (exponent > 0);
        for (i = expStrLen - 1; i >= 0; i--)
        {
            str[intLen++] = expStr[i];
        }
    }

    // Null-terminate the string
    str[intLen] = '\0';
    return intLen;
}

unsigned short udintToString(unsigned long value, char *str)
{
    char decDigits[] = "0123456789";
    unsigned char i = 0;

    do
    {
        str[i] = decDigits[value % 10];
        value /= 10;
        ++i;
    } while (value > 0);

    int start = 0;
    int end = i - 1;
    char temp;
    while (start < end)
    {
        temp = str[start];
        str[start] = str[end];
        str[end] = temp;
        start++;
        end--;
    }
    // Null-terminate the string
    str[i] = '\0';

    return i + 1;
}

void checkTimeout(unsigned char *timeRecorded_, unsigned char *timeoutOccured_,
                  unsigned long timeOut_, unsigned long *startTime_)
{
    unsigned long currentTime_ = (unsigned long)clock_ms();
//    if (timeOut_ == 0)
//    {
//        *timeoutOccured_ = false;
//        return;
//    }
//    else if (*timeoutOccured_)
    if (timeOut_ == 0)
    {
        timeOut_ = 25000;
    }
    if (*timeoutOccured_)
    {
        return;
    }
    else if (!*timeRecorded_)
    {
        *startTime_ = currentTime_;
        *timeRecorded_ = true;
        *timeoutOccured_ = false;
    }

    if ((currentTime_ - *startTime_) > timeOut_)
    {
        *timeRecorded_ = false;
        *startTime_ = 0;
        *timeoutOccured_ = true;
        return;
    }
}

void textMessageTrueFalse(unsigned char type_, unsigned char cmpOperator_,
                          const char *textBoolean_, const char *textMessage_)
{
    unsigned long nextStrCatAdr_;

    TEST_TYPE_TEXT(type_);

    nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)"value of: ");
    nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)textBoolean_);

    switch (cmpOperator_)
    {
    case OPERATOR_FALSE:
        nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)" Actual: true and Expected: false");
        break;
    case OPERATOR_TRUE:
        nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)" Actual: false and Expected: true");
        break;
    }
}

void textMessageUnsigned(unsigned char type_, unsigned char cmpOperator_,
                         unsigned long expected_, unsigned long actual_, unsigned long abs_error_,
                         const char *textExpected_, const char *textActual_,
                         const char *textMessage_)
{
    unsigned long nextStrCatAdr_;
    char tConversion_[81];

    TEST_TYPE_TEXT(type_);

    nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)"Unsigned condition: (");
    nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)textExpected_);
    OPERATION_COMMAND_TEXT(cmpOperator_);

    nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)textActual_);
    nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)") | exp: ");
    udintToString(expected_, tConversion_);
    nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)tConversion_);

    nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)", act: ");
    udintToString(actual_, tConversion_);
    nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)tConversion_);

    switch (cmpOperator_)
    {
    case OPERATOR_NEAR:
        nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)", tol: ");
        udintToString(abs_error_, tConversion_);
        nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)tConversion_);
        break;
    }
}

void textMessageSigned(unsigned char type_, unsigned char cmpOperator_,
                       signed long expected_, signed long actual_, signed long abs_error_,
                       const char *textExpected_, const char *textActual_,
                       const char *textMessage_)
{
    unsigned long nextStrCatAdr_;
    char tConversion_[81];

    TEST_TYPE_TEXT(type_);

    nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)"Signed condition: (");
    nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)textExpected_);
    OPERATION_COMMAND_TEXT(cmpOperator_);

    nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)textActual_);
    nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)") | exp: ");
    brsitoa(expected_, (unsigned long)tConversion_);
    nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)tConversion_);

    nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)", act: ");
    brsitoa(actual_, (unsigned long)tConversion_);
    nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)tConversion_);

    switch (cmpOperator_)
    {
    case OPERATOR_NEAR:
        nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)", tol: ");
        brsitoa(abs_error_, (unsigned long)tConversion_);
        nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)tConversion_);
        break;
    }
}

void textMessageFloat(unsigned char type_, unsigned char cmpOperator_,
                      float expected_, float actual_, float abs_error_,
                      const char *textExpected_, const char *textActual_,
                      const char *textMessage_)
{
    unsigned long nextStrCatAdr_;
    char tConversion_[81];

    TEST_TYPE_TEXT(type_);

    nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)"Condition: (");
    nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)textExpected_);
    OPERATION_COMMAND_TEXT(cmpOperator_);

    nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)textActual_);
    nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)") | exp: ");

    floatToString(expected_, tConversion_);
    nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)tConversion_);

    nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)", act: ");
    floatToString(actual_, tConversion_);
    nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)tConversion_);

    switch (cmpOperator_)
    {
    case OPERATOR_NEAR:
        nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)", tol: ");
        floatToString(abs_error_, tConversion_);
        nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)tConversion_);
        break;
    }
}

void textMessageDouble(unsigned char type_, unsigned char cmpOperator_,
                       double expected_, double actual_, double abs_error_,
                       const char *textExpected_, const char *textActual_,
                       const char *textMessage_)
{
    unsigned long nextStrCatAdr_;
    char tConversion_[81];

    TEST_TYPE_TEXT(type_);

    nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)"Condition: (");
    nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)textExpected_);
    OPERATION_COMMAND_TEXT(cmpOperator_);

    nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)textActual_);
    nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)") | exp: ");

    doubleToString(expected_, tConversion_);
    nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)tConversion_);

    nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)", act: ");
    doubleToString(actual_, tConversion_);
    nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)tConversion_);

    switch (cmpOperator_)
    {
    case OPERATOR_NEAR:
        nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)", tol: ");
        doubleToString(abs_error_, tConversion_);
        nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)tConversion_);
        break;
    }
}

void textMessageString(unsigned char type_, unsigned char cmpOperator_,
                       const char *expected_, const char *actual_,
                       const char *textExpected_, const char *textActual_,
                       const char *textMessage_)
{
    unsigned long nextStrCatAdr_;

    TEST_TYPE_TEXT(type_);

    nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)"Condition: ");

    switch (cmpOperator_)
    {
    case OPERATOR_CASE_EQ:
    case OPERATOR_CASE_NE:
        nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)"CASE IGNORED: ");
        break;
    }

    nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)"(");
    nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)textExpected_);
    switch (cmpOperator_)
    {
    case OPERATOR_EQ:
    case OPERATOR_CASE_EQ:
        nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)") = (");
        break;
    case OPERATOR_NE:
    case OPERATOR_CASE_NE:
        nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)") != (");
        break;
    }
    nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)textActual_);
    nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)") | exp: \"");
    nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)expected_);
    nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)"\", act: \"");
    nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)actual_);
    nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)"\"");
}

void textMessageWString(unsigned char type_, unsigned char cmpOperator_,
                        const short *expected_, const short *actual_,
                        const char *textExpected_, const char *textActual_,
                        const char *textMessage_)
{
    unsigned long nextStrCatAdr_;
    unsigned long i;
    char tConversion_[81];

    TEST_TYPE_TEXT(type_);

    nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)"Condition: ");

    nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)"(");
    nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)textExpected_);
    switch (cmpOperator_)
    {
    case OPERATOR_EQ:
        nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)") = (");
        break;
    case OPERATOR_NE:
        nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)") != (");
        break;
    }
    nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)textActual_);
    nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)") | exp: \"");

    i = 0;
    while (expected_[i] != 0)
    {
        brsitoa(expected_[i], (unsigned long)tConversion_);
        nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)tConversion_);
        nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)" ");
        i++;
    };
    nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)"0\", act: \"");

    i = 0;
    while (actual_[i] != 0)
    {
        brsitoa(actual_[i], (unsigned long)tConversion_);
        nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)tConversion_);
        nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)" ");
        i++;
    }
    nextStrCatAdr_ = brsstrcat(nextStrCatAdr_, (unsigned long)"0\"");
}

unsigned char checkCompareSigned(unsigned char cmpOperator_,
                                 long expected_, long actual_, long abs_error_)
{
    unsigned char resultCmpOperator_;

    switch (cmpOperator_)
    {
    case OPERATOR_EQ:
        resultCmpOperator_ = (expected_ == actual_);
        break;
    case OPERATOR_NE:
        resultCmpOperator_ = (expected_ != actual_);
        break;
    case OPERATOR_GT:
        resultCmpOperator_ = (expected_ > actual_);
        break;
    case OPERATOR_GE:
        resultCmpOperator_ = (expected_ >= actual_);
        break;
    case OPERATOR_LT:
        resultCmpOperator_ = (expected_ < actual_);
        break;
    case OPERATOR_LE:
        resultCmpOperator_ = (expected_ <= actual_);
        break;
    case OPERATOR_NEAR:
        resultCmpOperator_ = (longAbs(abs_error_) >= longAbs(expected_ - actual_));
    }
    return resultCmpOperator_;
}

unsigned char checkCompareUnsigned(unsigned char cmpOperator_,
                                   unsigned long expected_, unsigned long actual_, unsigned long abs_error_)
{
    unsigned char resultCmpOperator_;

    switch (cmpOperator_)
    {
    case OPERATOR_EQ:
        resultCmpOperator_ = (expected_ == actual_);
        break;
    case OPERATOR_NE:
        resultCmpOperator_ = (expected_ != actual_);
        break;
    case OPERATOR_GT:
        resultCmpOperator_ = (expected_ > actual_);
        break;
    case OPERATOR_GE:
        resultCmpOperator_ = (expected_ >= actual_);
        break;
    case OPERATOR_LT:
        resultCmpOperator_ = (expected_ < actual_);
        break;
    case OPERATOR_LE:
        resultCmpOperator_ = (expected_ <= actual_);
        break;
    case OPERATOR_NEAR:
        if (expected_ >= actual_)
            resultCmpOperator_ = (abs_error_ >= (expected_ - actual_));
        else
            resultCmpOperator_ = (abs_error_ >= (actual_ - expected_));
    }
    return resultCmpOperator_;
}

unsigned char checkCompareFloat(unsigned char cmpOperator_,
                                float expected_, float actual_, float abs_error_)
{
    unsigned char resultCmpOperator_;

    switch (cmpOperator_)
    {
    case OPERATOR_EQ:
        resultCmpOperator_ = (floatAbs(abs_error_) >= floatAbs(expected_ - actual_));
        break;
    case OPERATOR_NE:
        resultCmpOperator_ = (floatAbs(abs_error_) < floatAbs(expected_ - actual_));
        break;
    case OPERATOR_GT:
        resultCmpOperator_ = (expected_ - actual_) > floatAbs(abs_error_);
        break;
    case OPERATOR_GE:
        resultCmpOperator_ = (expected_ - actual_) >= floatAbs(abs_error_);
        break;
    case OPERATOR_LT:
        resultCmpOperator_ = (expected_ - actual_) < floatAbs(abs_error_);
        break;
    case OPERATOR_LE:
        resultCmpOperator_ = (expected_ - actual_) <= floatAbs(abs_error_);
        break;
    case OPERATOR_NEAR:
        resultCmpOperator_ = (floatAbs(abs_error_) >= floatAbs(expected_ - actual_));
        break;
    }
    return resultCmpOperator_;
}

unsigned char checkCompareDouble(unsigned char cmpOperator_,
                                 double expected_, double actual_, double abs_error_)
{
    unsigned char resultCmpOperator_;

    switch (cmpOperator_)
    {
    case OPERATOR_EQ:
        resultCmpOperator_ = (doubleAbs(abs_error_) >= doubleAbs(expected_ - actual_));
        break;
    case OPERATOR_NE:
        resultCmpOperator_ = (doubleAbs(abs_error_) < doubleAbs(expected_ - actual_));
        break;
    case OPERATOR_GT:
        resultCmpOperator_ = (expected_ - actual_) > doubleAbs(abs_error_);
        break;
    case OPERATOR_GE:
        resultCmpOperator_ = (expected_ - actual_) >= doubleAbs(abs_error_);
        break;
    case OPERATOR_LT:
        resultCmpOperator_ = (expected_ - actual_) < doubleAbs(abs_error_);
        break;
    case OPERATOR_LE:
        resultCmpOperator_ = (expected_ - actual_) <= doubleAbs(abs_error_);
        break;
    case OPERATOR_NEAR:
        resultCmpOperator_ = (doubleAbs(abs_error_) >= doubleAbs(expected_ - actual_));
        break;
    }
    return resultCmpOperator_;
}

int toLowerCase(char c)
{
    if (c >= 'A' && c <= 'Z')
    {
        return c + ('a' - 'A');
    }
    return c;
}

int checkStrCmpIgnoreCase(const char *str1, const char *str2)
{
    while (*str1 && (toLowerCase((unsigned char)*str1) == toLowerCase((unsigned char)*str2)))
    {
        str1++;
        str2++;
    }
    return toLowerCase((unsigned char)*str1) - toLowerCase((unsigned char)*str2);
}

int checkStrCmpWithCase(const char *str1, const char *str2)
{
    while (*str1 && ((unsigned char)*str1) == (unsigned char)*str2)
    {
        str1++;
        str2++;
    }
    return (unsigned char)*str1 - (unsigned char)*str2;
}

unsigned char checkCompareString(unsigned char cmpOperator_,
                                 const char *str1, const char *str2)
{
    int cmpResult_;
    switch (cmpOperator_)
    {
    case OPERATOR_EQ:
    case OPERATOR_NE:
        while (*str1 && ((unsigned char)*str1) == (unsigned char)*str2)
        {
            str1++;
            str2++;
        }
        cmpResult_ = (unsigned char)*str1 - (unsigned char)*str2;
        break;
    case OPERATOR_CASE_EQ:
    case OPERATOR_CASE_NE:
        while (*str1 && (toLowerCase((unsigned char)*str1) == toLowerCase((unsigned char)*str2)))
        {
            str1++;
            str2++;
        }
        cmpResult_ = toLowerCase((unsigned char)*str1) - toLowerCase((unsigned char)*str2);
        break;
    }

    switch (cmpOperator_)
    {
    case OPERATOR_EQ:
    case OPERATOR_CASE_EQ:
        return (cmpResult_ == 0);
        break;
    case OPERATOR_NE:
    case OPERATOR_CASE_NE:
        return (cmpResult_ != 0);
        break;
    }
    return 0;
}
