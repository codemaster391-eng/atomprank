@echo off
for /L %%i in (1,1,10) do (
    mshta "javascript:alert('YOU HAVE BEEN HACKED!');close();"
)
exit
