#!/usr/bin/env bash

installed=false
if command -v code >/dev/null 2>&1; then
    installed=true
fi

wget https://update.code.visualstudio.com/latest/linux-x64/stable -O /tmp/vscode.tar.gz
version=$(curl -Ls -w '%{url_effective}\n' -o /dev/null https://github.com/microsoft/vscode/releases/latest | sed -n -E 's/.*([0-9]+\.[0-9]+\.[0-9]+)/\1/p')
version_hash=$(curl https://update.code.visualstudio.com/api/versions/$version/linux-x64/stable | jq -r '.sha256hash')
sha256sum -c <(echo "$version_hash  /tmp/vscode.tar.gz")
tar -xzf /tmp/vscode.tar.gz -C /tmp
if [[ $installed == false ]]; then
    mv /tmp/VSCode-linux-x64 $HOME/.software/vscode
    export PATH="$HOME/.software/vscode/bin:$PATH"
    echo "Remember to add $HOME/.software/vscode/bin to the path"
    mkdir -p "$HOME/.local/share/applications"
    cat << EOF > $HOME/.local/share/applications/code.desktop
[Desktop Entry]
Name=Visual Studio Code
Comment=Code Editing. Redefined.
Exec=$HOME/.software/vscode/bin/code --unity-launch %F
Icon=$HOME/.software/vscode/resources/app/resources/linux/code.png
Type=Application
StartupNotify=true
StartupWMClass=Code
Categories=Development;IDE;
MimeType=text/plain;inode/directory;
Actions=new-window;

[Desktop Action new-window]
Name=New Window
Exec=$HOME/.software/vscode/bin/code --new-window %F
Icon=$HOME/.software/vscode/resources/app/resources/linux/code.png
EOF
    update-desktop-database $HOME/.local/share/applications
else
    rm -rf $HOME/.software/vscode
    mv /tmp/VSCode-linux-x64 $HOME/.software/vscode
fi
