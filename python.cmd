@echo off
wsl.exe -e bash -lc "python3.14 \"$@\"" -- %*