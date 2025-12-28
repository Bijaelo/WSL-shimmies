@echo off
set "need_help="
for %%A in (%*) do (
  if /I "%%~A"=="/h" set "need_help=1"
  if /I "%%~A"=="/help" set "need_help=1"
)
if defined need_help (
  echo Usage: activate-venv ^<path-to-venv^>
  echo Starts an interactive WSL bash session with the venv activated.
  echo Example: activate-venv %USERPROFILE%\project\.venv
  exit /b 0
)
wsl.exe -e bash -lc "set -euo pipefail; if [ $# -lt 1 ]; then echo 'Usage: activate-venv <path-to-venv>'; exit 2; fi; venv_linux=$(wslpath -a \"$1\"); source \"$venv_linux/bin/activate\"; exec bash" -- %*
