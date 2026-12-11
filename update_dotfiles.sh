#! /usr/bin/env bash

# Get directory of where script is located
# https://stackoverflow.com/questions/59895/getting-the-source-directory-of-a-bash-script-from-within
DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

# Copy ZSH material theme and .zshrc
mkdir $DIR/zsh
cp ~/.zshrc $DIR/zsh/zshrc_$(hostname)
cp ~/.oh-my-zsh/themes/materialshell.zsh-theme $DIR/zsh/

# Copy .gitconfig
mkdir $DIR/git
cp ~/.gitconfig $DIR/git/gitconfig_$(hostname)

# Copy tmux config
mkdir $DIR/tmux
cp ~/.tmux.conf $DIR/tmux/tmux.conf
