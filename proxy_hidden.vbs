' Starts only the ACHRO proxy, with no window (used by the Windows Startup shortcut).
' Keep this file ASCII only: Windows Script Host misreads UTF-8 Korean text.
Set Sh = CreateObject("WScript.Shell")
Set Fso = CreateObject("Scripting.FileSystemObject")
Sh.CurrentDirectory = Fso.GetParentFolderName(WScript.ScriptFullName)

' Already running on port 7777 -> do nothing
If Sh.Run("cmd /c netstat -ano | findstr "":7777 "" | findstr LISTENING >nul", 0, True) = 0 Then WScript.Quit

' Update code (a failure, e.g. no network yet, is ignored)
Sh.Run "cmd /c git pull origin main >nul 2>&1", 0, True

Sh.Run "cmd /c python proxy.py", 0, False
