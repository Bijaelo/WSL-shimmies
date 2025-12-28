@echo off
wsl.exe -e bash -lc "sudo python3.14 -m pip \"$@\"" -- %*