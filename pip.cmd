@echo off
wsl.exe -e bash -lc "python3.14 -m pip \"$@\"" -- %*