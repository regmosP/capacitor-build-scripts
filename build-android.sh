#!/bin/bash
cd android
./gradlew clean
./gradlew assembleDebug
if [ $? -eq 0 ]; then
    open app/build/outputs/apk/debug/ || xdg-open app/build/outputs/apk/debug/
else
    echo error
    read -n 1
fi