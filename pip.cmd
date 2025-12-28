@echo off
set "need_help="
for %%A in (%*) do (
  if /I "%%~A"=="/h" set "need_help=1"
  if /I "%%~A"=="/help" set "need_help=1"
)
if defined need_help (
  echo Usage: pip [pip-args]
  echo Runs WSL python3.14 -m pip with the provided arguments.
  echo Example: pip install requests
  exit /b 0
)
wsl.exe -e bash -lc "python3.14 -m pip \"$@\"" -- %*
