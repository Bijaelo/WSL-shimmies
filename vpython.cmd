@echo off
set "need_help="
for %%A in (%*) do (
  if /I "%%~A"=="/h" set "need_help=1"
  if /I "%%~A"=="/help" set "need_help=1"
)
if defined need_help (
  echo Usage: vpython ^<path-to-venv^> [python-args]
  echo Runs python inside the specified venv.
  echo Example: vpython %USERPROFILE%\project\.venv -m pip -V
  exit /b 0
)
wsl.exe -e bash -lc "set -euo pipefail; if [ $# -lt 1 ]; then echo 'Usage: vpython <path-to-venv> [python-args]'; exit 2; fi; venv_arg=$1; shift; venv_linux=$(wslpath -a \"$venv_arg\"); if [ -f \"$venv_linux/bin/activate\" ]; then :; elif [ -f \"$venv_linux/.venv/bin/activate\" ]; then venv_linux=\"$venv_linux/.venv\"; else echo 'Error: no venv found at path or .venv subfolder.'; exit 2; fi; source \"$venv_linux/bin/activate\"; python \"$@\"" -- %*
