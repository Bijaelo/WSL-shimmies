# WSL Python Shims

This repository contains Windows .cmd shims that forward Python and venv workflows to WSL using `wsl.exe`. They are designed for a source-built `python3.14` inside WSL. For information regarding how to install python3.14 see [this blog](https://linuxcapable.com/install-python-3-14-on-ubuntu-linux/#Compile_Python_314_from_Source_on_Ubuntu). 

Usage highlights:
- `python` and `py` run WSL `python3.14` with forwarded arguments.
- `pip` runs `python3.14 -m pip` in WSL.
- `spip` runs `sudo python3.14 -m pip` in WSL.
- `venv` creates a venv with `--without-pip`, then bootstraps pip via `get-pip.py`.
- `activate-venv` opens a WSL bash session with a venv activated.
- `venv-run` runs a single command inside a venv.
- `vpy` and `vpython` run `python` inside a venv. If the path points to a project folder, they fall back to `.venv` inside that folder.
- `attach` updates the user PATH to include `%USERPROFILE%\\bin`.

All scripts support `/h` or `/help` for usage text. Some also accept `-h` or `--help` where noted in the script.

Prerequisites:
- WSL is installed and reachable via `wsl.exe`.
- `python3.14` exists in WSL.
- `%USERPROFILE%\\bin` is on your Windows PATH.

Files:
- `activate-venv.cmd`
- `attach.cmd`
- `attach.ps1`
- `pip.cmd`
- `py.cmd`
- `python.cmd`
- `spip.cmd`
- `venv-run.cmd`
- `venv.cmd`
- `vpy.cmd`
- `vpython.cmd`
