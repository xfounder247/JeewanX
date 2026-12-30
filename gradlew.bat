@echo off
setlocal
set VERSION=9.6.0
set ROOT=%USERPROFILE%\.gradle\jeevanx-gradle
set GRADLE_HOME=%ROOT%\gradle-%VERSION%
if not exist "%GRADLE_HOME%\bin\gradle.bat" (
  if not exist "%ROOT%" mkdir "%ROOT%"
  echo Downloading Gradle %VERSION% (first run only)...
  powershell -NoProfile -ExecutionPolicy Bypass -Command "Invoke-WebRequest 'https://services.gradle.org/distributions/gradle-%VERSION%-bin.zip' -OutFile '%ROOT%\gradle.zip'; Expand-Archive -Force '%ROOT%\gradle.zip' '%ROOT%'"
)
call "%GRADLE_HOME%\bin\gradle.bat" %*
