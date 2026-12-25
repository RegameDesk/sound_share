@echo off
setlocal EnableExtensions

set "ISCC_EXE="

where ISCC >nul 2>&1
if %ERRORLEVEL% EQU 0 (
    for /f "delims=" %%i in ('where ISCC 2^>nul') do (
        if not defined ISCC_EXE set "ISCC_EXE=%%i"
    )
) else (
    if exist "C:\Program Files\Inno Setup 7\ISCC.exe" (
        set "ISCC_EXE=C:\Program Files\Inno Setup 7\ISCC.exe"
    ) else (
        echo Error: ISCC.exe not found in PATH or "C:\Program Files\Inno Setup 7\".
        exit /b 1
    )
)

endlocal & set "ISCC_EXE=%ISCC_EXE%"

"%ISCC_EXE%" /DArm64 "%~dp0SoundShare.iss"
"%ISCC_EXE%" "%~dp0SoundShare.iss"
pause
