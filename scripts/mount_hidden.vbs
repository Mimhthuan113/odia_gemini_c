' VBScript to run GDMount hidden
' Usage: Double click this file to mount the drive without a console window.

Set objShell = WScript.CreateObject("WScript.Shell")
' Run the PowerShell script with WindowStyle Hidden
' 0 - Hidden, True - Wait for completion
objShell.Run "powershell.exe -WindowStyle Hidden -File ""d:\odia\scripts\mount.ps1""", 0, False
