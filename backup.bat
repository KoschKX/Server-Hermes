@echo off
REM HeyRobin Backup Script
REM Creates a timestamped zip backup of the HeyRobin folder

cd /d "%~dp0"

REM Get current date and time
for /f "tokens=2-4 delims=/ " %%a in ('date /t') do set DATE=%%c-%%a-%%b
for /f "tokens=1-2 delims=: " %%a in ('time /t') do set TIME=%%a-%%b
set DATETIME=%DATE%_%TIME%
set DATETIME=%DATETIME: =0%

REM Create backup directory if it doesn't exist
if not exist "- BACKUP -" mkdir "- BACKUP -"

REM Set backup file name
set BACKUP_NAME=Hermes-%DATETIME%.zip
set BACKUP_PATH=- BACKUP -\%BACKUP_NAME%

echo Creating backup: %BACKUP_NAME%
echo Please wait...

REM Create temporary folder for backup
set TEMP_BACKUP=- BACKUP -\temp_backup
if exist "%TEMP_BACKUP%" rmdir /s /q "%TEMP_BACKUP%"
mkdir "%TEMP_BACKUP%"

REM Copy all files except backup directory and this script
for %%F in (*) do (
    if not "%%F"=="backup.bat" (
        copy "%%F" "%TEMP_BACKUP%\" >nul 2>&1
    )
)

REM Copy subdirectories except excluded folders
for /d %%D in (*) do (
    if not "%%D"=="- BACKUP -" (
        if not "%%D"==".venv" (
            if not "%%D"==".claude" (
                if not "%%D"=="data" (
                    xcopy "%%D" "%TEMP_BACKUP%\%%D\" /E /I /H /Y >nul 2>&1
                )
            )
        )
    )
)

REM Create zip file using PowerShell
powershell -Command "Compress-Archive -Path '%TEMP_BACKUP%\*' -DestinationPath '%BACKUP_PATH%' -Force"

REM Clean up temporary folder
rmdir /s /q "%TEMP_BACKUP%"

echo.
echo Backup complete: %BACKUP_PATH%
echo.
