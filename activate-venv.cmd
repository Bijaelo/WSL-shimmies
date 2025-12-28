@echo off
wsl.exe -e bash -lc "set -euo pipefail; if [ $# -lt 1 ]; then echo 'Usage: activate-venv <path-to-venv>'; exit 2; fi; venv_linux=$(wslpath -a \"$1\"); source \"$venv_linux/bin/activate\"; exec bash" -- %*
