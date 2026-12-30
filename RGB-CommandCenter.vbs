' Runs RGB-CommandCenter.ps1 without a PowerShell console window.
' Arguments are passed on (for example -Action Off); then it waits and returns the exit code.
Set fso = CreateObject("Scripting.FileSystemObject")
dir = fso.GetParentFolderName(WScript.ScriptFullName)
args = ""
For Each a In WScript.Arguments
  args = args & " " & a
Next
command = "powershell.exe -NoProfile -ExecutionPolicy Bypass -STA -WindowStyle Hidden -File """ & dir & "\RGB-CommandCenter.ps1""" & args
WScript.Quit CreateObject("WScript.Shell").Run(command, 0, args <> "")
