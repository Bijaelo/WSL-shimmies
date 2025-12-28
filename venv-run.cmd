@echo off
wsl.exe -e bash -lc "venv_linux=$(wslpath -a \"$1\"); shift; source \"$venv_linux/bin/activate\"; \"$@\"" -- %*
