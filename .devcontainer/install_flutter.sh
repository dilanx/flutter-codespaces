#!/bin/bash
# 'set -e'를 제거하여 스크립트가 유연하게 끝까지 실행되도록 합니다.

echo "Updating package lists..."
sudo apt-get update -y

# --- 1. Flutter Doctor 의존성 설치 (Chrome 포함) ---
echo "Installing Chrome, Ninja, GTK, and other dependencies..."
# sudo를 추가합니다.
sudo apt-get install -y wget libxss1 libappindicator1 libindicator7 ninja-build libgtk-3-dev mesa-utils
# Chrome 설치 (sudo 추가)
wget https://dl.google.com/linux/direct/google-chrome-stable_current_amd64.deb
sudo apt install -y ./google-chrome-stable_current_amd64.deb || true
rm google-chrome-stable_current_amd64.deb
echo "Chrome & dependencies installation complete."

# --- 2. Flutter 설치 ---
echo "Cloning Flutter SDK..."
# 이미 폴더가 있으면 clone을 건너뛰도록 수정 (최적화)
if [ ! -d "/workspaces/flutter-sdk" ]; then
    git clone https://github.com/flutter/flutter.git -b stable /workspaces/flutter-sdk
else
    echo "Flutter SDK directory already exists. Skipping clone."
fi

# /home/vscode 대신 $HOME (즉, /home/codespace)을 사용합니다.
echo 'export PATH="$PATH:/workspaces/flutter-sdk/bin"' >> $HOME/.bashrc
export PATH="$PATH:/workspaces/flutter-sdk/bin"
echo "Running flutter precache..."
# 'su vscode'를 제거하고 'codespace' 사용자로 바로 실행합니다.
flutter precache
echo "Flutter installation complete."

# --- 3. uv 설치 ---
echo "Installing uv using pip..."
# 'su vscode'를 제거하고 'codespace' 사용자로 바로 설치
python3 -m pip install --user uv
# $HOME을 사용합니다.
echo 'export PATH="$PATH:$HOME/.local/bin"' >> $HOME/.bashrc
export PATH="$PATH:$HOME/.local/bin" 
echo "Verifying uv installation..."
uv --version

# --- 4. 기타 도구 설치 ---
# .bashrc를 현 스크립트에 적용 (uv 경로 인식)
source $HOME/.bashrc

echo "Installing @google/gemini-cli (via npm)..."
# sudo를 추가합니다.
sudo npm install -g @google/gemini-cli

echo "Installing @github/spec-kit (via uv)..."
# 'su vscode'를 제거합니다.
uv tool install --from git+https://github.com/github/spec-kit.git specify-cli || true

# --- 5. Flutter 프로젝트 의존성 설치 ---
echo "Setting permissions and running flutter pub get..."
# 사용자를 'vscode'에서 'codespace'로 변경합니다.
sudo chown -R codespace:codespace /workspaces/flutter-codespaces
# 'su vscode'를 제거합니다.
cd /workspaces/flutter-codespaces && flutter pub get

echo "All tools installation complete. Running flutter doctor..."
flutter doctor