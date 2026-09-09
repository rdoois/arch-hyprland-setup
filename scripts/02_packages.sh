#!/bin/bash

packages=(
    asdf-vm bat bottom brave-bin curl dnsutils docker docker-buildx docker-compose eza fastfetch
    fish fzf glow hypridle hyprlauncher hyprlock hyprpaper hyprshot kitty lazygit less neovim
    noto-fonts-emoji openssh pavucontrol ripgrep starship the_silver_searcher timeshift
    tk tldr tmux ttf-jetbrains-mono-nerd unzip waybar wev wget wl-clipboard yq zip
)

yay -Syq --noconfirm

for pkg in "${packages[@]}"; do
    yay -Sq --noconfirm --needed $pkg
done
