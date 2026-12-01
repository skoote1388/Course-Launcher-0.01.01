@echo off
rem Build CourseLauncher.exe with MSVC (Visual Studio 2019/2022).
rem Run this from the "x64 Native Tools Command Prompt for VS 2022".
setlocal

where cl >nul 2>nul
if errorlevel 1 (
    echo [ERROR] cl.exe not found.
    echo Open "x64 Native Tools Command Prompt for VS 2022" and run this script there.
    exit /b 1
)

echo Compiling resources...
rc /nologo app.rc
if errorlevel 1 goto :fail

echo Compiling and linking...
cl /nologo /std:c++17 /EHsc /O2 /W3 /DUNICODE /D_UNICODE ^
   main.cpp app.res ^
   /link /SUBSYSTEM:WINDOWS ^
   user32.lib gdi32.lib shell32.lib ole32.lib comctl32.lib
if errorlevel 1 goto :fail

echo.
echo Built CourseLauncher.exe
exit /b 0

:fail
echo.
echo Build failed.
exit /b 1
