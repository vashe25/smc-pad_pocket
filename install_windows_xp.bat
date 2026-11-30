@echo off
chcp 65001 > nul
setlocal

set "SOURCE=%~dp0remote"
set "REMOTE_MAPS=C:\Documents and Settings\All Users\Application Data\Propellerhead Software\Remote\Maps\M-Vave"
set "LUA_CODECS=C:\Documents and Settings\All Users\Application Data\Propellerhead Software\Remote\Codecs\Lua Codecs\M-Vave"

echo ================================================
echo   Installing M-Vave SMC-PAD Poket Remote Codec
echo ================================================
echo.

if not exist "%SOURCE%" (
    echo ERROR: Source folder not found:
    echo %SOURCE%
    pause
    exit /b 1
)

if not exist "%REMOTE_MAPS%" mkdir "%REMOTE_MAPS%"
if not exist "%LUA_CODECS%" mkdir "%LUA_CODECS%"

copy /Y "%SOURCE%\*.remotemap" "%REMOTE_MAPS%\"
copy /Y "%SOURCE%\*.luacodec" "%LUA_CODECS%\"
copy /Y "%SOURCE%\*.lua" "%LUA_CODECS%\"
copy /Y "%SOURCE%\*.png" "%LUA_CODECS%\"

echo.
echo ================================================
echo   Installation completed!
echo ================================================
exit /b
