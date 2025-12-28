@echo off
set "need_help="
for %%A in (%*) do (
  if /I "%%~A"=="/h" set "need_help=1"
  if /I "%%~A"=="/help" set "need_help=1"
)
if defined need_help (
  echo Usage: spip [pip-args]
  echo Runs WSL sudo python3.14 -m pip with the provided arguments.
  echo Example: spip install requests
  exit /b 0
)
wsl.exe -e bash -lc "sudo python3.14 -m pip \"$@\"" -- %*
