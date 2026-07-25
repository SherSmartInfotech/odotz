@echo off
REM ============================================================
REM O'Dotz Ice Cream - HTML Update Script (Windows)
REM This script automates the migration to consolidated CSS
REM ============================================================

setlocal enabledelayedexpansion

echo.
echo =========================================
echo O'Dotz Ice Cream - Website Updater
echo =========================================
echo.

REM Create backup directory
for /f "tokens=2-4 delims=/ " %%a in ('date /t') do (set mydate=%%c%%a%%b)
for /f "tokens=1-2 delims=/:" %%a in ('time /t') do (set mytime=%%a%%b)
set BACKUP_DIR=backups_%mydate%_%mytime%
mkdir %BACKUP_DIR%

echo Creating backups in: %BACKUP_DIR%
echo.

set UPDATED_FILES=0
set TOTAL_FILES=0

REM Update HTML files in root directory
echo Searching for HTML files...
echo.

for %%F in (*.html) do (
    call :update_file "%%F"
)

REM Update HTML files in nutritional directory
if exist "nutritional\" (
    for %%F in (nutritional\*.html) do (
        call :update_file "%%F"
    )
)

REM Update demo HTML files
if exist "demo\" (
    for %%F in (demo\*.html) do (
        call :update_file "%%F"
    )
)

echo.
echo =========================================
echo Update Complete!
echo =========================================
echo.
echo Files Updated: %UPDATED_FILES%
echo Backups Created: %BACKUP_DIR%
echo.
echo Next Steps:
echo 1. Test all HTML files in your browser
echo 2. Verify all images load correctly
echo 3. Check that all links work
echo 4. Test responsive design on mobile
echo 5. If everything looks good, delete the backups folder
echo.
echo Backup Location: %BACKUP_DIR%
echo If you need to restore, copy files from backup directory
echo.

goto :eof

:update_file
setlocal enabledelayedexpansion
set FILE=%~1
set FILENAME=%~n1

REM Skip if already has main.css reference
findstr /M "css/main.css" %FILE% > nul
if %errorlevel% equ 0 (
    echo [SKIP] Already updated: %FILE%
    endlocal
    goto :eof
)

REM Backup file
copy %FILE% %BACKUP_DIR%\%FILENAME%.bak > nul

echo [UPDATING] %FILE%

REM Read file and create updated version
setlocal enabledelayedexpansion

set "tempfile=%FILE%.tmp"
set "found_old_css=0"
set "found_old_jquery=0"

(
    for /f "usebackq delims=" %%L in (%FILE%) do (
        set "line=%%L"
        
        REM Skip old CSS links
        if "!line:css/style.css=!" neq "!line!" (
            set "found_old_css=1"
            goto skip_line
        )
        if "!line:css/style1.css=!" neq "!line!" (
            set "found_old_css=1"
            goto skip_line
        )
        if "!line:css/style2.css=!" neq "!line!" (
            set "found_old_css=1"
            goto skip_line
        )
        if "!line:css/footer.css=!" neq "!line!" (
            set "found_old_css=1"
            goto skip_line
        )
        
        REM Replace old jQuery
        if "!line:jquery-1.11.1.min.js=!" neq "!line!" (
            echo     ^<script src="https://code.jquery.com/jquery-3.6.0.min.js" integrity="sha256-/xUj3OJU5yExlq6GSYGSHk7tPFijVMxm97hay0f+CjA=" crossorigin="anonymous"^>^</script^>
            set "found_old_jquery=1"
            goto skip_line
        )
        
        REM Add new CSS before closing head tag
        if "!line:</head>=!" neq "!line!" (
            if !found_old_css! equ 1 (
                echo     ^<link rel="stylesheet" href="css/main.css"^>
            )
        )
        
        echo !line!
        :skip_line
    )
) > %tempfile%

REM Replace original file
move /y %tempfile% %FILE% > nul

echo [DONE] Updated: %FILE%
set /a UPDATED_FILES=%UPDATED_FILES%+1

endlocal
goto :eof
