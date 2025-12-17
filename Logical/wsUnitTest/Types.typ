
TYPE
	TestSuitesType : 	STRUCT 
		version : STRING[20];
		itemList : ARRAY[0..MAX_TESTSUITES_MIN_ONE]OF TestSuiteListType;
	END_STRUCT;
	TestSuiteListType : 	STRUCT 
		device : STRING[80];
		description : STRING[200];
	END_STRUCT;
	httpClientPhaseEnum : 
		(
		phaseNOT_CONNECTED,
		phaseSENDING,
		phaseRECEIVING,
		phaseRECEIVED,
		phaseWAITING
		);
	httpClientStatusEnum : 
		(
		httpSTATUS_IDLE := 0, (*No Idle status since no command active*)
		httpSTATUS_CONTINUE := 100, (*Continue*)
		httpSTATUS_SWITCH_PROTOCOL := 101, (*Switching Protocols*)
		httpSTATUS_PROCESSING := 102, (*Processing*)
		httpSTATUS_EARLY_HINTS := 103, (*Early Hints*)
		httpSTATUS_OK := 200, (*Ok*)
		httpSTATUS_CREATED := 201, (*Created*)
		httpSTATUS_ACCEPTED := 202, (*Accepted*)
		httpSTATUS_NON_AUTHORATIVE_INFO := 203, (*Non-Authoritative Information*)
		httpSTATUS_NO_CONTENT := 204, (*No Content*)
		httpSTATUS_RESET_CONTENT := 205, (*Reset Content*)
		httpSTATUS_PARTIAL_CONTENT := 206, (*Partial Content*)
		httpSTATUS_MULTI_STATUS := 207, (*Multi-Status*)
		httpSTATUS_ALREADY_REPORTED := 208, (*Already Reported*)
		httpSTATUS_IM_USED := 226, (*IM Used*)
		httpSTATUS_MULTIPLE_CHOICES := 300, (*Multiple Choices*)
		httpSTATUS_MOVED_PERMANENTLY := 301, (*Moved Permanently*)
		httpSTATUS_FOUND := 302, (*Found*)
		httpSTATUS_SEE_OTHER := 303, (*See Other*)
		httpSTATUS_NOT_MODIFIED := 304, (*Not Modified*)
		httpSTATUS_USE_PROXY := 305, (*Use Proxy (deprecated)*)
		httpSTATUS_SWITCH_PROXY := 306, (*Switch Proxy (unused)*)
		httpSTATUS_TEMPORARY_REDIRECT := 307, (*Temporary Redirect*)
		httpSTATUS_PERMANENT_REDIRECT := 308, (*Permanent Redirect*)
		httpSTATUS_BAD_REQUEST := 400, (*Bad Request*)
		httpSTATUS_UNAUTHORIZED := 401, (*Unauthorized*)
		httpSTATUS_PAYMENT_REQUIRED := 402, (*Payment Required (experimental)*)
		httpSTATUS_FORBIDDEN := 403, (*Forbidden*)
		httpSTATUS_NOT_FOUND := 404, (*Not Found*)
		httpSTATUS_METHOD_NOT_ALLOWED := 405, (*Method Not Allowed*)
		httpSTATUS_NOT_ACCEPTABLE := 406, (*Not Acceptable*)
		httpSTATUS_PROXY_AUTH_REQUIRED := 407, (*Proxy Authentication Required*)
		httpSTATUS_REQUEST_TIMEOUT := 408, (*Request Timeout*)
		httpSTATUS_CONFLICT := 409, (*Conflict*)
		httpSTATUS_GONE := 410, (*Gone*)
		httpSTATUS_LENGTH_REQUIRED := 411, (*Length Required*)
		httpSTATUS_PRECONDITION_FAILED := 412, (*Precondition Failed*)
		httpSTATUS_PAYLOAD_TOO_LARGE := 413, (*Payload Too Large*)
		httpSTATUS_URI_TOO_LONG := 414, (*URI Too Long*)
		httpSTATUS_UNSUPPORTED_MEDIA := 415, (*Unsupported Media Type*)
		httpSTATUS_RANGE_NOT_SATISFIABLE := 416, (*Range Not Satisfiable*)
		httpSTATUS_EXPECTATION_FAILED := 417, (*Expectation Failed*)
		httpSTATUS_IM_A_TEAPOT := 418, (*I'm a teapot (fun/unused)*)
		httpSTATUS_MISDIRECTED_REQUEST := 421, (*Misdirected Request*)
		httpSTATUS_UNPROCESSABLE_ENTITY := 422, (*Unprocessable Entity*)
		httpSTATUS_LOCKED := 423, (*Locked*)
		httpSTATUS_FAILED_DEPENDENCY := 424, (*Failed Dependency*)
		httpSTATUS_TOO_EARLY := 425, (*Too Early*)
		httpSTATUS_UPGRADE_REQUIRED := 426, (*Upgrade Required*)
		httpSTATUS_PRECONDITION_REQUIRED := 428, (*Precondition Required*)
		httpSTATUS_TOO_MANY_REQUESTS := 429, (*Too Many Requests*)
		httpSTATUS_HEADER_FIELDS_TOO_BIG := 431, (*Request Header Fields Too Large*)
		httpSTATUS_LEGAL_BLOCKED := 451, (*Unavailable For Legal Reasons*)
		httpSTATUS_INTERNAL_SERVER_ERROR := 500, (*Internal Server Error*)
		httpSTATUS_NOT_IMPLEMENTED := 501, (*Not Implemented*)
		httpSTATUS_BAD_GATEWAY := 502, (*Bad Gateway*)
		httpSTATUS_SERVICE_UNAVAILABLE := 503, (*Service Unavailable*)
		httpSTATUS_GATEWAY_TIMEOUT := 504, (*Gateway Timeout*)
		httpSTATUS_HTTP_VER_UNSUPPORTED := 505, (*HTTP Version Not Supported*)
		httpSTATUS_VARIANT_NEGOTIATES := 506, (*Variant Also Negotiates*)
		httpSTATUS_INSUFFICIENT_STORAGE := 507, (*Insufficient Storage*)
		httpSTATUS_LOOP_DETECTED := 508, (*Loop Detected*)
		httpSTATUS_NOT_EXTENDED := 510, (*Not Extended*)
		httpSTATUS_NETWORK_AUTH_REQUIRED := 511 (*Network Authentication Required*)
		);
	WebUnitTestCaseRetainParType : 	STRUCT 
		TimeOut : UDINT; (*TimeOut in Seconds. eg: 0 (infinite), 1000 (1000seconds)*)
		DisableSuffixDateTime : BOOL;
	END_STRUCT;
	WebUnitTestType : 	STRUCT 
		Cmd : WebUnitTestCmdType;
		Par : WebUnitTestParType;
		Status : WebUnitTestStatusType;
	END_STRUCT;
	WebUnitTestCmdType : 	STRUCT 
		CfgTest : BOOL;
		SelTest : BOOL;
		Abort : BOOL;
		Refresh : BOOL;
		AddAll : BOOL;
		RemoveAll : BOOL;
	END_STRUCT;
	WebUnitTestParType : 	STRUCT 
		Name : STRING[40]; (*Name of the Unit Test. eg: utTimer*)
		AddItemIdx : USINT;
		CfgItemIdx : USINT;
		SelItemIdx : USINT;
	END_STRUCT;
	WebUnitTestStatusType : 	STRUCT 
		Connection : wutStatusConnectionEnum;
		StepState : wutStepStateEnum;
		ProcessState : wutProcessStateEnum;
		FubInfo : wutStatusFubInfoType;
		Bits : wutStatusBitsType;
		Test : wutStatusTestType;
		List : wutStatusListType;
		EnButton : wutEnableButtonType;
	END_STRUCT;
	wutStatusBitsType : 	STRUCT 
		Active : BOOL;
		Done : BOOL;
		Aborted : BOOL;
		Error : BOOL;
		Refreshed : BOOL;
	END_STRUCT;
	wutStepStateEnum : 
		(
		unitTEST_STATE_INITIALIZING,
		unitTEST_STATE_IDLE,
		unitTEST_STATE_BUSY,
		unitTEST_STATE_REFRESHING,
		unitTEST_STATE_STARTING,
		unitTEST_STATE_IN_PROGRESS,
		unitTEST_STATE_RECEIVING_REPORT,
		unitTEST_STATE_SAVING_REPORT,
		unitTEST_STATE_ABORTING
		);
	wutProcessStateEnum : 
		(
		unitTEST_PROCESS_INITIALISING,
		unitTEST_PROCESS_IDLE,
		unitTEST_PROCESS_CFG_ACTIVE,
		unitTEST_PROCESS_ITEM_ACTIVE,
		unitTEST_PROCESS_ABORTING,
		unitTEST_PROCESS_REFRESHING
		);
	wutStatusConnectionEnum : 
		(
		statusUNIT_TEST_NOT_CONNECTED,
		statusUNIT_TEST_READY,
		statusUNIT_TEST_ACTIVE
		);
	wutTestSuiteStatusEnum : 
		(
		testSUITE_NOT_TESTED,
		testSUITE_TEST_ACTIVE,
		testSUITE_TEST_PASSED,
		testSUITE_TEST_FAILED,
		testSUITE_TEST_ABORTED,
		testSUITE_EXECUTION_ERROR,
		testSUITE_TIME_OUT,
		testSUITE_NOT_FOUND,
		testSUITE_USER_ABORTED
		);
	wutStatusFubInfoType : 	STRUCT 
		LastStatus : UINT;
		TcpStatus : UINT;
		httpStatus : UINT;
		httpPhase : httpClientPhaseEnum;
	END_STRUCT;
	wutStatusTestType : 	STRUCT 
		Current : wutStatusTestCurrentType;
		Last : wutStatusTestLastItemType;
		Cfg : wutStatusTestLastCfgType;
		All : ARRAY[0..MAX_TESTSUITES_MIN_ONE]OF wutStatusTestLastItemType;
	END_STRUCT;
	wutStatusTestCurrentType : 	STRUCT 
		Test : wutStatusTestCurrentTestType;
		Location : wutStatusTestCurrentLocationType;
	END_STRUCT;
	wutStatusTestCurrentTestType : 	STRUCT 
		Active : BOOL;
		TestSuite : STRING[80];
		TestCases : UDINT;
		AssertFailed : UDINT;
		AssertPassed : UDINT;
		RunTime : UDINT;
	END_STRUCT;
	wutStatusTestCurrentLocationType : 	STRUCT 
		TestSetName : STRING[80];
		TestCaseName : STRING[80];
		LineNumber : UDINT;
		Location : STRING[255];
		File : STRING[255];
	END_STRUCT;
	wutStatusTestLastItemType : 	STRUCT 
		Test : STRING[80];
		RunTimeInMs : UDINT;
		RunTimeInSec : REAL;
		RunTimeInStr : STRING[20];
		TestCase : wutStatusTestCaseTyp;
		Assert : wutStatusAssertTyp;
	END_STRUCT;
	wutStatusTestLastCfgType : 	STRUCT 
		LastItemCnt : USINT;
		TotalItemCnt : USINT;
		RunTimeInMs : UDINT;
		RunTimeInSec : REAL;
		RunTimeInStr : STRING[20];
		TestItems : wutStatusAssertTyp;
		TestCase : wutStatusTestCaseTyp;
		Assert : wutStatusAssertTyp;
	END_STRUCT;
	wutStatusListType : 	STRUCT 
		Available : ARRAY[0..MAX_TESTSUITES_MIN_ONE]OF wutStatusListItemsType;
		Configured : ARRAY[0..MAX_TESTSUITES_MIN_ONE]OF wutStatusListItemsType;
		AvailableCnt : USINT;
		ConfiguredCnt : USINT;
	END_STRUCT;
	wutStatusListItemsType : 	STRUCT 
		Name : STRING[80];
		Visible : BOOL;
		Status : wutTestSuiteStatusEnum;
	END_STRUCT;
	wutEnableButtonType : 	STRUCT 
		RunTest : BOOL;
		AbortTest : BOOL;
		TestItems : BOOL;
	END_STRUCT;
	wutStatusTestCaseTyp : 	STRUCT 
		Count : wutStatusTestCaseCountType;
		Percent : wutStatusTestCasePercentType;
		Scale : wutStatusTestCasePercentType;
	END_STRUCT;
	wutStatusAssertTyp : 	STRUCT 
		Count : wutStatusTestAssertCountType;
		Percent : wutStatusTestAssertPercentTyp;
		Scale : wutStatusTestAssertPercentTyp;
	END_STRUCT;
	wutStatusTestAssertPercentTyp : 	STRUCT 
		Total : REAL;
		Passed : REAL;
		Failed : REAL;
		Aborted : REAL;
	END_STRUCT;
	wutStatusTestCasePercentType : 	STRUCT 
		Total : REAL;
		Passed : REAL;
		Failed : REAL;
		Aborted : REAL;
		Skipped : REAL;
	END_STRUCT;
	wutStatusTestAssertCountType : 	STRUCT 
		Total : UDINT;
		Passed : UDINT;
		Failed : UDINT;
		Aborted : UDINT;
	END_STRUCT;
	wutStatusTestCaseCountType : 	STRUCT 
		Total : UDINT;
		Passed : UDINT;
		Failed : UDINT;
		Aborted : UDINT;
		Skipped : UDINT;
	END_STRUCT;
END_TYPE
