<?xml version="1.0" encoding="ISO-8859-1"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">

	<!-- Reusable date-time formatting template -->
	<xsl:template name="formatDateTime">
		<xsl:param name="datetime" />
		<xsl:variable name="year" select="substring($datetime, 1, 4)" />
		<xsl:variable name="month" select="substring($datetime, 6, 2)" />
		<xsl:variable name="day" select="substring($datetime, 9, 2)" />
		<xsl:variable name="time" select="substring($datetime, 12)" />

		<xsl:choose>
			<xsl:when test="$month = '01'">January</xsl:when>
			<xsl:when test="$month = '02'">February</xsl:when>
			<xsl:when test="$month = '03'">March</xsl:when>
			<xsl:when test="$month = '04'">April</xsl:when>
			<xsl:when test="$month = '05'">May</xsl:when>
			<xsl:when test="$month = '06'">June</xsl:when>
			<xsl:when test="$month = '07'">July</xsl:when>
			<xsl:when test="$month = '08'">August</xsl:when>
			<xsl:when test="$month = '09'">September</xsl:when>
			<xsl:when test="$month = '10'">October</xsl:when>
			<xsl:when test="$month = '11'">November</xsl:when>
			<xsl:when test="$month = '12'">December</xsl:when>
		</xsl:choose>
		<xsl:text> </xsl:text>
		<xsl:value-of select="$day" />
		<xsl:text> </xsl:text>
		<xsl:value-of select="$year" />
		<xsl:text> </xsl:text>
		<xsl:value-of select="$time" />
	</xsl:template>

	<xsl:template name="messageSeparatorWithMessage">
		<xsl:param name="text"/>
		<xsl:param name="messageString"/>
		<xsl:param name="class"/>
		<xsl:param name="memberMessage"/>
		<!-- Extracted parts stored in variables -->
		<xsl:variable name="FileName" select="substring-after(substring-before($messageString, 'line:'), 'file:///')" />
		<xsl:variable name="LineNumber" select="substring-before(substring-after($messageString, 'line: '), 'message:')" />
		<xsl:variable name="Message" select="substring-after($messageString, 'message: ')" />

		<td class="{$class} TestSetEmpty"/>
		<td class="{$class} TestSetText">
			<xsl:value-of select="$text" />
		</td>

		<td class="{$class} TestSetMessage">
			<xsl:choose>
				<!-- <xsl:when test="not(contains($messageString, 'file:///')) and not(contains($messageString, 'line:')) and not($memberMessage)"> -->
				<xsl:when test="not($memberMessage)">
					<xsl:choose>
						<xsl:when test="string-length($Message) &gt; 0">
							<xsl:value-of select="$Message" />
						</xsl:when>
						<xsl:otherwise>
							<xsl:value-of select="$messageString" />
						</xsl:otherwise>
					</xsl:choose>
				</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="$memberMessage" />
				</xsl:otherwise>
			</xsl:choose>
		</td>

		<td class="{$class} TestSetFile">
			<xsl:choose>
				<xsl:when test="string-length($FileName) &gt; 0 or not($memberMessage)">
					<xsl:value-of select="$FileName" />
				</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="$messageString" />
				</xsl:otherwise>
			</xsl:choose>
		</td>

		<td class="{$class} TestSetLine">
			<xsl:if test="$LineNumber &gt; 0">
				line: <xsl:value-of select="$LineNumber" />
			</xsl:if>
		</td>

	</xsl:template>

	<xsl:template name="messageSeparatorWithoutMessage">
		<xsl:param name="text"/>
		<xsl:param name="messageString"/>
		<xsl:param name="class"/>
		<xsl:param name="memberMessage"/>
		<!-- Extracted parts stored in variables -->
		<xsl:variable name="FileName" select="substring-after(substring-before($messageString, 'line:'), 'file:///')" />
		<xsl:variable name="LineNumber" select="substring-after($messageString, 'line: ')" />

		<td class="{$class} TestSetEmpty"/>
		<td class="{$class} TestSetText">
			<xsl:value-of select="$text" />
		</td>

		<td class="{$class} TestSetMessage">
			<xsl:value-of select="$memberMessage" />
		</td>

		<td class="{$class} TestSetFile">
			<xsl:choose>
				<xsl:when test="string-length($FileName) &gt; 0 and $LineNumber &gt; 0">
					<xsl:value-of select="$FileName" />
				</xsl:when>
				<xsl:otherwise>
					<xsl:value-of select="$messageString" />
				</xsl:otherwise>
			</xsl:choose>
		</td>

		<td class="{$class} TestSetLine">
			<xsl:if test="$LineNumber &gt; 0">
				line: <xsl:value-of select="$LineNumber" />
			</xsl:if>
		</td>
	</xsl:template>

	<!-- Main template -->
    <xsl:template match="/">
		<!-- Your HTML and table rendering here -->
        <html>
            <head>
                <style>
                    html * {
                        font-family: Arial;
                    }

					.table-container {
					}

                    h2 {
                        color: #ff8800;
                    }
                    h3 {
                        color: #ff8800;
                        font-size: 18px;
                    }
                    h4 {
                        color: gray;
                        font-size: 16px;
                    }

					.testStatusProgressWrapper {
						width: 100%;
						background-color: #ccc; /* Gray background */
						overflow: hidden;
						height: 40px;
						display: flex;
						color: white;
						font-size: 18px;
                        font-weight: bold;
                        padding: 10px;
						align-items: center;
					}

					.progress-wrapper {
						width: 100%;
						background-color: #ccc; /* Gray background */
						overflow: hidden;
						height: 36px;
						display: flex;
					}

					.progress-segment {
						height: 100%;
						text-align: center;
						color: white;
						font-size: 16px;
                        font-weight: bold;
						line-height: 36px;
					}

                    table {
                        border-collapse: collapse;
                    }
                    table,
					th,
					td {
                        border: 1px solid white;
                    }
                    td,
					th {
                        padding-bottom: 10px;
                        padding-top: 10px;
                        padding-left: 10px;
                        padding-right: 15px;
                    }
                    th {
                        background-color: lightgray;
                        font-size: 14px;
                    }
					td {
					  white-space: normal;        /* Allows text to wrap */
					  word-wrap: break-word;      /* Breaks long words or paths */
					  overflow: hidden;           /* Prevents overflow into next cell */
					}

					table.TestSet,
					table.TestSuiteResult
					{
						width: 100%;
						table-layout: fixed; /* Ensures column widths are respected */
						border-collapse: collapse; /* Optional: for cleaner borders */
                    }

                    table.TestCase
					{
						width: 100%;
						table-layout: fixed; /* Ensures column widths are respected */
						border-collapse: collapse; /* Optional: for cleaner borders */
                    }
                    td.TestCase {
                        margin-left: 20px;
                        color: #690b22;
                        font-size: 18px;
                        font-weight: bold;
                    }
                    div.TestSet {
                        border: 1px solid #ccc;
                        margin: 10px;
                        padding: 10px;
                    }
                    div.TestSuiteResult {
                        border: 1px solid #ccc;
                        margin: 10px;
                        padding: 10px;
                    }
                    td.testresult {
                        margin-left: 20px;
                        color: #404040;
                        font-size: 16px;
                        font-weight: bold;
                    }
                    td.passed {
                        background-color: lightgreen;
                        color: green;
                        font-weight: bold;
                        font-size: 14px;
                        font-style: italic;
                    }
                    td.failure {
                        color: red;
                        background-color: #ffcccc;
                    }
                    td.info {
                        color: blue;
                        background-color: lightblue;
                    }
                    td.skipped {
                        color: gray;
                        font-weight: bold;
                        background-color: #eeeeee;
                        font-style: italic;
                    }
                    td.fail_aborted {
                        color: red;
                        background-color: lightyellow;
                        font-weight: bold;
                        font-style: italic;
                    }
                    td.aborted {
                        color: black;
                        background-color: #eeeeee;
                        font-weight: bold;
                        font-style: italic;
                    }

                    .TestSetEmpty {
						width: 0%;
                    }
                    .TestSetText {
						width: 5%;
                    }
                    .TestSetFile {
						width: 45%;
                    }
                    .TestSetLine {
						width: 5%;
                    }
                    .TestSetMessage {
						width: 45%;
                    }
                </style>
            </head>
            <body>
				<div class="table-container">
                <h1>Test Report</h1>
                <xsl:for-each select="testsuites/testsuite">
                    <h2>
                        TestSuite:
                        <xsl:value-of select="@name"/>
                    </h2>
					<div class="TestSuiteResult">
						<table>
							<xsl:variable name="MetaInformation" select="properties/property[@name='MetaInformation']/@value"/>
							<xsl:variable name="RequestedBy" select="properties/property[@name='Requested By']/@value"/>
							<xsl:variable name="RequestedOn" select="properties/property[@name='RequestedOn']/@value"/>
							<xsl:variable name="BuildOn" select="properties/property[@name='BuildOn']/@value"/>
							<xsl:variable name="BufferUsageInPercent" select="properties/property[@name='BufferUsageInPercent']/@value"/>
							<xsl:variable name="TestTimeDuration" select="properties/property[@name='TestTimeDuration']/@value"/>

							<tr>
								<td>Meta Information:</td>
								<td><xsl:value-of select="$MetaInformation"/></td>
							</tr>
							<tr>
								<td>Test result received on:</td>
								<td>
									<xsl:call-template name="formatDateTime">
									<xsl:with-param name="datetime" select="$RequestedOn" />
									</xsl:call-template>
								</td>
							</tr>
							<tr>
								<td>Duration of test execution:</td>
								<td>
									<xsl:choose>
										<xsl:when test="$TestTimeDuration &gt; 0">
											<xsl:variable name="testDurationMs" select="$TestTimeDuration"/>
											<xsl:variable name="durationHours" select="floor($testDurationMs div 3600000)"/>
											<xsl:variable name="durationMinutes" select="floor(($testDurationMs mod 3600000) div 60000)"/>
											<xsl:variable name="durationSeconds" select="format-number((($testDurationMs mod 60000) div 1000), '0.000')"/>

											<xsl:if test="$durationHours &gt; 0">
												<xsl:value-of select="concat($durationHours, 'hr ')"/>
											</xsl:if>
											<xsl:if test="$durationMinutes &gt; 0 or $durationHours &gt; 0">
												<xsl:value-of select="concat($durationMinutes, 'min ')"/>
											</xsl:if>
											<xsl:value-of select="concat($durationSeconds, 'sec')"/>
										</xsl:when>
										<xsl:otherwise>
											<xsl:text>Information not available</xsl:text>
										</xsl:otherwise>
									</xsl:choose>
								</td>
							</tr>
							<tr>
								<td>Test was build on:</td>
								<td>
									<xsl:call-template name="formatDateTime">
										<xsl:with-param name="datetime" select="$BuildOn" />
									</xsl:call-template>
								</td>
							</tr>
							<tr>
								<td>Requested By:</td>
								<td>
									<xsl:value-of select="$RequestedBy"/>
								</td>
							</tr>
							<tr>
								<td>Buffer usage:</td>
								<td><xsl:value-of select="$BufferUsageInPercent"/>%</td>
							</tr>
						</table>

						<hr/>

						<xsl:variable name="TotalAssertsWoAbort" select="properties/property[@name='TotalAsserts']/@value"/>
						<xsl:variable name="TotalAssertsFailures" select="properties/property[@name='TotalAssertsFailures']/@value"/>
						<xsl:variable name="TotalAssertsPassed" select="properties/property[@name='TotalAssertsPassed']/@value"/>
						<xsl:variable name="TotalAssertsAborted" select="properties/property[@name='TotalAborted']/@value"/>
						<xsl:variable name="TotalAsserts" select="$TotalAssertsWoAbort + $TotalAssertsAborted"/>
						<xsl:variable name="TotalTestCases" select="properties/property[@name='TotalTestcases']/@value"/>
						<xsl:variable name="TestCasesSuccessfull" select="properties/property[@name='SuccessfullTestcases']/@value"/>
						<xsl:variable name="TestCasesSkipped" select="properties/property[@name='SkippedTestcases']/@value"/>
						<xsl:variable name="TestCasesAborted" select="$TotalAssertsAborted"/>
						<xsl:variable name="TestCasesFailures" select="$TotalTestCases - $TestCasesSuccessfull - $TestCasesSkipped - $TestCasesAborted"/>

						<!-- TestCasesPassedPercent -->
						<xsl:variable name="TestCasesPassedPercent">
							<xsl:choose>
								<xsl:when test="$TotalTestCases = 0">0</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="format-number(100 * $TestCasesSuccessfull div $TotalTestCases, '0.00')" />
								</xsl:otherwise>
							</xsl:choose>
						</xsl:variable>

						<!-- TestCasesFailuresPercent -->
						<xsl:variable name="TestCasesFailuresPercent">
							<xsl:choose>
								<xsl:when test="$TotalTestCases = 0">0</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="format-number(100 * $TestCasesFailures div $TotalTestCases, '0.00')" />
								</xsl:otherwise>
							</xsl:choose>
						</xsl:variable>

						<!-- TestCasesAbortedPercent -->
						<xsl:variable name="TestCasesAbortedPercent">
							<xsl:choose>
								<xsl:when test="$TotalTestCases = 0">0</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="format-number(100 * $TestCasesAborted div $TotalTestCases, '0.00')" />
								</xsl:otherwise>
							</xsl:choose>
						</xsl:variable>

						<!-- TestCasesSkippedPercent -->
						<xsl:variable name="TestCasesSkippedPercent">
							<xsl:choose>
								<xsl:when test="$TotalTestCases = 0">0</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="format-number(100 * $TestCasesSkipped div $TotalTestCases, '0.00')" />
								</xsl:otherwise>
							</xsl:choose>
						</xsl:variable>

						<!-- AssertPassedPercent -->
						<xsl:variable name="AssertPassedPercent">
							<xsl:choose>
								<xsl:when test="$TotalAsserts = 0">0</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="format-number(100 * $TotalAssertsPassed div $TotalAsserts, '0.00')" />
								</xsl:otherwise>
							</xsl:choose>
						</xsl:variable>

						<!-- AssertFailuresPercent -->
						<xsl:variable name="AssertFailuresPercent">
							<xsl:choose>
								<xsl:when test="$TotalAsserts = 0">0</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="format-number(100 * $TotalAssertsFailures div $TotalAsserts, '0.00')" />
								</xsl:otherwise>
							</xsl:choose>
						</xsl:variable>

						<!-- AssertAbortedPercent -->
						<xsl:variable name="AssertAbortedPercent">
							<xsl:choose>
								<xsl:when test="$TotalAsserts = 0">0</xsl:when>
								<xsl:otherwise>
									<xsl:value-of select="format-number(100 * $TotalAssertsAborted div $TotalAsserts, '0.00')" />
								</xsl:otherwise>
							</xsl:choose>
						</xsl:variable>

						<table>
							<tr>
								<th colspan="2">Test cases</th>
								<th colspan="2">Asserts</th>
							</tr>

							<tr>
								<td><xsl:value-of select="$TotalTestCases"/></td>
								<td>Total</td>
								<td><xsl:value-of select="$TotalAsserts"/></td>
								<td>Total</td>
							</tr>
							<tr>
								<td><xsl:value-of select="$TestCasesSuccessfull"/></td>
								<td>Successful</td>
								<td><xsl:value-of select="$TotalAssertsPassed"/></td>
								<td>Passed (<xsl:value-of select="$AssertPassedPercent"/>%)</td>
							</tr>
							<tr>
								<td><xsl:value-of select="$TestCasesFailures"/></td>
								<td>Failed</td>
								<td><xsl:value-of select="$TotalAssertsFailures"/></td>
								<td>Failed (<xsl:value-of select="$AssertFailuresPercent"/>%)</td>
							</tr>
							<tr>
								<td><xsl:value-of select="$TestCasesAborted"/></td>
								<td>Aborted</td>
								<td><xsl:value-of select="$TotalAssertsAborted"/></td>
								<td>Aborted (<xsl:value-of select="$AssertAbortedPercent"/>%)</td>
							</tr>
							<tr>
								<td><xsl:value-of select="$TestCasesSkipped"/></td>
								<td>Skipped</td>
								<td></td>
								<td></td>
							</tr>
						</table>

						<hr/>

						<div style="display: flex; align-items: center; font-weight: bold; padding: 10px 15px; margin: 10px 0;">
							Test Cases
						</div>

						<div class="progress-wrapper">
							<div class="progress-segment" style="width: 100%; background-color: #D3D3D3;">
							</div>
						</div>

						<xsl:choose>
							<xsl:when test="$TotalTestCases = 0">
								<div class="progress-wrapper">
									<div class="progress-segment" style="width: 25%; background-color: #3DAD37;">
										0%
									</div>
									<div class="progress-segment" style="width: 25%; background-color: #3DAD37;">
										0%
									</div>
									<div class="progress-segment" style="width: 25%; background-color: #FF0000;">
										0%
									</div>
									<div class="progress-segment" style="width: 25%; background-color: #666666;">
										0%
									</div>
								</div>
							</xsl:when>
							<xsl:otherwise>
								<div class="progress-wrapper">
									<div class="progress-segment" style="width: {$TestCasesPassedPercent}%; background-color: #3DAD37;">
										<xsl:value-of select="$TestCasesPassedPercent" />%
									</div>
									<div class="progress-segment" style="width: {$TestCasesFailuresPercent}%; background-color: #FF0000;">
										<xsl:value-of select="$TestCasesFailuresPercent" />%
									</div>
									<div class="progress-segment" style="width: {$TestCasesAbortedPercent}%; background-color: #000000;">
										<xsl:value-of select="$TestCasesAbortedPercent" />%
									</div>
									<div class="progress-segment" style="width: {$TestCasesSkippedPercent}%; background-color: #666666;">
										<xsl:value-of select="$TestCasesSkippedPercent" />%
									</div>
								</div>
							</xsl:otherwise>
						</xsl:choose>

						<div style="display: flex; align-items: center; font-weight: bold; padding: 10px 15px; margin: 10px 0;">
							Asserts
						</div>

						<div class="progress-wrapper">
							<div class="progress-segment" style="width: 100%; background-color: #D3D3D3;">
							</div>
						</div>

						<xsl:choose>
							<xsl:when test="$TotalAsserts = 0">
								<div class="progress-wrapper">
									<div class="progress-segment" style="width: 33%; background-color: #3DAD37;">
										0%
									</div>
									<div class="progress-segment" style="width: 33%; background-color: #FF0000;">
										0%
									</div>
									<div class="progress-segment" style="width: 34%; background-color: #000000;">
										0%
									</div>
								</div>
							</xsl:when>
							<xsl:otherwise>
								<div class="progress-wrapper">
									<div class="progress-segment" style="width: {$AssertPassedPercent}%; background-color: #3DAD37;">
										<xsl:value-of select="$AssertPassedPercent" />%
									</div>
									<div class="progress-segment" style="width: {$AssertFailuresPercent}%; background-color: #FF0000;">
										<xsl:value-of select="$AssertFailuresPercent" />%
									</div>
									<div class="progress-segment" style="width: {$AssertAbortedPercent}%; background-color: #000000;">
										<xsl:value-of select="$AssertAbortedPercent" />%
									</div>
								</div>
							</xsl:otherwise>
						</xsl:choose>
					</div>

                    <xsl:for-each select="testsuite">
						<!-- Define the variable to store the testsuite name -->
						<xsl:variable name="testSuiteName" select="@name"/>
                        <div class="TestSet">
                            <h3>
                                TestSet:
                                <xsl:value-of select="$testSuiteName"/>
                            </h3>
							<table class="TestSet">
								<xsl:for-each select="*">
									<xsl:variable name="localName" select="local-name()" />
									<tr>
										<xsl:choose>
											<xsl:when test="$localName = 'skipped'">
												<xsl:variable name="classAssignment" select="'skipped'"/>
												<xsl:call-template name="messageSeparatorWithMessage">
													<xsl:with-param name="text" select="'Skipped'"/>
													<xsl:with-param name="messageString" select="normalize-space(.)"/>
													<xsl:with-param name="class" select="$classAssignment" />
													<xsl:with-param name="memberMessage" select="@message" />
												</xsl:call-template>
											</xsl:when>
											<xsl:when test="$localName = 'error'">
												<xsl:variable name="classAssignment" select="'aborted'"/>
												<xsl:call-template name="messageSeparatorWithoutMessage">
													<xsl:with-param name="text" select="'aborted'"/>
													<xsl:with-param name="messageString" select="normalize-space(.)"/>
													<xsl:with-param name="class" select="$classAssignment" />
													<xsl:with-param name="memberMessage" select="@message" />
												</xsl:call-template>
											</xsl:when>
											<xsl:when test="$localName = 'failure' and not(starts-with(@message, 'Timeout')) and not(starts-with(@message, 'Aborted'))">
												<xsl:variable name="classAssignment" select="'failure'"/>
												<xsl:call-template name="messageSeparatorWithoutMessage">
													<xsl:with-param name="text" select="'failure'"/>
													<xsl:with-param name="messageString" select="normalize-space(.)"/>
													<xsl:with-param name="class" select="$classAssignment" />
													<xsl:with-param name="memberMessage" select="@message" />
												</xsl:call-template>
											</xsl:when>
											<xsl:when test="$localName = starts-with(@message, 'Timeout') or starts-with(@message, 'Aborted')">
												<xsl:variable name="classAssignment" select="'fail_aborted'"/>
												<xsl:call-template name="messageSeparatorWithoutMessage">
													<xsl:with-param name="text" select="'aborted'"/>
													<xsl:with-param name="messageString" select="normalize-space(.)"/>
													<xsl:with-param name="class" select="$classAssignment" />
													<xsl:with-param name="memberMessage" select="@message" />
												</xsl:call-template>
											</xsl:when>
											<xsl:when test="$localName = 'system-err'">
												<xsl:variable name="classAssignment" select="'system-error'"/>
												<xsl:call-template name="messageSeparatorWithMessage">
													<xsl:with-param name="text" select="'system-error'"/>
													<xsl:with-param name="messageString" select="normalize-space(.)"/>
													<xsl:with-param name="class" select="$classAssignment" />
													<xsl:with-param name="memberMessage" select="@message" />
												</xsl:call-template>
											</xsl:when>
											<xsl:when test="$localName = 'system-out'">
												<table class="TestSet">
													<tr>
														<xsl:choose>
															<xsl:when test="contains(., 'message:')">
																<xsl:variable name="classAssignment" select="'info'"/>
																<xsl:call-template name="messageSeparatorWithMessage">
																	<xsl:with-param name="text" select="'Info'"/>
																	<xsl:with-param name="messageString" select="normalize-space(.)"/>
																	<xsl:with-param name="class" select="$classAssignment" />
																	<xsl:with-param name="memberMessage" select="@message" />
																</xsl:call-template>
															</xsl:when>
															<xsl:otherwise>
																<xsl:variable name="classAssignment" select="'passed'"/>
																<xsl:call-template name="messageSeparatorWithMessage">
																	<xsl:with-param name="text" select="'Passed'"/>
																	<xsl:with-param name="messageString" select="normalize-space(.)"/>
																	<xsl:with-param name="class" select="$classAssignment" />
																	<xsl:with-param name="memberMessage" select="@message" />
																</xsl:call-template>
															</xsl:otherwise>
														</xsl:choose>
													</tr>
												</table>
											</xsl:when>
											<xsl:when test="$localName = 'testcase'">
												<xsl:choose>
													<xsl:when test="@name = $testSuiteName">
														<table class="TestSet">
															<xsl:for-each select="*">
																<xsl:variable name="SuiteNameLocalName" select="local-name()" />
																<tr>
																	<xsl:choose>
																		<xsl:when test="$SuiteNameLocalName = 'skipped'">
																			<xsl:variable name="classAssignment" select="'skipped'"/>
																			<xsl:call-template name="messageSeparatorWithMessage">
																				<xsl:with-param name="text" select="'Skipped'"/>
																				<xsl:with-param name="messageString" select="normalize-space(.)"/>
																				<xsl:with-param name="class" select="$classAssignment" />
																				<xsl:with-param name="memberMessage" select="@message" />
																			</xsl:call-template>
																		</xsl:when>
																		<xsl:when test="$SuiteNameLocalName = 'error'">
																			<xsl:variable name="classAssignment" select="'aborted'"/>
																			<xsl:call-template name="messageSeparatorWithoutMessage">
																				<xsl:with-param name="text" select="'aborted'"/>
																				<xsl:with-param name="messageString" select="normalize-space(.)"/>
																				<xsl:with-param name="class" select="$classAssignment" />
																				<xsl:with-param name="memberMessage" select="@message" />
																			</xsl:call-template>
																		</xsl:when>
																		<xsl:when test="$SuiteNameLocalName = 'failure' and not(starts-with(@message, 'Timeout')) and not(starts-with(@message, 'Aborted'))">
																			<xsl:variable name="classAssignment" select="'failure'"/>
																			<xsl:call-template name="messageSeparatorWithoutMessage">
																				<xsl:with-param name="text" select="'failure'"/>
																				<xsl:with-param name="messageString" select="normalize-space(.)"/>
																				<xsl:with-param name="class" select="$classAssignment" />
																				<xsl:with-param name="memberMessage" select="@message" />
																			</xsl:call-template>
																		</xsl:when>
																		<xsl:when test="$SuiteNameLocalName = starts-with(@message, 'Timeout') or starts-with(@message, 'Aborted')">
																			<xsl:variable name="classAssignment" select="'fail_aborted'"/>
																			<xsl:call-template name="messageSeparatorWithoutMessage">
																				<xsl:with-param name="text" select="'failure'"/>
																				<xsl:with-param name="messageString" select="normalize-space(.)"/>
																				<xsl:with-param name="class" select="$classAssignment" />
																				<xsl:with-param name="memberMessage" select="@message" />
																			</xsl:call-template>
																		</xsl:when>
																		<xsl:when test="$SuiteNameLocalName = 'system-err'">
																			<xsl:variable name="classAssignment" select="'system-error'"/>																				
																			<xsl:call-template name="messageSeparatorWithMessage">
																				<xsl:with-param name="text" select="'system-error'"/>
																				<xsl:with-param name="messageString" select="normalize-space(.)"/>
																				<xsl:with-param name="class" select="$classAssignment" />
																				<xsl:with-param name="memberMessage" select="@message" />
																			</xsl:call-template>
																		</xsl:when>
																		<xsl:when test="$SuiteNameLocalName = 'system-out'">
																			<xsl:choose>
																				<xsl:when test="contains(., 'message:')">
																					<xsl:variable name="classAssignment" select="'info'"/>
																					<xsl:call-template name="messageSeparatorWithMessage">
																						<xsl:with-param name="text" select="'Info'"/>
																						<xsl:with-param name="messageString" select="normalize-space(.)"/>
																						<xsl:with-param name="class" select="$classAssignment" />
																						<xsl:with-param name="memberMessage" select="@message" />
																					</xsl:call-template>
																				</xsl:when>
																				<xsl:otherwise>
																					<xsl:variable name="classAssignment" select="'passed'"/>
																					<xsl:call-template name="messageSeparatorWithMessage">
																						<xsl:with-param name="text" select="'Passed'"/>
																						<xsl:with-param name="messageString" select="normalize-space(.)"/>
																						<xsl:with-param name="class" select="$classAssignment" />
																						<xsl:with-param name="memberMessage" select="@message" />
																					</xsl:call-template>
																				</xsl:otherwise>
																			</xsl:choose>
																		</xsl:when>
																		<xsl:otherwise>
																			<xsl:variable name="classAssignment" select="'unknown'"/>
																			<xsl:call-template name="messageSeparatorWithoutMessage">
																				<xsl:with-param name="text" select="'unknown'"/>
																				<xsl:with-param name="messageString" select="normalize-space(.)"/>
																				<xsl:with-param name="class" select="$classAssignment" />
																				<xsl:with-param name="memberMessage" select="@message" />
																			</xsl:call-template>
																		</xsl:otherwise>
																	</xsl:choose>
																</tr>
															</xsl:for-each>
														</table>
													</xsl:when>
													<xsl:otherwise>
														<!-- Adding a gap between tables -->
														<div style="height: 10px;"/>
														<table>
															<tr>
																<td class="TestCase">
																	TestCase:
																	<xsl:value-of select="@name"/>
																</td>
															</tr>
														</table>
														<xsl:variable name="failureCount" select="count(.//failure[starts-with(@message, 'Failed') or (not(starts-with(@message, 'Timeout')) and not(starts-with(@message, 'Aborted')))])"/>
														<xsl:variable name="failAbortedCount" select="count(.//failure[starts-with(@message, 'Timeout') or starts-with(@message, 'Aborted')])"/>
														<xsl:variable name="abortedCount" select="count(.//error)"/>
														<xsl:variable name="skippedCount" select="count(.//skipped)"/>
														<xsl:variable name="passedCount" select="count(.//system-out[starts-with(@message, 'addPassed')])"/>
														<table class = "TestCase">
															<xsl:for-each select="*">
																<xsl:variable name="TestCaseLocalName" select="local-name()" />
																<tr>
																	<xsl:choose>
																		<xsl:when test="$TestCaseLocalName = 'skipped'">
																			<xsl:variable name="classAssignment" select="'skipped'"/>
																			<xsl:call-template name="messageSeparatorWithMessage">
																				<xsl:with-param name="text" select="'skipped'"/>
																				<xsl:with-param name="messageString" select="normalize-space(.)"/>
																				<xsl:with-param name="class" select="$classAssignment" />
																				<xsl:with-param name="memberMessage" select="@message" />
																			</xsl:call-template>
																		</xsl:when>
																		<xsl:when test="$TestCaseLocalName = 'error'">
																			<xsl:variable name="classAssignment" select="'aborted'"/>
																			<xsl:call-template name="messageSeparatorWithoutMessage">
																				<xsl:with-param name="text" select="'aborted'"/>
																				<xsl:with-param name="messageString" select="normalize-space(.)"/>
																				<xsl:with-param name="class" select="$classAssignment" />
																				<xsl:with-param name="memberMessage" select="@message" />
																			</xsl:call-template>
																		</xsl:when>
																		<xsl:when test="$TestCaseLocalName = 'failure' and not(starts-with(@message, 'Timeout')) and not(starts-with(@message, 'Aborted'))">
																			<xsl:variable name="classAssignment" select="'failure'"/>
																			<xsl:call-template name="messageSeparatorWithoutMessage">
																				<xsl:with-param name="text" select="'failure'"/>
																				<xsl:with-param name="messageString" select="normalize-space(.)"/>
																				<xsl:with-param name="class" select="$classAssignment" />
																				<xsl:with-param name="memberMessage" select="@message" />
																			</xsl:call-template>
																		</xsl:when>
																		<xsl:when test="$TestCaseLocalName = starts-with(@message, 'Timeout') or starts-with(@message, 'Aborted')">
																			<xsl:variable name="classAssignment" select="'fail_aborted'"/>
																			<xsl:call-template name="messageSeparatorWithoutMessage">
																				<xsl:with-param name="text" select="'failure'"/>
																				<xsl:with-param name="messageString" select="normalize-space(.)"/>
																				<xsl:with-param name="class" select="$classAssignment" />
																				<xsl:with-param name="memberMessage" select="@message" />
																			</xsl:call-template>
																		</xsl:when>
																		<xsl:when test="$TestCaseLocalName = 'system-err'">
																			<xsl:variable name="classAssignment" select="'system-error'"/>
																			<xsl:call-template name="messageSeparatorWithMessage">
																				<xsl:with-param name="text" select="'system-error'"/>
																				<xsl:with-param name="messageString" select="normalize-space(.)"/>
																				<xsl:with-param name="class" select="$classAssignment" />
																				<xsl:with-param name="memberMessage" select="@message" />
																			</xsl:call-template>
																		</xsl:when>
																		<xsl:when test="$TestCaseLocalName = 'system-out'">
																			<xsl:choose>
																				<xsl:when test="contains(., 'message:')">
																					<xsl:variable name="classAssignment" select="'info'"/>
																					<xsl:call-template name="messageSeparatorWithMessage">
																						<xsl:with-param name="text" select="'Info'"/>
																						<xsl:with-param name="messageString" select="normalize-space(.)"/>
																						<xsl:with-param name="class" select="$classAssignment" />
																						<xsl:with-param name="memberMessage" select="@message" />
																					</xsl:call-template>
																				</xsl:when>
																				<xsl:otherwise>
																					<xsl:variable name="classAssignment" select="'passed'"/>
																					<xsl:call-template name="messageSeparatorWithMessage">
																						<xsl:with-param name="text" select="'Passed'"/>
																						<xsl:with-param name="messageString" select="normalize-space(.)"/>
																						<xsl:with-param name="class" select="$classAssignment" />
																						<xsl:with-param name="memberMessage" select="@message" />
																					</xsl:call-template>
																				</xsl:otherwise>
																			</xsl:choose>
																		</xsl:when>
																		<xsl:otherwise>
																			<xsl:variable name="classAssignment" select="'unknown'"/>
																			<xsl:call-template name="messageSeparatorWithoutMessage">
																				<xsl:with-param name="text" select="'unknown'"/>
																				<xsl:with-param name="messageString" select="normalize-space(.)"/>
																				<xsl:with-param name="class" select="$classAssignment" />
																				<xsl:with-param name="memberMessage" select="@message" />
																			</xsl:call-template>
																		</xsl:otherwise>
																	</xsl:choose>
																</tr>
															</xsl:for-each>
														</table>
														<table class = "TestSuiteResult">
															<tr>
																<td>
																	<xsl:choose>
																		<xsl:when test="$skippedCount &gt; 0">
																			<div class="testStatusProgressWrapper" style="background-color: #666666; color: white;">
																				<xsl:text>Test case was skipped</xsl:text>
																			</div>
																		</xsl:when>
																		<xsl:otherwise>
																			<xsl:variable name="backgroundColor">
																				<xsl:choose>
																					<xsl:when test="$abortedCount &gt; 0">black</xsl:when>
																					<xsl:when test="$failAbortedCount &gt; 0">yellow</xsl:when>
																					<xsl:when test="$failureCount &gt; 0">red</xsl:when>
																					<xsl:otherwise>green</xsl:otherwise>
																				</xsl:choose>
																			</xsl:variable>
																			<xsl:variable name="textColor">
																				<xsl:choose>
																					<xsl:when test="$abortedCount &gt; 0">white</xsl:when>
																					<xsl:when test="$failAbortedCount &gt; 0">red</xsl:when>
																					<xsl:when test="$failureCount &gt; 0">white</xsl:when>
																					<xsl:otherwise>white</xsl:otherwise>
																				</xsl:choose>
																			</xsl:variable>
																			<div class="testStatusProgressWrapper" style="background-color: {$backgroundColor}; color:  {$textColor};">
																				<xsl:text>Failed: </xsl:text>
																				<xsl:value-of select="$failureCount"/>
																				<xsl:text> | Aborted: </xsl:text>
																				<xsl:value-of select="$abortedCount + $failAbortedCount"/>
																				<xsl:text> | Passed: </xsl:text>
																				<xsl:choose>
																					<xsl:when test="$failureCount = 0 and $abortedCount = 0">
																						<xsl:value-of select="1 + $passedCount"/>
																					</xsl:when>
																					<xsl:otherwise>
																						<xsl:value-of select="$passedCount"/>
																					</xsl:otherwise>
																				</xsl:choose>
																			</div>
																		</xsl:otherwise>
																	</xsl:choose>
																</td>
															</tr>
														</table>
													</xsl:otherwise>
												</xsl:choose>
											</xsl:when>
										</xsl:choose>
									</tr>
								</xsl:for-each>
							</table>
                        </div>
                    </xsl:for-each>
                </xsl:for-each>
				</div>
            </body>
        </html>
    </xsl:template>
</xsl:stylesheet>
