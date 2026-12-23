#!/usr/bin/env bash

# Install Homebrew
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

# https://github.com/shivammathur/homebrew-php
brew tap shivammathur/php

brew update

brew install --cask iterm2
brew install --cask raycast
brew install --cask orbstack
brew install --cask anydesk
brew install fzf
brew install nvm
brew install php
brew install tmux
brew install php@8.4
# p10k configure
brew install powerlevel10k
brew install neovim
brew install pyenv
brew install icdiff
brew install ctags
brew install zsh-syntax-highlighting

# gemini cli
# https://gemini-cli.gh.miniasp.com/cli/
brew install gemini-cli

# yazi
brew install ffmpeg-full sevenzip poppler fd ripgrep zoxide resvg imagemagick-full font-symbols-only-nerd-font
brew link ffmpeg-full imagemagick-full -f --overwrite
brew install yazi --HEAD

# cmux
brew install cmux

# claude (desktop app) / claude code (CLI)
brew install --cask claude
brew install --cask claude-code@latest

# ccstatusline 沒有 brew 套件，由 Claude Code 的 statusLine 以 `npx -y ccstatusline@latest` 執行

# glab
brew install glab

# orca
brew install --cask stablyai/orca/orca

# rocko-vim.sh 寫入 Claude Code 設定時使用
brew install jq

# agy (Google Antigravity CLI)
brew install --cask antigravity-cli
