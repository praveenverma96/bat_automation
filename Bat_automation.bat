@echo off
title Multi-Task Menu
:MENU
cls
echo ==============================
echo      Multi-Task Menu
echo ==============================
echo [1] Open multiple websites
echo [2] Open multiple .exe programs
echo [3] Copy folder "Work" to "Backup" with timestamp
echo [4] Run Python program
echo [Q] Quit
echo ==============================
set /p choice=Enter your choice: 

if "%choice%"=="1" goto OPEN_WEBSITES
if "%choice%"=="2" goto OPEN_EXE
if "%choice%"=="3" goto COPY_FOLDER
if "%choice%"=="4" goto RUN_PYTHON
if /i "%choice%"=="Q" exit
goto MENU

:OPEN_WEBSITES
echo Opening websites...
start "" "https://github.com/praveenverma96/"
start "" "https://www.instagram.com/ethidoxtv"
start "" "https://www.youtube.com/@ethidoxtv"
start "" "https://www.linkedin.com/in/0x00153"
pause
goto MENU

:OPEN_EXE
echo Opening programs...
start "" "C:\Path\to\Program1.exe"
start "" "C:\Path\to\Program2.exe"
pause
goto MENU

:COPY_FOLDER
echo Copying folder with timestamp...
set "src=Work"
set "dest=Backup"
for /f "tokens=1-4 delims=/ " %%a in ('date /t') do (
    set day=%%a
    set month=%%b
    set date=%%c
    set year=%%d
)
for /f "tokens=1-2 delims=: " %%a in ('time /t') do (
    set hour=%%a
    set minute=%%b
)
set "timestamp=%year%-%month%-%date%_%hour%-%minute%"
set "newfolder=%dest%\Work_%timestamp%"
xcopy "%src%" "%newfolder%" /E /I /Y
echo Folder copied to %newfolder%
pause
goto MENU

:RUN_PYTHON
echo Running Python script...
python "C:\Path\to\your_script.py"
pause
goto MENU