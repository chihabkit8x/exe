@echo off
rem Usage: build_windows.bat "C:\path\to\Godot_console.exe"
rem Needs the matching export templates (Editor > Manage Export Templates).
if "%~1"=="" (
  echo Give the path to the Godot console executable.
  exit /b 1
)
cd /d "%~dp0"
"%~1" --headless --path . --import || exit /b 1
"%~1" --headless --path . res://tests/test_runner.tscn || exit /b 1
if not exist build mkdir build
"%~1" --headless --path . --export-release "Windows Desktop" build\AurelianFrontier.exe || exit /b 1
echo Built build\AurelianFrontier.exe
