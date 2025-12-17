
ACTION actLastSelectedTestSuiteCount: 
    WebUnitTest.Status.Test.Last.RunTimeInSec := UDINT_TO_REAL(WebUnitTest.Status.Test.Last.RunTimeInMs)/1000.0;
    adrString := ADR(WebUnitTest.Status.Test.Last.RunTimeInStr);
    TimeInMsToString := WebUnitTest.Status.Test.Last.RunTimeInMs;
    actTestDurationToString;

    IF (WebUnitTest.Status.Test.Last.Assert.Count.Total <> 0) THEN
        WebUnitTest.Status.Test.Last.Assert.Percent.Aborted := 100.0 * UDINT_TO_REAL(WebUnitTest.Status.Test.Last.Assert.Count.Aborted) / UDINT_TO_REAL(WebUnitTest.Status.Test.Last.Assert.Count.Total);
        WebUnitTest.Status.Test.Last.Assert.Percent.Failed := 100.0 * UDINT_TO_REAL(WebUnitTest.Status.Test.Last.Assert.Count.Failed) / UDINT_TO_REAL(WebUnitTest.Status.Test.Last.Assert.Count.Total);
        WebUnitTest.Status.Test.Last.Assert.Percent.Passed := 100.0 * UDINT_TO_REAL(WebUnitTest.Status.Test.Last.Assert.Count.Passed) / UDINT_TO_REAL(WebUnitTest.Status.Test.Last.Assert.Count.Total);
        WebUnitTest.Status.Test.Last.Assert.Percent.Total := 100.0;

        WebUnitTest.Status.Test.Last.Assert.Scale.Passed := WebUnitTest.Status.Test.Last.Assert.Percent.Passed;
        WebUnitTest.Status.Test.Last.Assert.Scale.Failed := WebUnitTest.Status.Test.Last.Assert.Percent.Passed +
                                                            WebUnitTest.Status.Test.Last.Assert.Percent.Failed;
        WebUnitTest.Status.Test.Last.Assert.Scale.Aborted := WebUnitTest.Status.Test.Last.Assert.Percent.Passed +
                                                             WebUnitTest.Status.Test.Last.Assert.Percent.Failed +
                                                             WebUnitTest.Status.Test.Last.Assert.Percent.Aborted;
        WebUnitTest.Status.Test.Last.Assert.Scale.Total := 100.0;
    ELSE
        WebUnitTest.Status.Test.Last.Assert.Percent.Aborted := 0.0;
        WebUnitTest.Status.Test.Last.Assert.Percent.Failed := 0.0;
        WebUnitTest.Status.Test.Last.Assert.Percent.Passed := 0.0;
        WebUnitTest.Status.Test.Last.Assert.Percent.Total := 0.0;

        WebUnitTest.Status.Test.Last.Assert.Scale.Aborted := 0.0;
        WebUnitTest.Status.Test.Last.Assert.Scale.Failed := 0.0;
        WebUnitTest.Status.Test.Last.Assert.Scale.Passed := 0.0;
        WebUnitTest.Status.Test.Last.Assert.Scale.Total := 0.0;
    END_IF

    IF (WebUnitTest.Status.Test.Last.TestCase.Count.Total <> 0) THEN
        WebUnitTest.Status.Test.Last.TestCase.Percent.Aborted := 100.0 * UDINT_TO_REAL(WebUnitTest.Status.Test.Last.TestCase.Count.Aborted) / UDINT_TO_REAL(WebUnitTest.Status.Test.Last.TestCase.Count.Total);
        WebUnitTest.Status.Test.Last.TestCase.Percent.Failed := 100.0 * UDINT_TO_REAL(WebUnitTest.Status.Test.Last.TestCase.Count.Failed) / UDINT_TO_REAL(WebUnitTest.Status.Test.Last.TestCase.Count.Total);
        WebUnitTest.Status.Test.Last.TestCase.Percent.Passed := 100.0 * UDINT_TO_REAL(WebUnitTest.Status.Test.Last.TestCase.Count.Passed) / UDINT_TO_REAL(WebUnitTest.Status.Test.Last.TestCase.Count.Total);
        WebUnitTest.Status.Test.Last.TestCase.Percent.Skipped := 100.0 * UDINT_TO_REAL(WebUnitTest.Status.Test.Last.TestCase.Count.Skipped) / UDINT_TO_REAL(WebUnitTest.Status.Test.Last.TestCase.Count.Total);
        WebUnitTest.Status.Test.Last.TestCase.Percent.Total := 100.0;

        WebUnitTest.Status.Test.Last.TestCase.Scale.Passed := WebUnitTest.Status.Test.Last.TestCase.Percent.Passed;
        WebUnitTest.Status.Test.Last.TestCase.Scale.Failed := WebUnitTest.Status.Test.Last.TestCase.Percent.Passed +
                                                              WebUnitTest.Status.Test.Last.TestCase.Percent.Failed;
        WebUnitTest.Status.Test.Last.TestCase.Scale.Aborted := WebUnitTest.Status.Test.Last.TestCase.Percent.Passed +
                                                               WebUnitTest.Status.Test.Last.TestCase.Percent.Failed +
                                                               WebUnitTest.Status.Test.Last.TestCase.Percent.Aborted;
        WebUnitTest.Status.Test.Last.TestCase.Scale.Skipped := WebUnitTest.Status.Test.Last.TestCase.Percent.Passed +
                                                               WebUnitTest.Status.Test.Last.TestCase.Percent.Failed +
                                                               WebUnitTest.Status.Test.Last.TestCase.Percent.Aborted +
                                                               WebUnitTest.Status.Test.Last.TestCase.Percent.Skipped;
        WebUnitTest.Status.Test.Last.TestCase.Scale.Total := 100.0;
    ELSE
        WebUnitTest.Status.Test.Last.TestCase.Percent.Aborted := 0.0;
        WebUnitTest.Status.Test.Last.TestCase.Percent.Failed := 0.0;
        WebUnitTest.Status.Test.Last.TestCase.Percent.Passed := 0.0;
        WebUnitTest.Status.Test.Last.TestCase.Percent.Total := 0.0;

        WebUnitTest.Status.Test.Last.TestCase.Scale.Aborted := 0.0;
        WebUnitTest.Status.Test.Last.TestCase.Scale.Failed := 0.0;
        WebUnitTest.Status.Test.Last.TestCase.Scale.Passed := 0.0;
        WebUnitTest.Status.Test.Last.TestCase.Scale.Total := 0.0;
    END_IF

END_ACTION

ACTION actLastConfiguredTestSuiteCount:

    WebUnitTest.Status.Test.Cfg.TestCase.Count.Aborted := WebUnitTest.Status.Test.Cfg.TestCase.Count.Aborted + 
                                                          WebUnitTest.Status.Test.Last.TestCase.Count.Aborted;
    WebUnitTest.Status.Test.Cfg.TestCase.Count.Failed := WebUnitTest.Status.Test.Cfg.TestCase.Count.Failed + 
                                                         WebUnitTest.Status.Test.Last.TestCase.Count.Failed;
    WebUnitTest.Status.Test.Cfg.TestCase.Count.Passed := WebUnitTest.Status.Test.Cfg.TestCase.Count.Passed + 
                                                         WebUnitTest.Status.Test.Last.TestCase.Count.Passed;
    WebUnitTest.Status.Test.Cfg.TestCase.Count.Skipped := WebUnitTest.Status.Test.Cfg.TestCase.Count.Skipped + 
                                                          WebUnitTest.Status.Test.Last.TestCase.Count.Skipped;
    WebUnitTest.Status.Test.Cfg.TestCase.Count.Total := WebUnitTest.Status.Test.Cfg.TestCase.Count.Total + 
                                                        WebUnitTest.Status.Test.Last.TestCase.Count.Total;
    WebUnitTest.Status.Test.Cfg.Assert.Count.Aborted := WebUnitTest.Status.Test.Cfg.Assert.Count.Aborted + 
                                                        WebUnitTest.Status.Test.Last.Assert.Count.Aborted;
    WebUnitTest.Status.Test.Cfg.Assert.Count.Failed := WebUnitTest.Status.Test.Cfg.Assert.Count.Failed + 
                                                       WebUnitTest.Status.Test.Last.Assert.Count.Failed;
    WebUnitTest.Status.Test.Cfg.Assert.Count.Passed := WebUnitTest.Status.Test.Cfg.Assert.Count.Passed + 
                                                       WebUnitTest.Status.Test.Last.Assert.Count.Passed;
    WebUnitTest.Status.Test.Cfg.Assert.Count.Total := WebUnitTest.Status.Test.Cfg.Assert.Count.Total + 
                                                      WebUnitTest.Status.Test.Last.Assert.Count.Total;

    WebUnitTest.Status.Test.Cfg.RunTimeInMs := WebUnitTest.Status.Test.Cfg.RunTimeInMs +
                                               WebUnitTest.Status.Test.Last.RunTimeInMs;
    WebUnitTest.Status.Test.Cfg.RunTimeInSec := UDINT_TO_REAL(WebUnitTest.Status.Test.Cfg.RunTimeInMs)/1000.0;

    adrString := ADR(WebUnitTest.Status.Test.Cfg.RunTimeInStr);
    TimeInMsToString := WebUnitTest.Status.Test.Cfg.RunTimeInMs;
    actTestDurationToString;

    IF (WebUnitTest.Status.Test.Cfg.Assert.Count.Total <> 0) THEN
        WebUnitTest.Status.Test.Cfg.Assert.Percent.Aborted := 100.0 * UDINT_TO_REAL(WebUnitTest.Status.Test.Cfg.Assert.Count.Aborted) / UDINT_TO_REAL(WebUnitTest.Status.Test.Cfg.Assert.Count.Total);
        WebUnitTest.Status.Test.Cfg.Assert.Percent.Failed := 100.0 * UDINT_TO_REAL(WebUnitTest.Status.Test.Cfg.Assert.Count.Failed) / UDINT_TO_REAL(WebUnitTest.Status.Test.Cfg.Assert.Count.Total);
        WebUnitTest.Status.Test.Cfg.Assert.Percent.Passed := 100.0 * UDINT_TO_REAL(WebUnitTest.Status.Test.Cfg.Assert.Count.Passed) / UDINT_TO_REAL(WebUnitTest.Status.Test.Cfg.Assert.Count.Total);
        WebUnitTest.Status.Test.Cfg.Assert.Percent.Total := 100.0;

        WebUnitTest.Status.Test.Cfg.Assert.Scale.Passed := WebUnitTest.Status.Test.Cfg.Assert.Percent.Passed;
        WebUnitTest.Status.Test.Cfg.Assert.Scale.Failed := WebUnitTest.Status.Test.Cfg.Assert.Percent.Passed +
                                                           WebUnitTest.Status.Test.Cfg.Assert.Percent.Failed;
        WebUnitTest.Status.Test.Cfg.Assert.Scale.Aborted := WebUnitTest.Status.Test.Cfg.Assert.Percent.Passed +
                                                            WebUnitTest.Status.Test.Cfg.Assert.Percent.Failed +
                                                            WebUnitTest.Status.Test.Cfg.Assert.Percent.Aborted;
        WebUnitTest.Status.Test.Cfg.Assert.Scale.Total := 100.0;
    ELSE
        WebUnitTest.Status.Test.Cfg.Assert.Percent.Aborted := 0.0;
        WebUnitTest.Status.Test.Cfg.Assert.Percent.Failed := 0.0;
        WebUnitTest.Status.Test.Cfg.Assert.Percent.Passed := 0.0;
        WebUnitTest.Status.Test.Cfg.Assert.Percent.Total := 0.0;

        WebUnitTest.Status.Test.Cfg.Assert.Scale.Aborted := 0.0;
        WebUnitTest.Status.Test.Cfg.Assert.Scale.Failed := 0.0;
        WebUnitTest.Status.Test.Cfg.Assert.Scale.Passed := 0.0;
        WebUnitTest.Status.Test.Cfg.Assert.Scale.Total := 0.0;
    END_IF

    IF (WebUnitTest.Status.Test.Cfg.TestCase.Count.Total <> 0) THEN
        WebUnitTest.Status.Test.Cfg.TestCase.Percent.Aborted := 100.0 * UDINT_TO_REAL(WebUnitTest.Status.Test.Cfg.TestCase.Count.Aborted) / UDINT_TO_REAL(WebUnitTest.Status.Test.Cfg.TestCase.Count.Total);
        WebUnitTest.Status.Test.Cfg.TestCase.Percent.Failed := 100.0 * UDINT_TO_REAL(WebUnitTest.Status.Test.Cfg.TestCase.Count.Failed) / UDINT_TO_REAL(WebUnitTest.Status.Test.Cfg.TestCase.Count.Total);
        WebUnitTest.Status.Test.Cfg.TestCase.Percent.Passed := 100.0 * UDINT_TO_REAL(WebUnitTest.Status.Test.Cfg.TestCase.Count.Passed) / UDINT_TO_REAL(WebUnitTest.Status.Test.Cfg.TestCase.Count.Total);
        WebUnitTest.Status.Test.Cfg.TestCase.Percent.Skipped := 100.0 * UDINT_TO_REAL(WebUnitTest.Status.Test.Cfg.TestCase.Count.Skipped) / UDINT_TO_REAL(WebUnitTest.Status.Test.Cfg.TestCase.Count.Total);
        WebUnitTest.Status.Test.Cfg.TestCase.Percent.Total := 100.0;

        WebUnitTest.Status.Test.Cfg.TestCase.Scale.Passed := WebUnitTest.Status.Test.Cfg.TestCase.Percent.Passed;
        WebUnitTest.Status.Test.Cfg.TestCase.Scale.Failed := WebUnitTest.Status.Test.Cfg.TestCase.Percent.Passed +
                                                             WebUnitTest.Status.Test.Cfg.TestCase.Percent.Failed;
        WebUnitTest.Status.Test.Cfg.TestCase.Scale.Aborted := WebUnitTest.Status.Test.Cfg.TestCase.Percent.Passed +
                                                              WebUnitTest.Status.Test.Cfg.TestCase.Percent.Failed +
                                                              WebUnitTest.Status.Test.Cfg.TestCase.Percent.Aborted;
        WebUnitTest.Status.Test.Cfg.TestCase.Scale.Skipped := WebUnitTest.Status.Test.Cfg.TestCase.Percent.Passed +
                                                              WebUnitTest.Status.Test.Cfg.TestCase.Percent.Failed +
                                                              WebUnitTest.Status.Test.Cfg.TestCase.Percent.Aborted +
                                                              WebUnitTest.Status.Test.Cfg.TestCase.Percent.Skipped;
        WebUnitTest.Status.Test.Cfg.TestCase.Scale.Total := 100.0;
    ELSE
        WebUnitTest.Status.Test.Cfg.TestCase.Percent.Aborted := 0.0;
        WebUnitTest.Status.Test.Cfg.TestCase.Percent.Failed := 0.0;
        WebUnitTest.Status.Test.Cfg.TestCase.Percent.Passed := 0.0;
        WebUnitTest.Status.Test.Cfg.TestCase.Percent.Total := 0.0;

        WebUnitTest.Status.Test.Cfg.TestCase.Scale.Aborted := 0.0;
        WebUnitTest.Status.Test.Cfg.TestCase.Scale.Failed := 0.0;
        WebUnitTest.Status.Test.Cfg.TestCase.Scale.Passed := 0.0;
        WebUnitTest.Status.Test.Cfg.TestCase.Scale.Total := 0.0;
    END_IF
    
END_ACTION

ACTION actLastConfiguredItemsCount:
    WebUnitTest.Status.Test.Cfg.TestItems.Count.Total := WebUnitTest.Status.Test.Cfg.TestItems.Count.Aborted + 
                                                         WebUnitTest.Status.Test.Cfg.TestItems.Count.Failed + 
                                                         WebUnitTest.Status.Test.Cfg.TestItems.Count.Passed;

    WebUnitTest.Status.Test.Cfg.TestItems.Percent.Aborted := 100.0 * UDINT_TO_REAL(WebUnitTest.Status.Test.Cfg.TestItems.Count.Aborted) / UDINT_TO_REAL(WebUnitTest.Status.Test.Cfg.TotalItemCnt);
    WebUnitTest.Status.Test.Cfg.TestItems.Percent.Failed := 100.0 * UDINT_TO_REAL(WebUnitTest.Status.Test.Cfg.TestItems.Count.Failed) / UDINT_TO_REAL(WebUnitTest.Status.Test.Cfg.TotalItemCnt);
    WebUnitTest.Status.Test.Cfg.TestItems.Percent.Passed := 100.0 * UDINT_TO_REAL(WebUnitTest.Status.Test.Cfg.TestItems.Count.Passed) / UDINT_TO_REAL(WebUnitTest.Status.Test.Cfg.TotalItemCnt);
    WebUnitTest.Status.Test.Cfg.TestItems.Percent.Total := 100.0;

    WebUnitTest.Status.Test.Cfg.TestItems.Scale.Passed := WebUnitTest.Status.Test.Cfg.TestItems.Percent.Passed;
    WebUnitTest.Status.Test.Cfg.TestItems.Scale.Failed := WebUnitTest.Status.Test.Cfg.TestItems.Percent.Passed +
                                                          WebUnitTest.Status.Test.Cfg.TestItems.Percent.Failed;
    WebUnitTest.Status.Test.Cfg.TestItems.Scale.Aborted := WebUnitTest.Status.Test.Cfg.TestItems.Percent.Passed +
                                                           WebUnitTest.Status.Test.Cfg.TestItems.Percent.Failed +
                                                           WebUnitTest.Status.Test.Cfg.TestItems.Percent.Aborted;
    WebUnitTest.Status.Test.Cfg.TestItems.Scale.Total := 100.0;
END_ACTION

ACTION actLastTestSuiteErrorCount:
    AssignTestSuiteStatus := testSUITE_EXECUTION_ERROR;
    actAssignLastTestStatus;
    IF (WebUnitTest.Status.ProcessState = unitTEST_PROCESS_CFG_ACTIVE) THEN
        WebUnitTest.Status.List.Configured[CfgTestIndex].Status := testSUITE_EXECUTION_ERROR;
        WebUnitTest.Status.Test.Cfg.TestItems.Count.Aborted := WebUnitTest.Status.Test.Cfg.TestItems.Count.Aborted + 1;
        actLastConfiguredTestSuiteCount;
        actLastConfiguredItemsCount;
    ELSE
        WebUnitTest.Status.Bits.Active := FALSE;
        WebUnitTest.Status.Bits.Error := TRUE;
    END_IF
END_ACTION

ACTION actLastTestSuiteTimeOutCount:
    actLastTestSuiteRunTime;
    AssignTestSuiteStatus := testSUITE_TIME_OUT;
    actAssignLastTestStatus;
    IF (WebUnitTest.Status.ProcessState = unitTEST_PROCESS_CFG_ACTIVE) THEN
        WebUnitTest.Status.List.Configured[CfgTestIndex].Status := testSUITE_TIME_OUT;
        WebUnitTest.Status.Test.Cfg.TestItems.Count.Aborted := WebUnitTest.Status.Test.Cfg.TestItems.Count.Aborted + 1;
        actLastConfiguredTestSuiteCount;
        actLastConfiguredItemsCount;
    ELSE
        WebUnitTest.Status.Bits.Active := FALSE;
        WebUnitTest.Status.Bits.Aborted := TRUE;
    END_IF
END_ACTION

ACTION actLastTestSuiteNotFoundCount:
    AssignTestSuiteStatus := testSUITE_NOT_FOUND;
    actAssignLastTestStatus;
    IF (WebUnitTest.Status.ProcessState = unitTEST_PROCESS_CFG_ACTIVE) THEN
        WebUnitTest.Status.List.Configured[CfgTestIndex].Status := testSUITE_NOT_FOUND;
        WebUnitTest.Status.Test.Cfg.TestItems.Count.Aborted := WebUnitTest.Status.Test.Cfg.TestItems.Count.Aborted + 1;
        actLastConfiguredTestSuiteCount;
        actLastConfiguredItemsCount;
    ELSE
        WebUnitTest.Status.Bits.Active := FALSE;
        WebUnitTest.Status.Bits.Error := TRUE;
    END_IF
END_ACTION

ACTION actLastTestSuiteUserAbort:
    AssignTestSuiteStatus := testSUITE_USER_ABORTED;
    actAssignLastTestStatus;
    IF (WebUnitTest.Status.ProcessState = unitTEST_PROCESS_CFG_ACTIVE) THEN
        WebUnitTest.Status.List.Configured[CfgTestIndex].Status := testSUITE_USER_ABORTED;
        actLastConfiguredTestSuiteCount;
        actLastConfiguredItemsCount;
    ELSE
        WebUnitTest.Status.Bits.Active := FALSE;
        WebUnitTest.Status.Bits.Aborted := TRUE;
    END_IF
END_ACTION

ACTION actTestDurationToString:
    RunTimeInMs := UDINT_TO_UINT(TimeInMsToString MOD 1000);
    RunTimeInSec := UDINT_TO_USINT(((TimeInMsToString - RunTimeInMs) MOD 60000) / 1000);
    RunTimeInMin := UDINT_TO_USINT(((TimeInMsToString - RunTimeInSec*1000 - RunTimeInMs) MOD 3600000) / 60000);
    RunTimeInHr := UDINT_TO_UINT((TimeInMsToString - RunTimeInMin*60000 - RunTimeInSec*1000 - RunTimeInMs)/ 3600000);
    
    nextStrCatAdr := brsstrcpy(adrString, ADR(''));
    IF (RunTimeInHr <> 0) THEN
        brsitoa(RunTimeInHr, ADR(tempIntToString));
        nextStrCatAdr := brsstrcat(nextStrCatAdr, ADR(tempIntToString));
        nextStrCatAdr := brsstrcat(nextStrCatAdr, ADR('hr'));
    END_IF

    IF (RunTimeInMin <> 0) THEN
        brsitoa(RunTimeInMin, ADR(tempIntToString));
        nextStrCatAdr := brsstrcat(nextStrCatAdr, ADR(tempIntToString));
        nextStrCatAdr := brsstrcat(nextStrCatAdr, ADR('min'));
    END_IF

    brsitoa(RunTimeInSec, ADR(tempIntToString));
    nextStrCatAdr := brsstrcat(nextStrCatAdr, ADR(tempIntToString));
    nextStrCatAdr := brsstrcat(nextStrCatAdr, ADR('.'));
    brsitoa(RunTimeInMs, ADR(tempIntToString));
    nextStrCatAdr := brsstrcat(nextStrCatAdr, ADR(tempIntToString));
    nextStrCatAdr := brsstrcat(nextStrCatAdr, ADR('sec'));
END_ACTION

ACTION actGenerateFileName:
    adrString := ADR(FileName);
    nextStrCatAdr := brsstrcat(adrString,ADR(''));
    IF (SuffixDateTime = TRUE) THEN
        //YEAR
        nextStrCatAdr := brsstrcat(adrString,ADR('_'));
        brsitoa(StartingTimeDTStructure.year, ADR(tempIntToString));
        nextStrCatAdr := brsstrcat(nextStrCatAdr, ADR(tempIntToString));

        //MONTH
        nextStrCatAdr := brsstrcat(nextStrCatAdr, ADR('_'));
        brsitoa(StartingTimeDTStructure.month, ADR(tempIntToString));
        IF (StartingTimeDTStructure.month < 10) THEN
            nextStrCatAdr := brsstrcat(nextStrCatAdr, ADR('0'));
        END_IF
        nextStrCatAdr := brsstrcat(nextStrCatAdr, ADR(tempIntToString));

        //DAY
        nextStrCatAdr := brsstrcat(nextStrCatAdr, ADR('_'));
        brsitoa(StartingTimeDTStructure.day, ADR(tempIntToString));
        IF (StartingTimeDTStructure.day < 10) THEN
            nextStrCatAdr := brsstrcat(nextStrCatAdr, ADR('0'));
        END_IF
        nextStrCatAdr := brsstrcat(nextStrCatAdr, ADR(tempIntToString));

        //HOUR
        nextStrCatAdr := brsstrcat(nextStrCatAdr, ADR('_'));
        brsitoa(StartingTimeDTStructure.hour, ADR(tempIntToString));
        IF (StartingTimeDTStructure.hour < 10) THEN
            nextStrCatAdr := brsstrcat(nextStrCatAdr, ADR('0'));
        END_IF
        nextStrCatAdr := brsstrcat(nextStrCatAdr, ADR(tempIntToString));

        //MINUTE
        nextStrCatAdr := brsstrcat(nextStrCatAdr, ADR('_'));
        brsitoa(StartingTimeDTStructure.minute, ADR(tempIntToString));
        IF (StartingTimeDTStructure.minute < 10) THEN
            nextStrCatAdr := brsstrcat(nextStrCatAdr, ADR('0'));
        END_IF
        nextStrCatAdr := brsstrcat(nextStrCatAdr, ADR(tempIntToString));

        //SECOND
        nextStrCatAdr := brsstrcat(nextStrCatAdr, ADR('_'));
        brsitoa(StartingTimeDTStructure.second, ADR(tempIntToString));
        IF (StartingTimeDTStructure.second < 10) THEN
            nextStrCatAdr := brsstrcat(nextStrCatAdr, ADR('0'));
        END_IF
        nextStrCatAdr := brsstrcat(nextStrCatAdr, ADR(tempIntToString));
    END_IF
    nextStrCatAdr := brsstrcat(nextStrCatAdr, ADR('.xml'));
END_ACTION

ACTION actTestDecideToContinueConfigAndSelected:
    IF (WebUnitTest.Status.ProcessState = unitTEST_PROCESS_CFG_ACTIVE) THEN
        CfgTestIndex := CfgTestIndex + 1;
        WebUnitTest.Status.Test.Cfg.LastItemCnt := CfgTestIndex;
        IF (CfgTestIndex >= WebUnitTest.Status.Test.Cfg.TotalItemCnt) THEN
            WebUnitTest.Status.Bits.Done := TRUE;
            WebUnitTest.Status.Bits.Active := FALSE;
            step := 100;
        ELSE
            step := 300;
        END_IF
    ELSE
        WebUnitTest.Status.Bits.Active := FALSE;
        WebUnitTest.Status.Bits.Done := TRUE;
        step := 100;
    END_IF
END_ACTION

ACTION actLastTestSuiteRunTime:
    TestDurationInMs := CurrentClockInMs - uiTestStartingTime;
    WebUnitTest.Status.Test.Last.RunTimeInMs := TestDurationInMs;
    WebUnitTest.Status.Test.Last.RunTimeInSec := UDINT_TO_REAL(TestDurationInMs)/1000.0;
END_ACTION

ACTION actAssignLastTestStatus:
    FOR index := 0 TO WebUnitTest.Status.List.AvailableCnt-1 DO
        IF (WebUnitTest.Status.List.Available[index].Name = TestSuiteName) THEN
            WebUnitTest.Status.List.Available[index].Status := AssignTestSuiteStatus;
            EXIT;
        END_IF
    END_FOR
END_ACTION