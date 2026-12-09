@echo off
setlocal

set "CLICKER=C:\Develop\Clicker\Win32\Release\SmokeTester.exe"
set "SCRIPT_DIR=C:\Scripts\PNS SL"
rem Note there is no end slash

rem This is all of the scripts that will be run in this test suite
for %%S in (
    "Normal sale - No Club card.script"
    "Normal sale - Club card.script"
    "Suspend trans.script"
    "Recall trans.script"
    "Age restricted (allow).script"
    "Item over limit.script"
    "Unknown item.script"
    "Check digit incorrect.script"
    "Split payment.script"

) do (
    if not exist "%SCRIPT_DIR%\%%~S" (
        echo Error: Script not found: "%SCRIPT_DIR%\%%~S"
        exit /b 2
    )

    echo Running "%SCRIPT_DIR%\%%~S"

    "%CLICKER%" --console "%SCRIPT_DIR%\%%~S"
    if errorlevel 1 (
        echo Error: Script "%%~S" failed.
        exit /b 1
    )
)

echo All scripts completed successfully.
exit /b 0