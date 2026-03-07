@echo off
chcp 65001 >nul  REM Set UTF-8 encoding for proper character handling
setlocal enabledelayedexpansion  REM Enable delayed variable expansion

REM List available folders in the current directory
echo Available folders:
set "count=0"
for /d %%D in (*) do (
    set /a count+=1
    set "folder[!count!]=%%D"
    echo !count!. %%D
)

REM Exit if no folders are found
if %count%==0 (
    echo No folders found.
    exit /b
)

REM Prompt user to select a folder
:ask
set "choice="
set /p "choice=Select a folder (1-%count%): "
if not defined choice goto ask

REM Check if input is numeric (basic check)
for /f "delims=0123456789" %%A in ("%choice%") do (
    echo Invalid input. Please enter a number.
    goto ask
)

REM Validate the selected number is within range
if %choice% gtr %count% (
    echo Invalid selection.
    goto ask
)
if %choice% lss 1 (
    echo Invalid selection.
    goto ask
)

REM Set the target directory based on user selection
set "target_dir=%~dp0!folder[%choice%]!"
echo Processing: !folder[%choice%]!

REM Change to the target directory
pushd "!target_dir!"

REM Loop through all files in the selected folder
for %%F in (*) do (
    set "filename=%%~nF"
    set "extension=%%~xF"
    
    REM Call the reverse function to reverse the filename
    call :reverse "!filename!" reversed_name
    
    REM Construct new filename
    set "new_filename=!reversed_name!!extension!"
    
    REM Rename the file
    ren "%%F" "!new_filename!"
    echo Renamed: "%%F" -> "!new_filename!"
)

REM Return to the original directory
popd
echo Done.
pause
exit /b

REM Function to reverse a string
:reverse
set "str=%~1"
set "out="
:loop
if not "%str%"=="" (
    set "out=%str:~0,1%!out!"
    set "str=%str:~1%"
    goto :loop
)
set "%~2=%out%"
exit /b
