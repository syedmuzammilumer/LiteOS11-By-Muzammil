@echo off
reg import "C:\LiteOS_Boot\LiteOS_Boost.reg"
reg import "C:\LiteOS_Boot\DarkMode.reg"

takeown /f "C:\Windows\Web\Wallpaper\Windows\img0.jpg" /a
icacls "C:\Windows\Web\Wallpaper\Windows\img0.jpg" /grant Administrators:F
copy /y "C:\LiteOS_Boot\img0.jpg" "C:\Windows\Web\Wallpaper\Windows\img0.jpg"

takeown /f "C:\Windows\Web\Screen\img100.jpg" /a
icacls "C:\Windows\Web\Screen\img100.jpg" /grant Administrators:F
copy /y "C:\LiteOS_Boot\img100.jpg" "C:\Windows\Web\Screen\img100.jpg"

RUNDLL32.EXE user32.dll,UpdatePerUserSystemParameters ,1 ,True

powershell -ExecutionPolicy Bypass -WindowStyle Hidden -Command "Add-Type -AssemblyName System.Windows.Forms,System.Drawing; $img=[System.Drawing.Image]::FromFile('C:\LiteOS_Boot\splash.jpg'); $f=New-Object Windows.Forms.Form; $f.FormBorderStyle='None'; $f.StartPosition='CenterScreen'; $f.TopMost=$true; $f.Width=960; $f.Height=540; $pb=New-Object Windows.Forms.PictureBox; $pb.Image=$img; $pb.SizeMode='StretchImage'; $pb.Dock='Fill'; $f.Controls.Add($pb); $t=New-Object Windows.Forms.Timer; $t.Interval=3500; $t.Add_Tick({$f.Close()}); $t.Start(); [void]$f.ShowDialog(); $img.Dispose()"

rd /s /q "C:\LiteOS_Boot"
del /f /q "%~f0"
