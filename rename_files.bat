@echo off
chcp 65001 >nul
setlocal enabledelayedexpansion

echo Available folders:
set "count=0"
for /d %%D in (*) do (
    set /a count+=1
    set "folder[!count!]=%%D"
    echo !count!. %%D
)

if %count%==0 (
    echo No folders found.
    exit /b
)

:ask
set "choice="
set /p "choice=Select a folder (1-%count%): "
if not defined choice goto ask

REM Check if input is numeric (basic check)
for /f "delims=0123456789" %%A in ("%choice%") do (
    echo Invalid input. Please enter a number.
    goto ask
)

if %choice% gtr %count% (
    echo Invalid selection.
    goto ask
)
if %choice% lss 1 (
    echo Invalid selection.
    goto ask
)

set "target_dir=%~dp0!folder[%choice%]!"
echo Processing: !folder[%choice%]!

pushd "!target_dir!"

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
echo Done.
pause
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
