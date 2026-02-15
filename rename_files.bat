@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

REM Set the target folder relative to the script location
set "target_dir=%~dp0files_to_rename"

if not exist "%target_dir%" (
    echo Directory "files_to_rename" does not exist.
    exit /b 1
)

pushd "%target_dir%"

for %%F in (*) do (
    set "filename=%%~nF"
    set "extension=%%~xF"
    
    call :reverse "!filename!" reversed_name
    
    REM Construct new filename
    set "new_filename=!reversed_name!!extension!"
    
    REM Rename the file
    ren "%%F" "!new_filename!"
    echo Renamed: "%%F" -^> "!new_filename!"
)

popd
exit /b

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
