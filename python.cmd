@echo off
set "need_help="
for %%A in (%*) do (
  if /I "%%~A"=="/h" set "need_help=1"
  if /I "%%~A"=="/help" set "need_help=1"
)
if defined need_help (
  echo Usage: python [args]
  echo Runs WSL python3.14 with the provided arguments.
  echo Example: python -V
  echo Example: python -m pip -V
  exit /b 0
)
wsl.exe -e bash -lc "python3.14 \"$@\"" -- %*
