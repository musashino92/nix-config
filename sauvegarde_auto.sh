#!/bin/bash
cd ~/.config/nix || exit 1
sudo darwin-rebuild switch --flake ~/.config/nix#my-macbook && \
git add -A && \
git commit -m "Auto-backup macOS $(date '+%Y-%m-%d %H:%M')" 2>/dev/null && \
git push origin main
