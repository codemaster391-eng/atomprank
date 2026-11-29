@echo off
for /L %%i in (1,1,10) do (
    powershell -NoProfile -Command "[System.Windows.Forms.MessageBox]::Show('YOU HAVE BEEN HACKED!','WARNING')"
)
exit
