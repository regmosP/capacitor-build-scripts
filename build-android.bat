@echo off
cd android
call ./gradlew clean
call ./gradlew assembleDebug
if %ERRORLEVEL% EQU 0 (
    start "" "app\build\outputs\apk\debug\"
) else (
    echo error
    pause
)
exit@echo off
cd android
call ./gradlew clean
call ./gradlew assembleDebug
if %ERRORLEVEL% EQU 0 (
    start "" "app\build\outputs\apk\debug\"
) else (
    echo error
    pause
)
exit