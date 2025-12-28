@echo off
set "need_script_help="
set "need_python_help="
for %%A in (%*) do (
  if /I "%%~A"=="-h" set "need_python_help=1"
  if /I "%%~A"=="--help" set "need_python_help=1"
  if /I "%%~A"=="/h" set "need_script_help=1"
  if /I "%%~A"=="/help" set "need_script_help=1"
)
if defined need_script_help (
  echo Usage: venv ^<path-to-venv^>
  echo Creates a venv in WSL with --without-pip, then bootstraps pip.
  echo Example: venv %USERPROFILE%\project\.venv
  exit /b 0
)
if defined need_python_help (
  wsl.exe -e bash -lc "python3.14 -m venv --help"
  exit /b %ERRORLEVEL%
)
wsl.exe -e sudo bash -lc "set -euo pipefail; if [ $# -lt 1 ]; then echo 'Usage: venv <path-to-venv>'; exit 2; fi; venv_win=$1; venv_linux=$(wslpath -a \"$venv_win\"); python3.14 -m venv --without-pip \"$venv_linux\"; cd \"$venv_linux\"; wget -q https://bootstrap.pypa.io/get-pip.py; \"$venv_linux/bin/python\" get-pip.py; rm -f get-pip.py" -- %*
