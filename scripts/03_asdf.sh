#!/bin/bash

declare -A plugins=(
    ["awscli"]="latest"
    ["golang"]="latest"
    ["java"]="openjdk-26.0.2"
    ["kops"]="latest"
    ["kubectl"]="latest"
    ["maven"]="latest"
    ["minikube"]="latest"
    ["nodejs"]="latest"
    ["python"]="latest"
)

for plugin in "${!plugins[@]}"; do
    version=${plugins[$plugin]}
    asdf plugin add $plugin
    asdf install $plugin $version
    asdf set -u $plugin $version
done

asdf completion fish > ~/.config/fish/completions/asdf.fish
