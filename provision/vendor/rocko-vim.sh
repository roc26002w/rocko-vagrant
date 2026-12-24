#!/usr/bin/env bash

ROCKO_VIM_PATH="${HOME_PATH}/code/rocko-vim"

git clone --branch macos git@github.com:roc26002w/rocko-vim.git "${ROCKO_VIM_PATH}"
mkdir -p "${HOME_PATH}/.config"

# zsh
mkdir -p "${HOME_PATH}/.oh-my-zsh/custom/themes"
ln -sf "${ROCKO_VIM_PATH}/oh-my-zsh/.zshrc" "${HOME_PATH}/.zshrc"
ln -sf "${ROCKO_VIM_PATH}/oh-my-zsh/.theme" "${HOME_PATH}/.oh-my-zsh/custom/themes/.theme"

# tmux
ln -sf "${ROCKO_VIM_PATH}/tmux/.tmux.conf" "${HOME_PATH}/.tmux.conf"

# git
ln -sf "${ROCKO_VIM_PATH}/git/.gitconfig" "${HOME_PATH}/.gitconfig"
# .gitconfig 會讀取 ~/.config/git 內的 .gitignore_global 與 .gitmessage.txt
ln -sfn "${ROCKO_VIM_PATH}/git" "${HOME_PATH}/.config/git"

# nvim
ln -sfn "${ROCKO_VIM_PATH}/neovim/.config/nvim" "${HOME_PATH}/.config/nvim"

# tig
ln -sf "${ROCKO_VIM_PATH}/tig/.tigrc" "${HOME_PATH}/.tigrc"

# neovim plug
sh -c 'curl -fLo "${XDG_DATA_HOME:-$HOME_PATH/.local/share}"/nvim/site/autoload/plug.vim --create-dirs \
  https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim'

# gemini cli
mkdir -p "${HOME_PATH}/.gemini"
ln -sf "${ROCKO_VIM_PATH}/ai-tools/gemini/GEMINI.md" "${HOME_PATH}/.gemini/GEMINI.md"
ln -sf "${ROCKO_VIM_PATH}/ai-tools/gemini/settings/settings.json" "${HOME_PATH}/.gemini/settings.json"

# agy (antigravity cli)
mkdir -p "${HOME_PATH}/.gemini/antigravity-cli"
ln -sf "${ROCKO_VIM_PATH}/ai-tools/gemini/antigravity-cli/keybindings.json" "${HOME_PATH}/.gemini/antigravity-cli/keybindings.json"
# settings.json 會被 agy 寫入本機信任路徑，只複製不連結，避免寫回 repo
[ -e "${HOME_PATH}/.gemini/antigravity-cli/settings.json" ] \
  || cp "${ROCKO_VIM_PATH}/ai-tools/gemini/antigravity-cli/settings.json" "${HOME_PATH}/.gemini/antigravity-cli/settings.json"

# yazi
ln -sfn "${ROCKO_VIM_PATH}/yazi" "${HOME_PATH}/.config/yazi"

# cmux
ln -sfn "${ROCKO_VIM_PATH}/cmux" "${HOME_PATH}/.config/cmux"

# claude code
mkdir -p "${HOME_PATH}/.claude"
# superpowers 子模組使用 SSH 網址，改走 HTTPS 以免新機器沒有 SSH key
git -C "${ROCKO_VIM_PATH}" -c url."https://github.com/".insteadOf="git@github.com:" submodule update --init ai-tools/agents/skills/superpowers
ln -sf "${ROCKO_VIM_PATH}/ai-tools/claude/CLAUDE.md" "${HOME_PATH}/.claude/CLAUDE.md"
ln -sfn "${ROCKO_VIM_PATH}/ai-tools/agents/skills/superpowers/skills" "${HOME_PATH}/.claude/skills"

# ccstatusline
ln -sfn "${ROCKO_VIM_PATH}/ai-tools/claude/ccstatusline" "${HOME_PATH}/.config/ccstatusline"

# 啟用 statusLine：只寫入這個欄位，保留 settings.json 其他內容
CLAUDE_SETTINGS="${HOME_PATH}/.claude/settings.json"
[ -s "${CLAUDE_SETTINGS}" ] || echo '{}' > "${CLAUDE_SETTINGS}"
CLAUDE_SETTINGS_TMP="$(mktemp)"
jq '.statusLine = {type: "command", command: "npx -y ccstatusline@latest", padding: 0}' \
  "${CLAUDE_SETTINGS}" > "${CLAUDE_SETTINGS_TMP}" && cat "${CLAUDE_SETTINGS_TMP}" > "${CLAUDE_SETTINGS}"
rm -f "${CLAUDE_SETTINGS_TMP}"
