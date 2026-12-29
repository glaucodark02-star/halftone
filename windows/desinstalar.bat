@echo off
title Desinstalar Halftone
del "%USERPROFILE%\Desktop\Halftone.lnk" 2>nul
del "%APPDATA%\Microsoft\Windows\Start Menu\Programs\Halftone.lnk" 2>nul
rmdir /s /q "%LOCALAPPDATA%\Halftone"
echo Halftone removido.
pause
