# Define a custom structure to hold extracted TEST_CASE() and TEST_SET() values
class TestDefinition {
    [string]$Description
    [bool]$State
    [string]$Name

	TestDefinition() {
		$this.Description = ""
		$this.State = $false
		$this.Name = ""
	}
}

# Use the current working directory as the root folder
$rootFolder = $PSScriptRoot
Write-Host "RootPath: $rootFolder"

# Get all subfolders recursively and include the root folder itself
$allFolders = @(Get-ChildItem -Path $rootFolder -Directory -Recurse) + (Get-Item -Path $rootFolder)

# Store current date and time as a string
$currentDateTime = Get-Date -Format "yyyy-MM-dd HH:mm:ss"

# Loop through each folder
foreach ($folder in $allFolders) {

    # Check if the folder contains at least one .prg file
    $hasPrg = Get-ChildItem -Path $folder.FullName -Filter *.prg -File -ErrorAction SilentlyContinue

    if ($hasPrg) {
		$prgFile = $folder
        Write-Host "`n Task found with C/C++ language, folder with .prg found: $($prgFile.FullName)"

        # Get all files in this folder and its subfolders
        $filesToProcess = Get-ChildItem -Path $folder.FullName -Recurse -File

		$testSetResults = @() # Stores extracted TEST_SET(enabledTEST, "Description") values
		$disabledTestSetCount = 0 # Counter for TEST_SET(disabledTEST, "Description") found
		$testSetCount = 0 # Counter for TEST_SET found

        foreach ($file in $filesToProcess) {
			$fileTestSetToWrite = $false #flag for TEST_SET definition to be written for the file
            switch ($file.Extension.ToLower()) {

                # Process .c files
                ".c" {
                    Write-Host "`n Processing C file: $($file.FullName)"

					# Initialize collections to store results
					$testCaseResults = @() # Stores extracted TEST_CASE("Description", TestCase) values
					$cyclicSetFound = $false # flag for lines starting with _CYCLIC_SET
					$setupSetFound = $false # flag for lines starting with _SETUP_SET
					$teardownSetFound = $false # flag for lines starting with _TEARDOWN_SET
					$setupTestFound = $false # flag for lines starting with _SETUP_TEST
					$teardownTestFound = $false # flag for lines starting with _TEARDOWN_TEST
					$testCaseCount = 0 # Counter for TEST_CASE found
					$disabledTestCaseCount = 0 # Counter for TEST_CASE(disabledTEST, "Description", TestCase) found
					$fileTestSet = [TestDefinition]::new() # Stores extracted TEST_SET(enabledTEST, "Description") values of a file
					$fileTestSetFound = $false #flag for TEST_SET definition found for the file

                    $patternTestCase = '^TEST_CASE\(\s*(\w+)\s*,\s*"([^"]*)"\s*,\s*(\w+)\s*\)' #TEST_CASE(enableTEST, "Description", TestCase)
                    $patternDummyTestCase = '^dummyTEST_CASE\(\s*(\w+)\s*,\s*"([^"]*)"\s*,\s*(\w+)\s*\)' #TEST_CASE(enableTEST, "Description", TestCase)
                    $patternTestSet  = '^TEST_SET\(\s*(\w+)\s*,\s*"([^"]*)"\s*\)' #TEST_SET(enabledTEST, "Description")
					$patternOriginalTest  = '^_TEST\s*(\w+)\s*\(void\)' #_TEST TestCase(void)
					$patternOriginalSkipTest  = '^SKIP_TEST\s*(\w+)\s*\(void\)' #SKIP_TEST TestCase(void)


					# Declare as empty array
					$fileLines = @()
					# Read all fileLines
					$fileLines = Get-Content -Path $file.FullName

                    # checking for cyclicSet, setupSet, teardownSet, setupTest, teardownTest
                    foreach ($line in $fileLines) {
						$trimmedLine = $line.TrimStart()
                        if ($trimmedLine.StartsWith("_CYCLIC_SET") -or
							$trimmedLine.StartsWith("dummyCYCLIC_SET")) {
                            $cyclicSetFound = $true # flag for _CYCLIC_SET found
                        }
                        elseif ($trimmedLine.StartsWith("_SETUP_SET") -or
								$trimmedLine.StartsWith("dummySETUP_SET")) {
                            $setupSetFound = $true # flag for _SETUP_SET found
                        }
                        elseif ($trimmedLine.StartsWith("_TEARDOWN_SET") -or
								$trimmedLine.StartsWith("dummyTEARDOWN_SET")) {
                            $teardownSetFound = $true # flag for _TEARDOWN_SET found
                        }
                        elseif ($trimmedLine.StartsWith("_SETUP_TEST") -or
								$trimmedLine.StartsWith("dummySETUP_TEST")) {
                            $setupTestFound = $true # flag for _SETUP_TEST found
                        }
                        elseif ($trimmedLine.StartsWith("_TEARDOWN_TEST") -or
								$trimmedLine.StartsWith("dummyTEARDOWN_TEST")) {
                            $teardownTestFound = $true # flag for _TEARDOWN_TEST found
                        }
						elseif (-not $trimmedLine.StartsWith("//")  -and
								($trimmedLine -match $patternTestCase -or 
								 $trimmedLine -match $patternDummyTestCase)) {
							$defTestCase = [TestDefinition]::new()

							if($matches[1] -like "disabledTEST") {
								$defTestCase.State = $false
								$disabledTestCaseCount++;
							}
							else {
								$defTestCase.State = $true
							}

							if($matches[2] -eq "") {
								$defTestCase.Description = $matches[3]
							}
							else {
								$defTestCase.Description = $matches[2]
							}
							$defTestCase.Name = $matches[3]

							$testCaseResults += $defTestCase
							$testCaseCount++;
						}
						elseif (-not $trimmedLine.StartsWith("//")  -and
								($trimmedLine -match $patternOriginalTest)) {
							$defTestCase = [TestDefinition]::new()
							$defTestCase.Description = $matches[1]
							$defTestCase.Name = $matches[1]
							$defTestCase.State = $true
							$testCaseResults += $defTestCase
							$testCaseCount++;
						}
						elseif (-not $trimmedLine.StartsWith("//")  -and
								($trimmedLine -match $patternOriginalSkipTest)) {
							$defTestCase = [TestDefinition]::new()
							$defTestCase.Description = $matches[1]
							$defTestCase.Name = $matches[1]
							$defTestCase.State = $false
							$disabledTestCaseCount++;
							$testCaseResults += $defTestCase
							$testCaseCount++;
						}
						elseif (-not $trimmedLine.StartsWith("//")  -and
								$trimmedLine -match $patternTestSet) {
							$fileTestSetFound = $true
							if($matches[1] -like "disabledTEST") {
								$fileTestSet.State = $false
							}
							else {
								$fileTestSet.State = $true
							}
							if($matches[2] -eq "") {
								$fileTestSet.Description = $file.BaseName
							}
							else {
								$fileTestSet.Description = $matches[2]
							}
							$fileTestSet.Name = $file.BaseName
						}
                    }

					$stayLines = @()
					$addLines = @()

					# Read all fileLines
					#$fileLines = Get-Content -Path $file.FullName

					# Initialize index
					$startDeleteIndex = -1
					$endIndex = -1

					# Initialize flag
					$hasDoNotEditBlock = $false

					# Loop through the lines
					for ($i = 0; $i -le $fileLines.Count - 3; $i++) {
						if ($fileLines[$i + 0] -ne $null -and $fileLines[$i + 0].Trim() -eq '/*' -and 
							$fileLines[$i + 1] -ne $null -and $fileLines[$i + 1].Trim() -eq 'UnitTest: This is generated code.' -and 
							$fileLines[$i + 2] -ne $null -and $fileLines[$i + 2].Trim() -eq 'Do not edit! Do not move!') {
							$hasDoNotEditBlock = $true
							$startIndex = $i
							$endIndex = $i + 2
							Write-Host "  Found old definition starting at line $i"
							break
						}
					}
					#checking if already defined 
					if ($cyclicSetFound -or
					    $setupSetFound -or
						$teardownSetFound -or
						$setupTestFound -or
						$teardownTestFound -or
						($testCaseCount -gt 0))
					{
						$fileTestSetToWrite = $true

						# If the DO NOT EDIT block was found, remove it and everything after
						if ($hasDoNotEditBlock -and $startIndex -ge 0 -and $endIndex -ge $startIndex) {
							$stayLines = $fileLines[0..($startIndex - 1)]
							Write-Host "  Removed UnitTest: This is generated code, Do not edit! Do not move! and all content after in: $filePath"
						}
						else {
							$stayLines = $fileLines
							$addLines += "`n`n"
						}

						# Append to the end
						# /*
						# UnitTest: This is generated code
						# Do not edit! Do not move!
						# */
						$addLines += "/*"
						$addLines += "UnitTest: This is generated code."
						$addLines += "Do not edit! Do not move!"
						$addLines += "User should not write any test code below."
						$addLines += "LastUpdated: $($currentDateTime)"
						$addLines += "*/"
						$addLines += "`n"
                        
                        
                        # Initialize the counter
                        $currentCount = 0
                        $testCaseResultsCount = $testCaseResults.Count

						$addLines += "`defUNIT_TEST_CASE(fixtures, $testCaseResultsCount);"
						Write-Host "`n  Writing test cases....$testCaseResultsCount"
						$addLines += "`ninitTEST_CASE($($file.BaseName))"
						$addLines += "{`n"
						foreach ($item in $testCaseResults) {
							$testFixture = if ($item.State) { "enabledTEST" } else { "RunDisabledTest" }
							$addLines += "    fixtures[$currentCount].name = `"$($item.Description)`";"
							$addLines += "    fixtures[$currentCount].mode = $testFixture;"
							$addLines += "    fixtures[$currentCount].test = $($item.Name);"
							$addLines += ""
							Write-Host "  Test case: Description: $($item.Description), Enabled: $($item.State), Name: $($item.Name)"
                            $currentCount++
						}
						$addLines += "}"
						
						if(-not $fileTestSetFound) {
							$fileTestSet.State = $true
							$fileTestSet.Description = $file.BaseName
							$fileTestSet.Name = $file.BaseName
						}
						Write-Host "`n  Writing test set...."
						Write-Host "  Test set: Description: $($fileTestSet.Description), Enabled: $($fileTestSet.State), Name: $($fileTestSet.Name)"

						$testCaller = "defUNIT_TEST_SET_CALLER("
						$testCaller += $fileTestSet.Name
						$testCaller += ", `""
						$testCaller += $fileTestSet.Description
						$testCaller += "`", "
						$testCaller += if ($setupSetFound) { "setupTest, " } else { " , " }
						$testCaller += if ($teardownSetFound) { "teardownTest, " } else { " , " }
						$testCaller += "fixtures, "
						$testCaller += if ($setupTestFound) { "setupSet, " } else { " , " }
						$testCaller += if ($teardownTestFound) { "teardownSet, " } else { " , " }
						$testCaller += if ($cyclicSetFound) { "cyclicSetCaller" } else { " " }
						$testCaller += ");"
						$addLines += $testCaller

						# Write the modified content back to the file
						Set-Content -Path $file.FullName -Value ($stayLines + $addLines)
						#Set-Content -Path $file.FullName -Value $stayLines
					}

					# Optional: Output the flag
					Write-Host "`n  old unit test definition found: $hasDoNotEditBlock"
					Write-Host "  _CYCLIC_SET found: $cyclicSetFound"
					Write-Host "  _SETUP_SET found: $setupSetFound"
					Write-Host "  _TEARDOWN_SET found: $teardownSetFound"
					Write-Host "  _SETUP_TESTSET found: $setupTestFound"
					Write-Host "  _TEARDOWN_TEST found: $teardownTestFound"
					Write-Host "  TEST_CASE found: $testCaseCount"
					Write-Host "  disabledTEST TEST_CASE found: $disabledTestCaseCount"
                }
            }

			if ($fileTestSetToWrite) {
				$testSetResults += $fileTestSet
				if (-not $fileTestSet.State) {
					$disabledTestSetCount++;
				}
				$testSetCount++;
			}
        }

		if($testSetCount -gt 0){
			# Declare as empty array
			$fileLines = @()
			$autoGeneratedFile = "    <File Description=`"Auto generated code - list of all test sets in the program`">autoGeneratedFile.c</File>"
			# Read all fileLines			
			$filePath = $prgFile.FullName + "\ANSIC.prg"
			$fileLines = Get-Content -Path $filePath

			# Search for the line containing 'autoGeneratedFile.c'
			$matchingLine = $fileLines | Where-Object { $_ -like "*autoGeneratedFile.c*" }

			# Output the result
			if ($matchingLine) {
				Write-Host "`n AutoGeneratedFile already exist in $($prgFile.FullName)\ANSIC.prg"
				#Write-Host "Found line: $matchingLine"
			} else {
				# Check if 'autoGeneratedFile.c' is not present
				Write-Host "`n Writing AutoGeneratedFile in $($filePath)"
				$lineCount = $fileLines.Count

				if ($lineCount -ge 2) {
					# Insert before the second-to-last line
					$fileLines = $fileLines[0..($lineCount - 3)] + $autoGeneratedFile + $fileLines[($lineCount - 2)..($lineCount - 1)]
				}

				# Write the updated content back to the file
				Set-Content -Path $filePath -Value $fileLines
			}

            # Initialize the counter
            $currentCount = 0
            $testSetResultsCount = $testSetResults.Count

			$addLines = @()
			$addLines += "/*"
			$addLines += "UnitTest: This is generated code."
			$addLines += "Do not edit! Do not move!"
			$addLines += "Description: UnitTest Testprogramm infrastructure (List of TestSets)."
			$addLines += "LastUpdated: $($currentDateTime)"
			$addLines += "*/`n"
			$addLines += "#include `"UnitTest.h`""
			$addLines += "#include `"UITmacro.h`""
			$addLines += ""
			foreach ($item in $testSetResults) {
				$addLines += "externUNIT_TEST_SET $($item.Name);"
			}
			$addLines += ""
			foreach ($item in $testSetResults) {
				$addLines += "externTEST_CASE($($item.Name));"
			}
			$addLines += "`ndefUNIT_TEST_SET(utTestSets, $testSetResultsCount);"
			$addLines += "`ninitTEST_SET()"
			$addLines += "{"
			foreach ($item in $testSetResults) {
				$addLines += "    callTEST_CASE($($item.Name));"
			}
			Write-Host "`n  Number of Test Set found $($testSetCount)"
			Write-Host "  Writing test sets in autoGeneratedFile.c ...."
			foreach ($item in $testSetResults) {
				$addLines += ""
				$testFixture = if ($item.State) { "enabledTEST" } else { "RunDisabledTest" }
				$addLines += "    utTestSets[$currentCount].active = $testFixture;"
				$addLines += "    utTestSets[$currentCount].set = (TestCallerRef)&$($item.Name);"
				Write-Host "  Test set: Description: $($item.Description), Enabled: $($item.State), Name: $($item.Name)"
                $currentCount++
			}
			$addLines += "}"
			$addLines += "defUNIT_TEST_SET_HANDLER();"

			$filePath = $prgFile.FullName + "\autoGeneratedFile.c"

			# Check if the file exists
			if (Test-Path $filePath) {
				# Update the file content if it exists
				Set-Content -Path $filePath -Value $addLines
			} else {
                # Convert the array or collection to a single string
                $addLinesString = $addLines -join "`n"

                # Create the new file and write the string to it
                New-Item -Path $filePath -ItemType File -Force -Value $addLinesString
			}
		}
    }
}

Write-Host "Task completed"
#Read-Host -Prompt "Press Enter to exit"