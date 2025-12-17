
PROGRAM _INIT
	(* Insert code here *)
      TestSuites;
END_PROGRAM

PROGRAM _CYCLIC

    CurrentClockInMs := TIME_TO_UDINT(clock_ms());

    fbhttpClient();
    WebUnitTest.Status.FubInfo.httpStatus := fbhttpClient.httpStatus;
    WebUnitTest.Status.FubInfo.httpPhase := UINT_TO_DINT(fbhttpClient.phase);
    WebUnitTest.Status.FubInfo.TcpStatus := fbhttpClient.tcpStatus;

    //Current UnitTest information with Location
    fbUtWsStatistics.Enable := TRUE;
    fbUtWsStatistics();
    WebUnitTest.Status.Test.Current.Test.Active := fbUtWsStatistics.TestActive;
    WebUnitTest.Status.Test.Current.Test.TestSuite := fbUtWsStatistics.CurrentTest;
    IF (fbUtWsStatistics.TestActive) THEN
        WebUnitTest.Status.Test.Last.Test := fbUtWsStatistics.CurrentTest;
    ELSE
        WebUnitTest.Status.Test.Last.Test := fbUtWsStatistics.LastCalledTest;
    END_IF

    //Current UnitTest information with Location
    fbUtMgrMonitor.Enable := TRUE;
    fbUtMgrMonitor();
    WebUnitTest.Status.Test.Current.Test.TestCases := fbUtMgrMonitor.Informational.TestCasesSinceActiveCounter;
    WebUnitTest.Status.Test.Current.Test.AssertPassed := fbUtMgrMonitor.Informational.PassedAssertCounter;
    WebUnitTest.Status.Test.Current.Test.AssertFailed := fbUtMgrMonitor.Informational.FailedAssertCounter;
    WebUnitTest.Status.Test.Current.Location.LineNumber := fbUtMgrMonitor.Informational.LastKnownPassedLocation.Line;
    IF (fbUtMgrMonitor.Informational.LastKnownPassedLocation.File <> 0) THEN
        brsstrcpy(ADR(WebUnitTest.Status.Test.Current.Location.File), fbUtMgrMonitor.Informational.LastKnownPassedLocation.File);
    END_IF
    IF (fbUtMgrMonitor.Informational.LastKnownPassedLocation.TestSetName <> 0) THEN
        brsstrcpy(ADR(WebUnitTest.Status.Test.Current.Location.TestSetName), fbUtMgrMonitor.Informational.LastKnownPassedLocation.TestSetName);
    END_IF
    IF (fbUtMgrMonitor.Informational.LastKnownPassedLocation.TestCaseName <> 0) THEN
        brsstrcpy(ADR(WebUnitTest.Status.Test.Current.Location.TestCaseName), fbUtMgrMonitor.Informational.LastKnownPassedLocation.TestCaseName);
    END_IF
    IF (fbUtMgrMonitor.Informational.LastKnownPassedLocation.Location <> 0) THEN
        brsstrcpy(ADR(WebUnitTest.Status.Test.Current.Location.Location), fbUtMgrMonitor.Informational.LastKnownPassedLocation.Location);
    END_IF
    
    //Connection status
    IF (fbUtWsStatistics.Active = FALSE) THEN
        WebUnitTest.Status.Connection := statusUNIT_TEST_NOT_CONNECTED;
    ELSIF (fbUtWsStatistics.TestActive = FALSE) THEN
        WebUnitTest.Status.Connection := statusUNIT_TEST_READY;
    ELSE
        WebUnitTest.Status.Connection := statusUNIT_TEST_ACTIVE;
    END_IF


    fbDTStructureGetTime.enable := TRUE;
    fbDTStructureGetTime.pDTStructure := ADR(TimeInDTStructure);
    fbDTStructureGetTime();
    
    fbTimeoutTimer();
    
    IF (WebUnitTest.Status.StepState <> unitTEST_STATE_IDLE) OR
       (step <> 100) THEN
        WebUnitTest.Cmd.CfgTest := FALSE;
        WebUnitTest.Cmd.SelTest := FALSE;
        WebUnitTest.Cmd.Refresh := FALSE;
    END_IF

    IF (WebUnitTest.Status.StepState = unitTEST_STATE_IDLE) THEN
        WebUnitTest.Cmd.Abort := FALSE;
    END_IF

    CASE step OF
    0:
        DatObjFound := FALSE;
        WebUnitTest.Status.StepState := unitTEST_STATE_INITIALIZING;
        WebUnitTest.Status.ProcessState := unitTEST_PROCESS_INITIALISING;
        fbhttpClient.enable := FALSE;
        fbDatObjInfo.enable := TRUE;
        fbDatObjInfo.pName := ADR('uiWebTest');
        fbDatObjInfo();
        IF (fbDatObjInfo.status = ERR_OK) THEN
            DatObjIdent := fbDatObjInfo.ident;
            pDatObjMemory := fbDatObjInfo.pDatObjMem;
            IF (fbDatObjInfo.len <> SIZE_UNIT_TEST_DATA) THEN
                step := 10;
            ELSE
                brsmemset(fbDatObjInfo.pDatObjMem, 0 ,fbDatObjInfo.len);
                step := 50;
            END_IF
        ELSIF (fbDatObjInfo.status = doERR_MODULNOTFOUND) THEN
            step := 30;
        ELSIF (fbDatObjInfo.status <> ERR_FUB_BUSY) THEN
            WebUnitTest.Status.FubInfo.LastStatus := fbDatObjInfo.status;
            step := 1000;
        END_IF

    10:
        fbDatObjDetach.enable := TRUE;
        fbDatObjDetach.ident := DatObjIdent;
        fbDatObjDetach();
        IF (fbDatObjDetach.status = ERR_OK) THEN
            step := 20;
        ELSIF (fbDatObjDetach.status <> ERR_FUB_BUSY) THEN
            WebUnitTest.Status.FubInfo.LastStatus := fbDatObjDetach.status;
            step := 1000;
        END_IF

    20:
        fbDatObjDelete.enable := TRUE;
        fbDatObjDelete.ident := DatObjIdent;
        fbDatObjDelete();
        IF (fbDatObjDelete.status = ERR_OK) THEN
            step := 30;
        ELSIF (fbDatObjDelete.status <> ERR_FUB_BUSY) THEN
            WebUnitTest.Status.FubInfo.LastStatus := fbDatObjDelete.status;
            step := 1000;
        END_IF

    30:
        fbDatObjCreate.enable := TRUE;
        fbDatObjCreate.grp := 0;
        fbDatObjCreate.pName := fbDatObjInfo.pName;
        fbDatObjCreate.len := SIZE_UNIT_TEST_DATA;
        fbDatObjCreate.MemType := doTEMP;
        fbDatObjCreate.Option := doNO_CS;
        fbDatObjCreate.pCpyData := 0;
        fbDatObjCreate();
        IF (fbDatObjCreate.status = ERR_OK) THEN
            DatObjIdent := fbDatObjCreate.ident;
            pDatObjMemory := fbDatObjCreate.pDatObjMem;
            step := 40;
        ELSIF (fbDatObjCreate.status <> ERR_FUB_BUSY) THEN
            WebUnitTest.Status.FubInfo.LastStatus := fbDatObjCreate.status;
            step := 1000;
        END_IF

    40:
        fbDatObjAttach.enable := TRUE;
        fbDatObjAttach.ident := DatObjIdent;
        fbDatObjAttach();
        IF (fbDatObjAttach.status = ERR_OK) THEN
            step := 50;
            DatObjFound := FALSE;
        ELSIF (fbDatObjAttach.status <> ERR_FUB_BUSY) THEN
            WebUnitTest.Status.FubInfo.LastStatus := fbDatObjAttach.status;
            step := 1000;
        END_IF

    50:
        fbhttpClient.enable := TRUE;
        fbhttpClient.send := FALSE;
        fbhttpClient.abort := FALSE;
        fbhttpClient.option := httpOPTION_HTTP_10;
        fbhttpClient.pHost := ADR('localhost');
        fbhttpClient.method := httpMETHOD_GET;
        fbhttpClient.pResponseHeader := ADR(ResponseHeader);
        fbhttpClient.pResponseData := pDatObjMemory;
        fbhttpClient.responseDataSize := SIZE_UNIT_TEST_DATA;
        fbhttpClient.pStatistics := ADR(Statistics);
        fbhttpClient.pUri := ADR(URI);
        IF (fbhttpClient.status = ERR_OK) THEN
            step := 100;
            DatObjFound := TRUE;
        ELSIF (fbhttpClient.status <> ERR_OK) AND (fbhttpClient.status <> ERR_FUB_ENABLE_FALSE) THEN
            WebUnitTest.Status.FubInfo.LastStatus := fbhttpClient.status;
            step := 1000;
        END_IF

    100:
        WebUnitTest.Status.StepState := unitTEST_STATE_IDLE;
        WebUnitTest.Status.ProcessState := unitTEST_PROCESS_IDLE;
        WebUnitTest.Status.Bits.Active := FALSE;
        fbhttpClient.send := FALSE;
        fbhttpClient.abort := FALSE;
        fbTimeoutTimer.IN := FALSE;
        IF (fbUtWsStatistics.Active AND fbUtWsStatistics.TestActive) THEN
            WebUnitTest.Status.Bits.Active := TRUE;
            WebUnitTest.Status.StepState := unitTEST_STATE_BUSY;
            step := 110;
        ELSIF (WebUnitTest.Cmd.Refresh = TRUE) THEN
            WebUnitTest.Status.StepState := unitTEST_STATE_REFRESHING;
            WebUnitTest.Status.ProcessState := unitTEST_PROCESS_REFRESHING;
            brsmemset(pDatObjMemory, 0 ,SIZE_UNIT_TEST_DATA);
            brsmemset(ADR(TestSuites), 0 ,SIZEOF(TestSuites));
            brsmemset(ADR(WebUnitTest.Status.List.Available), 0, SIZEOF(WebUnitTest.Status.List.Available));
            brsmemset(ADR(WebUnitTest.Status.List.Configured), 0, SIZEOF(WebUnitTest.Status.List.Configured));
            WebUnitTest.Status.List.AvailableCnt := 0;
            WebUnitTest.Status.List.ConfiguredCnt := 0;
            WebUnitTest.Status.Bits.Refreshed := FALSE;
            brsstrcpy(ADR(URI),ADR('WsTest/'));
            fbhttpClient.send := TRUE;
            step := 200;
        ELSIF (WebUnitTest.Cmd.CfgTest = TRUE) THEN
            brsmemset(pDatObjMemory, 0 ,SIZE_UNIT_TEST_DATA);
            WebUnitTest.Status.ProcessState := unitTEST_PROCESS_CFG_ACTIVE;
            WebUnitTest.Status.StepState := unitTEST_STATE_STARTING;
            WebUnitTest.Status.Bits.Done := FALSE;
            WebUnitTest.Status.Bits.Active := TRUE;
            WebUnitTest.Status.Bits.Aborted := FALSE;
            WebUnitTest.Status.Bits.Error := FALSE;
            SuffixDateTime := NOT WebUnitTestPar.DisableSuffixDateTime;
            fbTimeoutTimer.PT := 0;//100 * WebUnitTestPar.TimeOut;
            brsmemset(ADR(WebUnitTest.Status.Test.Cfg), 0, SIZEOF(WebUnitTest.Status.Test.Cfg));
            WebUnitTest.Status.Test.Cfg.TotalItemCnt := WebUnitTest.Status.List.ConfiguredCnt;
            CfgTestIndex := 0;
            step := 300;
        ELSIF (WebUnitTest.Cmd.SelTest = TRUE) THEN
            brsmemset(pDatObjMemory, 0 ,SIZE_UNIT_TEST_DATA);
            WebUnitTest.Status.ProcessState := unitTEST_PROCESS_ITEM_ACTIVE;
            WebUnitTest.Status.StepState := unitTEST_STATE_STARTING;
            WebUnitTest.Status.Bits.Done := FALSE;
            WebUnitTest.Status.Bits.Active := TRUE;
            WebUnitTest.Status.Bits.Aborted := FALSE;
            WebUnitTest.Status.Bits.Error := FALSE;
            SuffixDateTime := NOT WebUnitTestPar.DisableSuffixDateTime;
            fbTimeoutTimer.PT := 0;//100 * WebUnitTestPar.TimeOut;
            step := 300;
        END_IF

    110: //Unit test started from As Unit test page without logical control
        IF (fbUtWsStatistics.Active = TRUE) AND
           (fbUtWsStatistics.TestActive = FALSE) THEN
            step := 100;
        END_IF

    120:
        IF (fbhttpClient.status = ERR_OK) AND (fbhttpClient.httpStatus = httpSTATUS_IDLE) THEN
            actLastTestSuiteUserAbort;
            fbhttpClient.abort := FALSE;
            WebUnitTest.Status.Bits.Active := FALSE;
            WebUnitTest.Status.Bits.Aborted := TRUE;
            WebUnitTest.Cmd.Abort := FALSE;
            step := 100;
        END_IF

    200:
        IF (fbhttpClient.status = ERR_OK) AND
           (fbhttpClient.httpStatus = httpSTATUS_OK) AND
           (fbhttpClient.phase = httpPHASE_RECEIVED)THEN
            fbhttpClient.send := FALSE;
        	JSONerStatus := JSON_deserialize(pVarName := ADR('wsUnitTest:TestSuites'),
                                             pUserVarName := 0,
                                             pIn := pDatObjMemory,
                                             sizeIn := SIZE_UNIT_TEST_DATA);
            step := 210;
        ELSIF (fbhttpClient.status <> ERR_FUB_BUSY) AND
              (fbhttpClient.httpStatus <> 0) AND (fbhttpClient.httpStatus <> httpSTATUS_OK) AND
              (fbhttpClient.phase = httpPHASE_RECEIVED)THEN
            WebUnitTest.Status.FubInfo.LastStatus := fbhttpClient.status;
            WebUnitTest.Status.Bits.Error := TRUE;
            fbhttpClient.send := FALSE;
            step := 100;
        END_IF
        
    210:
        WebUnitTest.Status.Bits.Refreshed := TRUE;
        WebUnitTest.Cmd.Refresh := FALSE;
        FOR index := 0 TO MAX_TESTSUITES_MIN_ONE DO
            IF (TestSuites.itemList[index].device = '') THEN
                EXIT;
            ELSE
                WebUnitTest.Status.List.Available[index].Name := TestSuites.itemList[index].device;
                WebUnitTest.Status.List.Available[index].Visible := TRUE;
                WebUnitTest.Status.List.AvailableCnt := index + 1;
            END_IF
        END_FOR
        step := 100;

    300:
        IF (WebUnitTest.Cmd.Abort = TRUE) THEN
            step := 120;
        ELSIF (WebUnitTest.Status.ProcessState = unitTEST_PROCESS_CFG_ACTIVE) THEN
            brsstrcpy(ADR(TestSuiteName), ADR(WebUnitTest.Status.List.Configured[CfgTestIndex].Name));
            IF (TestSuiteName <> '') THEN
                WebUnitTest.Status.List.Configured[CfgTestIndex].Status := testSUITE_TEST_ACTIVE;
                AssignTestSuiteStatus := testSUITE_TEST_ACTIVE;
                actAssignLastTestStatus;
                brsmemset(ADR(WebUnitTest.Status.Test.Last), 0, SIZEOF(WebUnitTest.Status.Test.Last));
                brsstrcpy(ADR(URI),ADR('WsTest/'));
                brsstrcat(ADR(URI),ADR(TestSuiteName));
                brsstrcpy(ADR(FileName),ADR(TestSuiteName));
                fbhttpClient.send := TRUE;
                step := 310;
            ELSE
                WebUnitTest.Status.List.Configured[CfgTestIndex].Status := testSUITE_EXECUTION_ERROR;
                AssignTestSuiteStatus := testSUITE_EXECUTION_ERROR;
                actAssignLastTestStatus;
                CfgTestIndex := CfgTestIndex + 1;
                WebUnitTest.Status.Test.Cfg.LastItemCnt := CfgTestIndex;
                IF (CfgTestIndex >= WebUnitTest.Status.Test.Cfg.TotalItemCnt) THEN
                    WebUnitTest.Status.Bits.Done := TRUE;
                    WebUnitTest.Status.Bits.Active := FALSE;
                    step := 100;
                END_IF
            END_IF
        //Here, Single test suite is selected
        ELSIF (WebUnitTest.Par.SelItemIdx > 0) AND (WebUnitTest.Par.SelItemIdx <= MAX_TESTSUITES) THEN
            brsstrcpy(ADR(TestSuiteName), ADR(WebUnitTest.Status.List.Available[WebUnitTest.Par.SelItemIdx-1].Name));
            IF (TestSuiteName <> '') THEN
                AssignTestSuiteStatus := testSUITE_TEST_ACTIVE;
                actAssignLastTestStatus;
                brsmemset(ADR(WebUnitTest.Status.Test.Last), 0, SIZEOF(WebUnitTest.Status.Test.Last));
                brsstrcpy(ADR(URI),ADR('WsTest/'));
                brsstrcat(ADR(URI),ADR(TestSuiteName));
                brsstrcpy(ADR(FileName),ADR(TestSuiteName));
                fbhttpClient.send := TRUE;
                step := 310;
            ELSE
                WebUnitTest.Status.Bits.Done := TRUE;
                WebUnitTest.Status.Bits.Active := FALSE;
                step := 300;
            END_IF
            WebUnitTest.Par.SelItemIdx := 0;
        //Here, Single test suite is selected
        ELSIF (WebUnitTest.Par.Name <> '') THEN
            brsstrcpy(ADR(TestSuiteName), ADR(WebUnitTest.Par.Name));
            AssignTestSuiteStatus := testSUITE_TEST_ACTIVE;
            actAssignLastTestStatus;
            brsmemset(ADR(WebUnitTest.Status.Test.Last), 0, SIZEOF(WebUnitTest.Status.Test.Last));
            brsstrcpy(ADR(URI),ADR('WsTest/'));
            brsstrcat(ADR(URI),ADR(TestSuiteName));
            brsstrcpy(ADR(FileName),ADR(TestSuiteName));
            fbhttpClient.send := TRUE;
            step := 310;
        //Here, False trigger from Single test suite
        ELSE
            WebUnitTest.Status.Bits.Done := TRUE;
            WebUnitTest.Status.Bits.Active := FALSE;
            step := 300;
        END_IF

    310:
        IF (fbhttpClient.status = ERR_FUB_BUSY) AND
           (fbUtWsStatistics.Active = TRUE) AND
           (fbUtWsStatistics.TestActive = TRUE) THEN
            StartingTimeDTStructure := TimeInDTStructure;
            uiTestStartingTime := CurrentClockInMs;
            WebUnitTest.Status.StepState := unitTEST_STATE_IN_PROGRESS;
            TimeOutEnable := TRUE;
            IF (fbTimeoutTimer.PT = 0) THEN
                TimeOutEnable := FALSE;
            ELSE
                fbTimeoutTimer.IN := TRUE;
            END_IF
            step := 320;
        ELSIF (fbhttpClient.status = ERR_OK) AND (fbhttpClient.httpStatus <> httpSTATUS_NOT_FOUND) THEN
            WebUnitTest.Status.FubInfo.LastStatus := fbhttpClient.status;
            actLastTestSuiteNotFoundCount;
            actTestDecideToContinueConfigAndSelected;
        ELSIF (fbhttpClient.status <> ERR_FUB_BUSY) AND
              (fbhttpClient.httpStatus <> 0) AND (fbhttpClient.httpStatus <> httpSTATUS_OK) AND
              (fbhttpClient.phase = httpPHASE_RECEIVED)THEN
            WebUnitTest.Status.FubInfo.LastStatus := fbhttpClient.status;
            actLastTestSuiteErrorCount;
            actTestDecideToContinueConfigAndSelected;
        END_IF

    320:
        IF (fbhttpClient.status = ERR_FUB_BUSY) AND
           (WebUnitTest.Cmd.Abort = TRUE) THEN
            fbhttpClient.send := FALSE;
            fbhttpClient.abort := TRUE;
            step := 120;
        ELSIF (fbhttpClient.status = ERR_FUB_BUSY) AND
              (fbTimeoutTimer.Q = TRUE) AND (TimeOutEnable = TRUE) THEN
            fbhttpClient.send := FALSE;
            fbhttpClient.abort := TRUE;
            fbTimeoutTimer.IN := FALSE;
            step := 120;
        ELSIF (fbhttpClient.status = ERR_OK) AND (fbhttpClient.httpStatus = httpSTATUS_OK) AND
              (fbUtWsStatistics.Active = TRUE) AND
              (fbUtWsStatistics.TestActive = FALSE) THEN
           
            IF (WebUnitTest.Status.StepState <> unitTEST_STATE_RECEIVING_REPORT) AND
               (WebUnitTest.Status.StepState <> unitTEST_STATE_SAVING_REPORT) THEN
                actLastTestSuiteRunTime;
            END_IF

            fbTimeoutTimer.IN := FALSE;
            fbhttpClient.send := FALSE;
            ReportLength := fbhttpClient.responseDataLen;
            WebUnitTest.Status.StepState := unitTEST_STATE_SAVING_REPORT;

            actGenerateFileName;

            //Write XSL file here.
            adrString := ADR(WriteStyleXsl);
            nextStrCatAdr := brsstrcpy(adrString, ADR('<?xml-stylesheet type="text/xsl" href="style.xsl"?>$n'));
            StyleXslStrLen := nextStrCatAdr - adrString;

            //creating space for WriteStyleXsl after below string in XML file
            //<?xml version="1.0" encoding="utf-8" ?>
            brsmemmove(pDatObjMemory + 40 + StyleXslStrLen, pDatObjMemory + 40, ReportLength - 40); 
            brsmemcpy(pDatObjMemory + 40, adrString, StyleXslStrLen);
            ReportLength := ReportLength + StyleXslStrLen;

            //write time duration also here
            adrString := ADR(WriteTestDuration);
            nextStrCatAdr := brsstrcpy(adrString,ADR('<property name="TestTimeDuration" value="'));
            brsitoa(TestDurationInMs,ADR(tempIntToString));
            nextStrCatAdr := brsstrcat(nextStrCatAdr,ADR(tempIntToString));
            nextStrCatAdr := brsstrcat(nextStrCatAdr,ADR('" />'));
            TestDurationStrLen := nextStrCatAdr - adrString;

            brsmemmove(pDatObjMemory + ReportLength - 41 + TestDurationStrLen, pDatObjMemory + ReportLength - 41, TestDurationStrLen);
            brsmemcpy(pDatObjMemory + ReportLength - 41, adrString, TestDurationStrLen);            
            ReportLength := ReportLength + TestDurationStrLen;

            step := 400;
        ELSIF (fbhttpClient.status = ERR_OK) AND (fbhttpClient.httpStatus <> httpSTATUS_NOT_FOUND) THEN
            WebUnitTest.Status.FubInfo.LastStatus := fbhttpClient.status;
            actLastTestSuiteNotFoundCount;
            actTestDecideToContinueConfigAndSelected;
        ELSIF ((fbhttpClient.status = ERR_OK) AND (fbhttpClient.httpStatus <> httpSTATUS_OK)) OR
              ((fbhttpClient.status <> ERR_OK) AND (fbhttpClient.status <> ERR_FUB_BUSY)) THEN
            WebUnitTest.Status.FubInfo.LastStatus := fbhttpClient.status;
            actLastTestSuiteErrorCount;
            actTestDecideToContinueConfigAndSelected;
        ELSIF (fbhttpClient.status <> ERR_FUB_BUSY) AND
              (fbhttpClient.httpStatus <> httpSTATUS_IDLE) AND (fbhttpClient.httpStatus <> httpSTATUS_OK) AND
              (fbhttpClient.phase = httpPHASE_RECEIVED)THEN
            WebUnitTest.Status.FubInfo.LastStatus := fbhttpClient.status;
            actLastTestSuiteErrorCount;
            actTestDecideToContinueConfigAndSelected;
        ELSIF (WebUnitTest.Status.StepState <> unitTEST_STATE_RECEIVING_REPORT) AND
              (fbUtWsStatistics.Active = TRUE) AND
              (fbUtWsStatistics.TestActive = FALSE) THEN
            actLastTestSuiteRunTime;
            WebUnitTest.Status.StepState := unitTEST_STATE_RECEIVING_REPORT;
        END_IF

    350:
        IF (fbhttpClient.status = ERR_OK) AND (fbhttpClient.httpStatus = httpSTATUS_IDLE) THEN
            fbhttpClient.abort := FALSE;
            actLastTestSuiteTimeOutCount;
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
                WebUnitTest.Status.Bits.Aborted := TRUE;
                WebUnitTest.Cmd.Abort := FALSE;
                step := 100;
            END_IF
        END_IF

    400:
        fbXmlCreateMemoryReader.enable := TRUE;
        fbXmlCreateMemoryReader.pXmlMemory := pDatObjMemory;
        fbXmlCreateMemoryReader.memorySize := ReportLength;
        fbXmlCreateMemoryReader();

        fbXmlReadNextNode.pName := ADR(ElementName);
        fbXmlReadNextNode.nameSize := SIZEOF(ElementName);
        fbXmlReadNextNode.pValue := ADR(ElementValue);
        fbXmlReadNextNode.valueSize := SIZEOF(ElementValue);

        fbXmlReadAttributeNr.pName := ADR(AttributeName);
        fbXmlReadAttributeNr.nameSize := SIZEOF(AttributeName);
        fbXmlReadAttributeNr.pValue := ADR(AttributeValue);
        fbXmlReadAttributeNr.valueSize := SIZEOF((AttributeValue));

        IF (fbXmlCreateMemoryReader.status = ERR_OK) THEN
            xmlIdent := fbXmlCreateMemoryReader.ident;
            fbXmlReadNextNode.skipSubtree := FALSE;
            TestSuiteFoundOnce := FALSE;
            step := 410;
        ELSE
            WebUnitTest.Status.FubInfo.LastStatus := fbXmlCreateMemoryReader.status;
            step := 500;
        END_IF

    410:
        fbXmlReadNextNode.enable := TRUE;
        fbXmlReadNextNode.ident := xmlIdent;
        fbXmlReadNextNode.forceRead := FALSE;
        fbXmlReadNextNode();
        IF (fbXmlReadNextNode.status = ERR_OK) THEN
            IF (ElementName = 'testsuite' ) THEN
                IF (TestSuiteFoundOnce = TRUE) THEN
                    fbXmlReadNextNode.skipSubtree := TRUE;
                END_IF
                TestSuiteFoundOnce := TRUE;
            ELSIF (ElementName = 'properties' ) THEN
                fbXmlReadNextNode.skipSubtree := FALSE;
            ELSIF (ElementName = 'property' ) THEN
                fbXmlReadNextNode.skipSubtree := TRUE;
                step := 420;
            END_IF
        ELSE
            WebUnitTest.Status.FubInfo.LastStatus := fbXmlReadNextNode.status;
            step := 440;
        END_IF

    420:
        fbXmlReadAttributeNr.enable := TRUE;
        fbXmlReadAttributeNr.ident := xmlIdent;
        fbXmlReadAttributeNr.index := 0;
        fbXmlReadAttributeNr();
        IF (fbXmlReadAttributeNr.status = ERR_OK) THEN
            IF (AttributeValue = 'TotalTestcases') THEN
                LastTestSuiteInfo := 0;
                step := 430;
            ELSIF (AttributeValue = 'SuccessfullTestcases') THEN
                LastTestSuiteInfo := 1;
                step := 430;
            ELSIF (AttributeValue = 'SkippedTestcases') THEN
                LastTestSuiteInfo := 2;
                step := 430;
            ELSIF (AttributeValue = 'TotalAsserts') THEN
                LastTestSuiteInfo := 3;
                step := 430;
            ELSIF (AttributeValue = 'TotalAssertsFailures') THEN
                LastTestSuiteInfo := 4;
                step := 430;
            ELSIF (AttributeValue = 'TotalAssertsPassed') THEN
                LastTestSuiteInfo := 5;
                step := 430;
            ELSIF (AttributeValue = 'TotalAborted') THEN
                LastTestSuiteInfo := 6;
                step := 430;
            ELSE
                step := 410;
            END_IF
        ELSE
            WebUnitTest.Status.FubInfo.LastStatus := fbXmlReadAttributeNr.status;
            step := 440;
        END_IF

    430:
        fbXmlReadAttributeNr.enable := TRUE;
        fbXmlReadAttributeNr.ident := xmlIdent;
        fbXmlReadAttributeNr.index := 1;
        fbXmlReadAttributeNr();
        IF (fbXmlReadAttributeNr.status = ERR_OK) THEN
            CASE LastTestSuiteInfo OF
                0:  WebUnitTest.Status.Test.Last.TestCase.Count.Total := brsatoi(fbXmlReadAttributeNr.pValue);
                    step := 410;
                1:  WebUnitTest.Status.Test.Last.TestCase.Count.Passed := brsatoi(fbXmlReadAttributeNr.pValue);
                    step := 410;
                2:  WebUnitTest.Status.Test.Last.TestCase.Count.Skipped := brsatoi(fbXmlReadAttributeNr.pValue);
                    step := 410;
                3:  WebUnitTest.Status.Test.Last.Assert.Count.Total := brsatoi(fbXmlReadAttributeNr.pValue);
                    step := 410;
                4:  WebUnitTest.Status.Test.Last.Assert.Count.Failed := brsatoi(fbXmlReadAttributeNr.pValue);
                    step := 410;
                5:  WebUnitTest.Status.Test.Last.Assert.Count.Passed := brsatoi(fbXmlReadAttributeNr.pValue);
                    step := 410;
                6:  WebUnitTest.Status.Test.Last.Assert.Count.Aborted := brsatoi(fbXmlReadAttributeNr.pValue);
                    WebUnitTest.Status.Test.Last.Assert.Count.Total := WebUnitTest.Status.Test.Last.Assert.Count.Total + 
                                                                       WebUnitTest.Status.Test.Last.Assert.Count.Aborted;
                    WebUnitTest.Status.Test.Last.TestCase.Count.Aborted := WebUnitTest.Status.Test.Last.Assert.Count.Aborted;
                    WebUnitTest.Status.Test.Last.TestCase.Count.Failed := WebUnitTest.Status.Test.Last.TestCase.Count.Total - 
                                                                          WebUnitTest.Status.Test.Last.TestCase.Count.Passed - 
                                                                          WebUnitTest.Status.Test.Last.TestCase.Count.Skipped - 
                                                                          WebUnitTest.Status.Test.Last.TestCase.Count.Aborted;
                    actLastSelectedTestSuiteCount;

                    IF (WebUnitTest.Status.Test.Last.Assert.Count.Aborted > 0) THEN
                        AssignTestSuiteStatus := testSUITE_TEST_ABORTED;
                    ELSIF (WebUnitTest.Status.Test.Last.Assert.Count.Failed > 0) THEN
                        AssignTestSuiteStatus := testSUITE_TEST_FAILED;
                    ELSE
                        AssignTestSuiteStatus := testSUITE_TEST_PASSED;
                    END_IF
                    actAssignLastTestStatus;

                    IF (WebUnitTest.Status.ProcessState = unitTEST_PROCESS_CFG_ACTIVE) THEN
                        actLastConfiguredTestSuiteCount;
                        
                        WebUnitTest.Status.List.Configured[CfgTestIndex].Status := AssignTestSuiteStatus;
                        IF (AssignTestSuiteStatus = testSUITE_TEST_ABORTED) THEN
                            WebUnitTest.Status.Test.Cfg.TestItems.Count.Aborted := WebUnitTest.Status.Test.Cfg.TestItems.Count.Aborted + 1;
                        ELSIF (AssignTestSuiteStatus = testSUITE_TEST_FAILED) THEN
                            WebUnitTest.Status.Test.Cfg.TestItems.Count.Failed := WebUnitTest.Status.Test.Cfg.TestItems.Count.Failed + 1;
                        ELSE
                            WebUnitTest.Status.Test.Cfg.TestItems.Count.Passed := WebUnitTest.Status.Test.Cfg.TestItems.Count.Passed + 1;
                        END_IF
                        actLastConfiguredItemsCount;
                    END_IF
                    step := 440;
            END_CASE
        ELSE
            WebUnitTest.Status.FubInfo.LastStatus := fbXmlReadAttributeNr.status;
            step := 440;
        END_IF

    440:
        fbXmlCloseMemoryReader.enable := TRUE;
        fbXmlCloseMemoryReader.ident := xmlIdent;
        fbXmlCloseMemoryReader();
        IF (fbXmlCloseMemoryReader.status = ERR_OK) THEN
            step := 500;
        ELSE
            WebUnitTest.Status.FubInfo.LastStatus := fbXmlCloseMemoryReader.status;
            step := 500;
        END_IF

    500:
        fbFileDelete.enable := TRUE;
        fbFileDelete.pDevice := ADR(FILE_DEVICE);
        fbFileDelete.pName := ADR(FileName);
        fbFileDelete();
        IF (fbFileDelete.status = ERR_OK) OR 
           (fbFileDelete.status = fiERR_FILE_NOT_FOUND) THEN
            step := 510;
        ELSIF (fbFileDelete.status = fiERR_SYSTEM) THEN
            WebUnitTest.Status.FubInfo.LastStatus := FileIoGetSysError();
            step := 1000;
        ELSIF (fbFileDelete.status <> ERR_FUB_BUSY) THEN
            WebUnitTest.Status.FubInfo.LastStatus := fbFileDelete.status;
            step := 1000;
        END_IF

    510:
        fbFileCreate.enable := TRUE;
        fbFileCreate.pDevice := ADR(FILE_DEVICE);
        fbFileCreate.pFile := ADR(FileName);
        fbFileCreate();
        IF (fbFileCreate.status = ERR_OK) THEN
            FileIdent := fbFileCreate.ident; 
            step := 520;
        ELSIF (fbFileCreate.status = fiERR_SYSTEM) THEN
            WebUnitTest.Status.FubInfo.LastStatus := FileIoGetSysError();
            step := 1000;
        ELSIF (fbFileCreate.status <> ERR_FUB_BUSY) THEN
            WebUnitTest.Status.FubInfo.LastStatus := fbFileCreate.status;
            step := 1000;
        END_IF

    520:
        fbFileWrite.enable := TRUE;
        fbFileWrite.ident := FileIdent;
        fbFileWrite.pSrc := pDatObjMemory;
        fbFileWrite.len := ReportLength;
        fbFileWrite.offset := 0;
        fbFileWrite();
        IF (fbFileWrite.status = ERR_OK) THEN
            step := 530;
        ELSIF (fbFileWrite.status = fiERR_SYSTEM) THEN
            WebUnitTest.Status.FubInfo.LastStatus := FileIoGetSysError();
            step := 1000;
        ELSIF (fbFileWrite.status <> ERR_FUB_BUSY) THEN
            WebUnitTest.Status.FubInfo.LastStatus := fbFileWrite.status;
            step := 1000;
        END_IF

    530:
        fbFileClose.enable := TRUE;
        fbFileClose.ident := FileIdent;
        fbFileClose();
        IF (fbFileClose.status = ERR_OK) THEN
            actTestDecideToContinueConfigAndSelected;
        ELSIF (fbFileClose.status = fiERR_SYSTEM) THEN
            WebUnitTest.Status.FubInfo.LastStatus := FileIoGetSysError();
            step := 1000;
        ELSIF (fbFileClose.status <> ERR_FUB_BUSY) THEN
            WebUnitTest.Status.FubInfo.LastStatus := fbFileClose.status;
            step := 1000;
        END_IF

    1000:
        WebUnitTest.Status.Bits.Done := FALSE;
        WebUnitTest.Status.Bits.Aborted := FALSE;
        WebUnitTest.Status.Bits.Active := FALSE;
        WebUnitTest.Status.Bits.Refreshed := FALSE;
        WebUnitTest.Status.Bits.Error := TRUE;
        WebUnitTest.Cmd.CfgTest := FALSE;
        WebUnitTest.Cmd.SelTest := FALSE;
        WebUnitTest.Cmd.Refresh := FALSE;
        WebUnitTest.Cmd.AddAll := FALSE;
        WebUnitTest.Cmd.RemoveAll := FALSE;
        WebUnitTest.Cmd.Abort := FALSE;
        IF (DatObjFound = FALSE) THEN
            step := 0;
        ELSE
            step := 100;
        END_IF
    END_CASE
    
    IF (WebUnitTest.Status.Test.Current.Test.Active) THEN
        WebUnitTest.Status.Test.Current.Test.RunTime := (CurrentClockInMs - uiTestStartingTime)/1000;
    END_IF

    IF (WebUnitTest.Status.Bits.Active = FALSE) THEN
        IF (WebUnitTest.Par.AddItemIdx > 0) AND
           (WebUnitTest.Par.AddItemIdx <= MAX_TESTSUITES) AND
           (WebUnitTest.Status.List.ConfiguredCnt < MAX_TESTSUITES) THEN
            TestSuiteNotCfg := TRUE;
            IF (WebUnitTest.Status.List.ConfiguredCnt > 0) THEN
                FOR index := 0 TO WebUnitTest.Status.List.ConfiguredCnt-1 DO
                    IF (WebUnitTest.Status.List.Configured[index].Name = WebUnitTest.Status.List.Available[WebUnitTest.Par.AddItemIdx-1].Name) THEN
                        TestSuiteNotCfg := FALSE;
                        EXIT;
                    END_IF
                END_FOR
            END_IF
            IF (TestSuiteNotCfg = TRUE) THEN
                WebUnitTest.Status.List.Configured[WebUnitTest.Status.List.ConfiguredCnt].Name := WebUnitTest.Status.List.Available[WebUnitTest.Par.AddItemIdx-1].Name;
                WebUnitTest.Status.List.Configured[WebUnitTest.Status.List.ConfiguredCnt].Visible := TRUE;
                WebUnitTest.Status.List.ConfiguredCnt := WebUnitTest.Status.List.ConfiguredCnt + 1;
            END_IF
        END_IF
        IF (WebUnitTest.Par.CfgItemIdx > 0) AND
           (WebUnitTest.Par.CfgItemIdx < MAX_TESTSUITES) AND
           (WebUnitTest.Status.List.ConfiguredCnt > 0) THEN
            brsmemmove(ADR(WebUnitTest.Status.List.Configured[WebUnitTest.Par.CfgItemIdx-1]),
                       ADR(WebUnitTest.Status.List.Configured[WebUnitTest.Par.CfgItemIdx]),
                       SIZEOF(WebUnitTest.Status.List.Configured[0])*(MAX_TESTSUITES - WebUnitTest.Par.CfgItemIdx));
            WebUnitTest.Status.List.ConfiguredCnt := WebUnitTest.Status.List.ConfiguredCnt - 1;
        ELSIF (WebUnitTest.Par.CfgItemIdx = MAX_TESTSUITES) AND
              (WebUnitTest.Status.List.ConfiguredCnt > 0) THEN
            brsmemset(ADR(WebUnitTest.Status.List.Configured[WebUnitTest.Par.CfgItemIdx-1]),
                      0,
                      SIZEOF(WebUnitTest.Status.List.Configured[0]));
            WebUnitTest.Status.List.ConfiguredCnt := WebUnitTest.Status.List.ConfiguredCnt - 1;
        END_IF
        
        IF (WebUnitTest.Cmd.AddAll = TRUE) THEN
            brsmemcpy(ADR(WebUnitTest.Status.List.Configured),
                      ADR(WebUnitTest.Status.List.Available),
                      SIZEOF(WebUnitTest.Status.List.Available));
            WebUnitTest.Status.List.ConfiguredCnt := WebUnitTest.Status.List.AvailableCnt;
        END_IF
        IF (WebUnitTest.Cmd.RemoveAll = TRUE) THEN
            brsmemset(ADR(WebUnitTest.Status.List.Configured),
                      0,
                      SIZEOF(WebUnitTest.Status.List.Available));
            WebUnitTest.Status.List.ConfiguredCnt := 0;
        END_IF
    END_IF

    WebUnitTest.Status.EnButton.TestItems := NOT WebUnitTest.Status.Bits.Active;
    WebUnitTest.Status.EnButton.RunTest := NOT WebUnitTest.Status.Bits.Active AND (WebUnitTest.Status.List.ConfiguredCnt > 0);
    WebUnitTest.Status.EnButton.AbortTest := WebUnitTest.Status.Bits.Active;
    WebUnitTest.Par.AddItemIdx := 0;
    WebUnitTest.Par.CfgItemIdx := 0;
    WebUnitTest.Cmd.AddAll := FALSE;
    WebUnitTest.Cmd.RemoveAll := FALSE;
END_PROGRAM

PROGRAM _EXIT
	(* Insert code here *)
	 
END_PROGRAM