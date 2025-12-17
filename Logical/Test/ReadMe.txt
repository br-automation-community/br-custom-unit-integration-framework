Project -> Change Runtime versions...
Add below line to Configuration Pre-Build Step: in Build Events to AutoGenerate file at every build.


PowerShell -ExecutionPolicy ByPass -File $(WIN32_AS_PROJECT_PATH)\Logical\Test\AutoGenerate.ps1