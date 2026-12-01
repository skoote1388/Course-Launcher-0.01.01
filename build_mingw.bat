
@echo off
rem Build CourseLauncher.exe with MinGW-w64.
setlocal

rem Locate compiler
where g++ >nul 2>nul
if errorlevel 1 (
    echo [ERROR] g++ not found in PATH.
    exit /b 1
)

echo Compiling resources...
windres app.rc -O coff -o app.res.o
if errorlevel 1 goto :fail

echo Compiling and linking...
g++ -std=c++17 -O2 -DUNICODE -D_UNICODE ^
    main.cpp app.res.o ^
    -o CourseLauncher.exe -mwindows ^
    -static -static-libgcc -static-libstdc++ ^
    -luser32 -lgdi32 -lshell32 -lole32 -lcomctl32

if errorlevel 1 goto :fail

echo.
echo ====================================
echo  Successfully built CourseLauncher!
echo ====================================
echo.
echo Output: CourseLauncher.exe
exit /b 0

:fail
echo.
echo Build failed.
exit /b 1
