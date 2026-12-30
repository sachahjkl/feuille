@echo off
rem Shortcut: build.bat [debug|release] is feuilletool build.
rem Every other step: build\feuilletool.exe <command> (help lists them).
cd /d "%~dp0"
if not exist build mkdir build
formula build --emit obj --target windows --collection trame=ext/trame/src --collection vendor=ext/trame/vendor tools\feuilletool -o build\feuilletool.obj
if errorlevel 1 exit /b 1
lld-link build\feuilletool.obj kernel32.lib user32.lib advapi32.lib shell32.lib ws2_32.lib bcrypt.lib ole32.lib winhttp.lib shlwapi.lib ntdll.lib psapi.lib /SUBSYSTEM:CONSOLE /OUT:build\feuilletool.exe
if errorlevel 1 exit /b 1
del /q build\feuilletool.obj
build\feuilletool.exe build %*
