@echo off
set "need_help="
for %%A in (%*) do (
  if /I "%%~A"=="/h" set "need_help=1"
  if /I "%%~A"=="/help" set "need_help=1"
)
if defined need_help (
  echo Usage: venv-run ^<path-to-venv^> ^<command^> [args]
  echo Runs a single command inside the activated venv.
  echo Example: venv-run %USERPROFILE%\project\.venv python -V
  echo Example: venv-run %USERPROFILE%\project\.venv pip install requests
  exit /b 0
)
wsl.exe -e bash -lc "set -euo pipefail; if [ $# -lt 2 ]; then echo 'Usage: venv-run <path-to-venv> <command> [args]'; exit 2; fi; venv_linux=$(wslpath -a \"$1\"); shift; source \"$venv_linux/bin/activate\"; \"$@\"" -- %*
