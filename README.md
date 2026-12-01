# CourseLauncher

A small native Windows (Win32) GUI that lists your interactive course scripts
and runs them. Built for the `*-mastery.py` / `*-course.py` style lessons that
share `mastery_engine.py`, plus `.md` / `.txt` guides and optional `.js` lessons.

## What it does

- Scans a folder for `.py`, `.js`, `.md`, `.txt`.
- **Launch** (or double-click / Enter) on a `.py` file runs `python script.py`
  in its **own console window**.
- `.js` files run with `node`.
- `.md` / `.txt` guides open in your default editor/viewer.
- Detects Python (`py -3`, then `python`) and Node (`node`) from PATH.
- Sets the child process working directory to the script folder, so
  `from mastery_engine import ...` keeps working.
- On first run, writes `%LOCALAPPDATA%\CourseLauncher\pysupport\sitecustomize.py`
  and adds it to `PYTHONPATH` so ANSI colors and screen-clearing work on the
  classic Windows 10 console too (Windows 11 / Windows Terminal already do).
- Remembers the last folder in `CourseLauncher.ini` next to the exe.

## Requirements

- Windows 10 or 11.
- **Python 3** for `.py` courses: https://www.python.org/downloads/windows/
  (tick **"Add python.exe to PATH"** during install).
- Optional **Node.js** for `.js` courses: https://nodejs.org/
- To build: Visual Studio 2019/2022 (C++ workload) **or** MinGW-w64.

## Build

### Option A - MSVC (recommended)

1. Open **"x64 Native Tools Command Prompt for VS 2022"**.
2. `cd` into this folder.
3. Run:

   ```bat
   build_msvc.bat
   ```

You get `CourseLauncher.exe`.

### Option B - MinGW-w64

With `g++` and `windres` in PATH (MSYS2 "MSYS2 MinGW x64" shell, or w64devkit):

```bat
build_mingw.bat
```

## Use

1. Copy `CourseLauncher.exe` into the folder that has your courses, **or**
   run it anywhere and click **Browse...** to pick that folder.
2. Pick a course and click **Launch** (or double-click it / press Enter).
3. **Refresh** (F5) rescans the folder; **Open Folder** opens it in Explorer.

## Files

| File | Purpose |
|------|---------|
| `main.cpp` | The whole application (Win32 GUI + launcher). |
| `app.manifest` | Visual styles, DPI awareness, Windows 10/11 support. |
| `app.rc` | Embeds the manifest into the exe. |
| `build_msvc.bat` | Build with Visual Studio. |
| `build_mingw.bat` | Build with MinGW-w64. |

## Troubleshooting

- **"Python 3 was not found"** - install Python 3 with "Add to PATH" enabled,
  then click Refresh. (The app also tries the `py` launcher.)
- **Windows SmartScreen warning** on the exe you built yourself is normal for
  unsigned binaries; choose *More info -> Run anyway*.
- **Colors look like `←[2J` garbage** - the launcher handles this, but make sure
  the `PYTHONPATH`/`sitecustomize.py` file was created under
  `%LOCALAPPDATA%\CourseLauncher\pysupport`.
- **A course needs a different working folder** - this launcher always starts
  scripts in the folder you selected in the window.
