#!/usr/bin/env bash
set -euo pipefail

# 1. Update package lists and install tools
sudo apt update
sudo apt install -y neovim fzf fd-find eza ripgrep bat build-essential

# 2. Symlink fdfind -> fd in /usr/local/bin so you can call `fd` directly
sudo ln -sf "$(command -v fdfind)" /usr/local/bin/fd

# 3. Verify installations
echo "--- Installed Versions ---"
fzf --version
fd --version
batcat --version
eza --version | head -n 1
rg --version | head -n 1
