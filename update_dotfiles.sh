#! /usr/bin/env bash

# Get directory of where script is located
# https://stackoverflow.com/questions/59895/getting-the-source-directory-of-a-bash-script-from-within
DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

# Copy ZSH material theme, .zshrc and .zshenv
mkdir -p "$DIR/zsh"
cp ~/.zshrc "$DIR/zsh/zshrc_desktop"
cp ~/.zshenv "$DIR/zsh/zshenv"
cp ~/.oh-my-zsh/themes/materialshell.zsh-theme "$DIR/zsh/"

# Copy .gitconfig
mkdir -p "$DIR/git"
cp ~/.gitconfig "$DIR/git/gitconfig"

# Copy the tmux settings for oh-my-tmux (https://github.com/gpakosz/.tmux)
mkdir -p "$DIR/tmux"
cp ~/.tmux.conf.local "$DIR/tmux/tmux.conf.local"

# Copy micro settings
mkdir -p "$DIR/micro"
cp ~/.config/micro/settings.json ~/.config/micro/bindings.json "$DIR/micro/"
