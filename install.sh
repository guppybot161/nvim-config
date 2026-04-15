#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "==> Installing nvim"
sudo snap install nvim --classic

echo "==> Installing system deps"
sudo apt update -qq
sudo apt install -y git ripgrep fd-find nodejs npm python3-pip

echo "==> Symlinking config"
mkdir -p ~/.config
ln -sfn "$REPO_DIR/nvim" ~/.config/nvim

echo ""
echo "==> Done. Next steps:"
echo "    1. Open nvim — lazy.nvim will self-install on first launch"
echo "    2. Run :MasonInstall pyright ts_ls marksman inside nvim"
