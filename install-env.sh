#!/bin/bash

INSTALL_DIR="$HOME/android-dev-tools"
JDK_URL="https://download.oracle.com/java/21/latest/jdk-21_linux-x64_bin.tar.gz"
GRADLE_URL="https://services.gradle.org/distributions/gradle-8.5-bin.zip"


mkdir -p "$INSTALL_DIR"
cd "$INSTALL_DIR" || exit

echo "[*] Downloading JDK 21..."
curl -L "$JDK_URL" -o jdk.tar.gz
if [ $? -ne 0 ]; then echo "error"; exit 1; fi

echo "[*] Extracting JDK..."
tar -xzf jdk.tar.gz
JDK_FOLDER=$(ls -d jdk-21*)

echo "[*] Downloading Gradle 8.5..."
curl -L "$GRADLE_URL" -o gradle.zip
if [ $? -ne 0 ]; then echo "error"; exit 1; fi

echo "[*] Extracting Gradle..."
unzip -q gradle.zip
GRADLE_FOLDER=$(ls -d gradle-8.5*)

SHELL_RC="$HOME/.bashrc"
[[ "$SHELL" == */zsh ]] && SHELL_RC="$HOME/.zshrc"

echo "[*] Configuring Environment Variables in $SHELL_RC..."
{
    echo ""
    echo "# Android Dev Tools"
    echo "export JAVA_HOME=\"$INSTALL_DIR/$JDK_FOLDER\""
    echo "export GRADLE_HOME=\"$INSTALL_DIR/$GRADLE_FOLDER\""
    echo "export PATH=\"\$JAVA_HOME/bin:\$GRADLE_HOME/bin:\$PATH\""
} >> "$SHELL_RC"

echo "========================================"
echo "Success
echo "========================================"