# UNIT INTEGRATION TEST

<a id="TableOfContent"></a>
## Table of contents

- [AutoGenerating file](#AutoGeneratingFile)
    - AutoGenerate code for UnitTest code
    - Event based generate code for UnitTest code
- [Google Chrome setting to view Unit Test report](#BrowserSettingToViewUnitTestReport)
- [Style.xsl file location](#StyleFileLocation)
- [FileDevice for Test Report location](#FileDeviceForTestReport)
- [View of test report in Google Chrome](#ViewUnitTestReportInBrowser)
- [Starting with Unit test](#StartingWithUnitTest)
- [Adaption from Google testing framework](#AdaptionOfGoogleTestFramework)
    - Asynchronous and Synchronous checks
    - BOOLEAN condition
    - Integer based comparison
    - Float or REAL based comparision
    - Double or LREAL based comparision
    - STRING based comparison
    - WSTRING based comparison
- [TEST CASEs, SETUP and TEARDOWN](#TestCaseSetupTearDown)
- [Using mappView visualization](#VisualisationInMappView)
    - Group UIT
    - Single UIT
    - Header
    - Last Unit test information
- [Using B&R UnitTest](#UsingBnRUnitTest)

---

<a id="AutoGeneratingFile"></a>
## AutoGenerting file
[Link to Table of Content](#TableOfContent)

AutoGenerate.ps1 is PowerShell script that reads .C file only and update that file where Au-toGenerated Unit Test code needs to written or updated.  
![](./Logical/Document/ReadMe/AutoGenerateScript.png)


### AutoGenerate code for UnitTest code

- Project -> Change Runtime versions...

Add below line to Configuration Pre-Build Step: in Build Events to AutoGenerate file at every build.

```
PowerShell -ExecutionPolicy ByPass -File $(WIN32_AS_PROJECT_PATH)\Logical\Test\AutoGenerate.ps1
```

![](./Logical/Document/ReadMe/PreBuildCallAutoGenerateScript.png)

### Event based generate code for UnitTest code

When user would not like to generate code automatically, user can also opt for manually AutoGenerate code as and when user would like. Double click "AutoGenerateScript.bat" file and it will generate suitable code for that time.

![](./Logical/Document/ReadMe/AutoGenerateBatch.png)

<a id="BrowserSettingToViewUnitTestReport"></a>
## Google Chrome setting to view Unit Test report
[Link to Table of Content](#TableOfContent)

As shown below, add **--profile-directory=Default --allow-file-access-from-files** to target.

```
"C:\Program Files\Google\Chrome\Application\chrome.exe" --profile-directory=Default --allow-file-access-from-files
```

![](./Logical/Document/ReadMe/GoogleChromeProperty.png)

User should first open Google Chrome then Drag and Drop Unit Test Report XML file to chrome so that it can display it in viewable format. Double clicking XML file will not help here.

<a id="StyleFileLocation"></a>
## Style.xsl file location
[Link to Table of Content](#TableOfContent)

**style.xsl** file must be at the same place where unit test report file is saved in local PC so that Google Chrome can display it properly.

![](./Logical/Document/ReadMe/StyleXslFileLocation.png)

<a id="FileDeviceForTestReport"></a>
## FileDevice for Test Report location
[Link to Table of Content](#TableOfContent)

User should provide FileDevice location as shown below to save Test report as XML file.

![](./Logical/Document/ReadMe/FileDeviceUnitTestReport.png)

<a id="ViewUnitTestReportInBrowser"></a>
## View of test report in Google Chrome
[Link to Table of Content](#TableOfContent)

As shown below, test report will be displayed as viewable format due to style.xsl file used for formatting.

![](./Logical/Document/ReadMe/UnitTestReport1.png)
![](./Logical/Document/ReadMe/UnitTestReport2.png)
![](./Logical/Document/ReadMe/UnitTestReport3.png)

<a id="StartingWithUnitTest"></a>
## Starting with Unit test
[Link to Table of Content](#TableOfContent)

User should provide name of Unit test in name field which is given in **testSuite.c** file.

![](./Logical/Document/ReadMe/NamingUnitTest.png)

<a id="AdaptionOfGoogleTestFramework"></a>
## Adaption from Google testing framework
[Link to Table of Content](#TableOfContent)
### Asynchronous and Synchronous checks

- AWAIT
    - Asynchronous and wait till condition is met
    - Condition is not met within time, test case will be aborted
- EXPECT
    - Synchronous condition check
    - When condition is not met, message is logged for what was not met and test continues
- ASSERT
    - Synchronous condition check
    - When condition is not met, message is logged for what was not met and test is aborted

Variation available for all above described prefixes as shown below. For example, some combinations:
- AWAIT_TRUE
- EXPECT_EQ
- ASSERT_UNSIGNED_EQ
- AWAIT_STRING_EQ

### BOOLEAN condition

- _TRUE(Condition)
    - Boolean variable should be used. Not condition such as X > 5
    - Variable value will be compared with TRUE
    - Condition = TRUE
- _FALSE(Condition)
    - Boolean variable should be used. Not condition such as X > 5
    - Variable value will be compared with FALSE
    - Condition = FALSE

### Integer based comparison

- _EQ(expected, actual)
    - Expected will be compared with actual with equal
    - expected = actual
- _NE(expected, actual)
    - Expected will be compared with actual with not equal
    - expected != actual
- _GE(expected, actual)
    - Expected will be compared with actual with greater than or equal
    - expected >= actual
- _GT(expected, actual)
    - Expected will be compared with actual with greater than
    - expected > actual
- _LE(expected, actual)
    - Expected will be compared with actual with less than or equal
    - expected <= actual
- _LT(expected, actual)
    - Expected will be compared with actual with less than
    - expected < actual
- _NEAR(expected, actual, tolerance)
    - Expected will be compared with actual within range of tolerance
    - Abs(tolerance) >= abs(expected – actual)

Integer based comparison is explicitly available for SIGNED or UNSIGNED. When expected or actual is UDINT, user should use SIGNED explicitly. Example given as below
- _SIGNED_EQ(expected, actual)
- _UNSIGNED_EQ(expected, actual)
 
### Float or REAL based comparision

- _FLOAT_EQ(expected, actual)
- _REAL_EQ(expected, actual)
    - Expected will be compared with actual with equal with floating point precision
    - expected = actual
- _FLOAT_NE(expected, actual)
- _REAL_NE(expected, actual)
    - Expected will be compared with actual with not equal with floating point precision
    - expected != actual
- _FLOAT_NEAR(expected, actual, tolerance)
- _REAL_NEAR(expected, actual, tolerance)
    - Expected will be compared with actual within range of tolerance with floating point precision
    - Abs(tolerance) >= abs(expected – actual)

### Double or LREAL based comparision

- _DOUBLE_EQ(expected, actual)
- _LREAL_EQ(expected, actual)
    - Expected will be compared with actual with equal with floating point precision
    - expected = actual
- _DOUBLE_NE(expected, actual)
- _LREAL_NE(expected, actual)
    - Expected will be compared with actual with not equal with floating point precision
    - expected != actual
- _DOUBLE_NEAR(expected, actual, tolerance)
- _LREAL_NEAR(expected, actual, tolerance)
    - Expected will be compared with actual within range of tolerance with floating point precision
    - Abs(tolerance) >= abs(expected – actual)
 
### STRING based comparison

- _STRING_EQ(expected, actual)
    - Expected will be compared with actual with equal
    - expected = actual
- _STRING_NE(expected, actual)
    - Expected will be compared with actual with not equal
    - expected != actual
- _STRING_CASEEQ(expected, actual)
    - Expected will be compared with actual with equal while ignoring case sensitivity
    - expected = actual
- _STRING_CASENE(expected, actual)
    - Expected will be compared with actual with not equal while ignoring case sensitivity
    - expected != actual

### WSTRING based comparison

- _WSTRING_EQ(expected, actual)
    - Expected will be compared with actual with equal
    - expected = actual
- _WSTRING_NE(expected, actual)
    - Expected will be compared with actual with not equal
    - expected != actual

<a id="TestCaseSetupTearDown"></a>
## TEST CASEs, SETUP and TEARDOWN
[Link to Table of Content](#TableOfContent)

- void TEST_CASE(testStatus, testDescription, testName)
    - new style for TestCase where user can enable and disabled test as well
    - void TEST_CASE(enabledTEST, “ExpectTimerOver”, ExpectTimerOver);
        - testStatus – enabledTEST / disabledTEST
        - testDescription – ideally same as testName. However, user can still decide by own
        - testName – name of the test case

![](./Logical/Document/ReadMe/DemoTestCase.png)

- _TEST testName (void)
    - Standard style for TestCase
    - _TEST ExpectTimerOver(void)

![](./Logical/Document/ReadMe/DemoTest.png)

- void dummyTEST_CASE(testStatus, testDescription, testName);
    - when user has test case in header file that is included in that c file.

![](./Logical/Document/ReadMe/DemoDummyTestCase.png)

- void TEST_SET(testStatus, testDescription);
    - testStatus – enabledTEST / disabledTEST
    - testDescription – ideally same as testSetName(name of c file). However, user can still decide by own.

![](./Logical/Document/ReadMe/DemoTestSet.png)

- When user have CYCLE_SET, SETUP_SET, TEARDOWN_SET, SETUP_TEST, TEARDOWN_TEST implemented in header file and that header file is included in c file, user should add one-liner as shown below so that auto generate script can read and make test set accordingly.
    - void dummyCYCLIC_SET();
    - void dummySETUP_SET();
    - void dummyTEARDOWN_SET();
    - void dummySETUP_TEST();
    - void dummyTEARDOWN_TEST();
- User must define time-out for AWAIT in _SETUP_SET or _SETUP_TEST or TEST_CASE. If not defined, timeout is 25sec which user may update as required.
    - void setTimeout(TimeoutInMs);
    - setTimeout(10000); //10000ms is timeout for AWAIT_*********

![](./Logical/Document/ReadMe/DemoSetupSet.png)

- void setAbortTestSuite(abortTEST_CASE / abortTEST_SET);
    - User can select to abort TEST_CASE or TEST_SET. As per the testing frame work, de-fault is TEST_SET. However, this testing framework gives options also to select between TEST_CASE or TEST_SET. This should be called inside _SETUP_SET().
- setAbortTestSuite(abortTEST_CASE);
- setAbortTestSuite(abortTEST_SET);

<a id="VisualisationInMappView"></a>
## Using mappView visualization
[Link to Table of Content](#TableOfContent)

User can access mappView visualization using below link. Replace \[IpAddress\] with actual.
- \[IpAddress\]:81/index.html?visuId=visUnitTest
- localhost:81/index.html?visuId= visUnitTest

### Group UIT

![](./Logical/Document/ReadMe/UITGroup.png)

1.	GroupUIT – When user would like to run Configured Test Items one by one in sequence
2.	SingleUIT – When user would like to run selected test from Available Test Items
3.	Available Test Items – List of available Unit test displayed after pressing refresh(9)
4.	Configured Test Items – List of Unit tests those are selected to run in sequential manner
5.	Select all Available Test Items for Configured Test Items
6.	Remove all Configured Test Items
7.	Double click on Unit Tests to append to Configured Test Items
8.	Double click on Unit Tests to remove from Configured Test Items
9.	Refresh list of Available Test Items and empty Configured Test Items
10.	Run All Unit tests, in sequential manner, those are in Configured Test Items
11.	Unchecked – Append Date and Time to report file (UnitTest_2025_10_02_17_06_11.xml)  
Checked – Report file without Date and Time (UnitTest.xml)
12.	Last known information – Information of last ran Unit Test
13.	Overall statistics – Information of Passed, failed, skipped and Aborted counts for Test-Cases and Asserts
14.	Status of Unit Test – Displays status of Unit Test  
Green: Ready to Run  
Yellow: Unit Test is running  
Red: Communication Error

### Single UIT

![](./Logical/Document/ReadMe/UITSingle.png)

1.	GroupUIT – When user would like to run Configured Test Items one by one in sequence
2.	SingleUIT – When user would like to run selected test from Available Test Items
3.	Available Test Items – List of available Unit test displayed after pressing refresh(5)
4.	Double click on Unit Tests to perform unit test
5.	Refresh list of Available Test Items
6.	Unchecked – Append Date and Time to report file (UnitTest_2025_10_02_17_06_11.xml)  
Checked – Report file without Date and Time (UnitTest.xml)
7.	Last known information – Information of last ran Unit Test
8.	Overall statistics – Information of Passed, failed, skipped and Aborted counts for Test-Cased and Asserts.
9.	Status of Unit Test – Displays status of Unit Test  
Green: Ready to Run  
Yellow: Unit Test is running  
Red: Communication Error

### Header

![](./Logical/Document/ReadMe/UITHeader.png)

1.	Name of running test
2.	Running test case number
3.	Current Run-Time of Unit test
4.	Count of Failed Asserts
5.	Count of Passed Asserts
6.	Current Date and Time

### Last Unit test information

| Image                                                       | Description                         |
| ----------------------------------------------------------- | ----------------------------------- |
| ![](./Logical/Document/ReadMe/LastResultUnknown.png)        | No last information of test status  |
| ![](./Logical/Document/ReadMe/LastResultInProgress.png)     | UnitTest is in progress             |
| ![](./Logical/Document/ReadMe/LastResultSuccess.png)        | UnitTest passed successfully        |
| ![](./Logical/Document/ReadMe/LastResultFail.png)           | UnitTest failed                     |
| ![](./Logical/Document/ReadMe/LastResultAborted.png)        | UnitTest aborted                    |
| ![](./Logical/Document/ReadMe/LastResultExecutionError.png) | UnitTest execution error            |
| ![](./Logical/Document/ReadMe/LastResultTimeOut.png)        | UnitTest TimeOut occurred           |
| ![](./Logical/Document/ReadMe/LastResultNotFound.png)       | UnitTest not found                  |
| ![](./Logical/Document/ReadMe/LastResultUserAborted.png)    | User aborted UnitTest               |

<a id="UsingBnRUnitTest"></a>
## Using B&R UnitTest
[Link to Table of Content](#TableOfContent)

![](./Logical/Document/ReadMe/BuRUnitTest.png)

Read B&R Automation Help for more information for this.