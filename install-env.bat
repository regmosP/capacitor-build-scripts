@echo off
setlocal

set "JDK_URL=https://download.oracle.com/java/21/latest/jdk-21_windows-x64_bin.msi"
set "GRADLE_URL=https://services.gradle.org/distributions/gradle-8.5-bin.zip"
set "INSTALL_DIR=C:\AndroidDevTools"

echo [*] 创建安装目录: %INSTALL_DIR%
if not exist "%INSTALL_DIR%" mkdir "%INSTALL_DIR%"

:: --- 下载并安装 JDK ---
echo [*] 正在下载 JDK 21...
powershell -Command "Invoke-WebRequest -Uri '%JDK_URL%' -OutFile '%INSTALL_DIR%\jdk_installer.msi'"
if %ERRORLEVEL% NEQ 0 goto error

echo [*] 正在安装 JDK...
msiexec.exe /i "%INSTALL_DIR%\jdk_installer.msi" /quiet /qn
if %ERRORLEVEL% NEQ 0 goto error

echo [*] 正在下载 Gradle...
powershell -Command "Invoke-WebRequest -Uri '%GRADLE_URL%' -OutFile '%INSTALL_DIR%\gradle.zip'"
if %ERRORLEVEL% NEQ 0 goto error

echo [*] 正在解压 Gradle...
powershell -Command "Expand-Archive -Path '%INSTALL_DIR%\gradle.zip' -DestinationPath '%INSTALL_DIR%' -Force"

echo [*] 配置环境变量...
setx JAVA_HOME "C:\Program Files\Java\jdk-21"
for /d %%i in ("%INSTALL_DIR%\gradle-*") do set "GRADLE_HOME=%%i"
setx GRADLE_HOME "%GRADLE_HOME%"

echo [*] 正在将路径加入 Path...
powershell -Command "[Environment]::SetEnvironmentVariable('Path', $env:Path + ';C:\Program Files\Java\jdk-21\bin;' + '%GRADLE_HOME%\bin', 'User')"

echo ========================================
echo 安装完成
echo ========================================
pause
exit

:error
echo error
pause
exit