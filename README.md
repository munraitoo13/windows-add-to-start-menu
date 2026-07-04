# Add to Start Menu

Adds a Windows context menu item that creates a Start Menu shortcut for any file or folder.

Tested on Windows 11.

## Features

- Right-click any file or folder
- Choose **Add to Start Menu**
- Prompt asks for shortcut name
- Creates `.lnk` shortcut in the user's Start Menu Programs folder
- Works without hardcoded usernames
- Hidden PowerShell execution through VBS wrapper
- Best-effort automatic "Pin to Start" attempt

> Note: Windows 11 may block automatic pinning to the Start front page. The shortcut will still appear in Start Menu search and All apps.

## Files

```txt
Add-ToStartMenu.ps1
Add-ToStartMenu.vbs
Install.ps1
README.md
```

Keep these files in the same folder.

Recommended location:

```txt
%LOCALAPPDATA%\StartMenuTools
```

Example:

```txt
C:\Users\YourName\AppData\Local\StartMenuTools
```

## Install

Open PowerShell in the folder containing the files and run:

```powershell
powershell.exe -ExecutionPolicy Bypass -File .\Install.ps1
```

Then restart Explorer:

```powershell
taskkill /f /im explorer.exe
start explorer.exe
```

## Usage

Right-click any file or folder:

```txt
Show more options → Add to Start Menu
```

Enter the shortcut name.

The shortcut will be created in:

```txt
%APPDATA%\Microsoft\Windows\Start Menu\Programs
```

## Uninstall

Open PowerShell in the same folder and run:

```powershell
powershell.exe -ExecutionPolicy Bypass -File .\Install.ps1 -Uninstall
```

Then restart Explorer:

```powershell
taskkill /f /im explorer.exe
start explorer.exe
```

## Notes

On Windows 11, the item may appear under:

```txt
Show more options
```

If using a custom shell like Nilesoft Shell, add a custom entry that calls:

```txt
wscript.exe "path\to\Add-ToStartMenu.vbs" "selected-file-or-folder-path"
```