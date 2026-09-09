#!/bin/bash

if [ ! -f "$HOME/.ssh/id_ed25519" ]; then
    ssh-keygen -o -a 100 -t ed25519 -f $HOME/.ssh/id_ed25519 -C "rdoois@jarvis"
fi

if [ ! -f "/usr/local/bin/vi" ]; then
    sudo ln -s $(which nvim) /usr/local/bin/vi
fi

if [ ! -f "/usr/local/bin/vim" ]; then
    sudo ln -s $(which nvim) /usr/local/bin/vim
fi

chsh -s $(which fish)

yay -R $(yay -Qtdq)

git config --global core.editor nvim
git config --global init.defaultBranch main
git config --global user.name "Renato Oliveira"
git config --global user.email "renato.dev.oliveira@gmail.com"

echo "legacy_version_file = yes" > ~/.asdfrc
