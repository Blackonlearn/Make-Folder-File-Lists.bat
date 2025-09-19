@echo off
setlocal enabledelayedexpansion

:: Get the folder where this batch file is placed
set "target=%~dp0"
set "target=%target:~0,-1%"

:: Get folder name only
for %%a in ("%target%") do set "foldername=%%~nxa"

:: Create new file
(
    echo === Folders ===
    dir /b /ad "%target%"
    echo.
    echo === Files ===
    dir /b /a-d "%target%"
) > "%target%\%foldername%_folder_list.txt"

echo File list created: %foldername%_folder_list.txt
pause
