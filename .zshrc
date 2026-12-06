# Fast PATH: only include directories that exist (removes ~16 dead paths)
_build_fast_path() {
  local p new_path=""
  for p in $(echo "$PATH" | tr ":" "\n"); do
    [ -d "$p" ] && new_path="${new_path:+$new_path:}$p"
  done
  export PATH="$new_path"
}
_build_fast_path

# Start configuration added by Zim Framework install {{{
#
# User configuration sourced by interactive shells
#

# -----------------
# Zsh configuration
# -----------------

#
# History
#

# Remove older command from the history if a duplicate is to be added.
setopt HIST_IGNORE_ALL_DUPS

#
# Input/output
#

# Set editor default keymap to emacs (`-e`) or vi (`-v`)
bindkey -e

# Prompt for spelling correction of commands.
#setopt CORRECT

# Customize spelling correction prompt.
#SPROMPT='zsh: correct %F{red}%R%f to %F{green}%r%f [nyae]? '

# Remove path separator from WORDCHARS.
WORDCHARS=${WORDCHARS//[\/]}

# --------------------
# Module configuration
# --------------------

#
# git
#

# Set a custom prefix for the generated aliases. The default prefix is 'G'.
#zstyle ':zim:git' aliases-prefix 'g'

#
# input
#

# Append `../` to your input for each `.` you type after an initial `..`
#zstyle ':zim:input' double-dot-expand yes

#
# termtitle
#

# Set a custom terminal title format using prompt expansion escape sequences.
# See http://zsh.sourceforge.net/Doc/Release/Prompt-Expansion.html#Simple-Prompt-Escapes
# If none is provided, the default '%n@%m: %~' is used.
#zstyle ':zim:termtitle' format '%1~'

#
# zsh-autosuggestions
#

# Disable automatic widget re-binding on each precmd. This can be set when
# zsh-users/zsh-autosuggestions is the last module in your ~/.zimrc.
ZSH_AUTOSUGGEST_MANUAL_REBIND=1

# Customize the style that the suggestions are shown with.
# See https://github.com/zsh-users/zsh-autosuggestions/blob/master/README.md#suggestion-highlight-style
#ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=242'

#
# zsh-syntax-highlighting
#

# Set what highlighters will be used.
# See https://github.com/zsh-users/zsh-syntax-highlighting/blob/master/docs/highlighters.md
ZSH_HIGHLIGHT_HIGHLIGHTERS=(main brackets)

# Customize the main highlighter styles.
# See https://github.com/zsh-users/zsh-syntax-highlighting/blob/master/docs/highlighters/main.md#how-to-tweak-it
#typeset -A ZSH_HIGHLIGHT_STYLES
#ZSH_HIGHLIGHT_STYLES[comment]='fg=242'

# ------------------
# Initialize modules
# ------------------

ZIM_HOME=${ZDOTDIR:-${HOME}}/.zim
# Download zimfw plugin manager if missing.
if [[ ! -e ${ZIM_HOME}/zimfw.zsh ]]; then
  if (( ${+commands[curl]} )); then
    curl -fsSL --create-dirs -o ${ZIM_HOME}/zimfw.zsh \
        https://github.com/zimfw/zimfw/releases/latest/download/zimfw.zsh
  else
    mkdir -p ${ZIM_HOME} && wget -nv -O ${ZIM_HOME}/zimfw.zsh \
        https://github.com/zimfw/zimfw/releases/latest/download/zimfw.zsh
  fi
fi
# Install missing modules, and update ${ZIM_HOME}/init.zsh if missing or outdated.
if [[ ! ${ZIM_HOME}/init.zsh -nt ${ZIM_CONFIG_FILE:-${ZDOTDIR:-${HOME}}/.zimrc} ]]; then
  source ${ZIM_HOME}/zimfw.zsh init
fi
# Initialize modules.
source ${ZIM_HOME}/init.zsh
# }}} End configuration added by Zim Framework install

# Homebrew Tsinghua mirrors
export HOMEBREW_API_DOMAIN=https://mirrors.tuna.tsinghua.edu.cn/homebrew-bottles/api
export HOMEBREW_BOTTLE_DOMAIN=https://mirrors.tuna.tsinghua.edu.cn/homebrew-bottles

# SSH SOCKS tunnel via ally
alias tu="ssh -D 1080 -f -N ally && export ALL_PROXY=socks5h://127.0.0.1:1080 && echo 'SOCKS tunnel up, ALL_PROXY set'"
alias td="pkill -f 'ssh -D 1080' 2>/dev/null; unset ALL_PROXY; echo 'Tunnel down, ALL_PROXY unset'"

alias vi=nvim
source ~/fzf.zsh
export FZF_DEFAULT_COMMAND='fd --type f --hidden --follow --exclude .git'
export FZF_DEFAULT_COMMAND_FOR_FIND_FILE='rg --files --hidden --glob "!.git"'
export FZF_DEFAULT_OPTS="--layout=reverse --preview 'bat --color=always --style=numbers,changes {}' --preview-window right:50%:wrap"    
export HF_ENDPOINT=https://hf-mirror.com
# export HF_HUB_DISABLE_XET=1
export HOMEBREW_NO_ENV_HINTS=1
export EDITOR=nvim

# Bun / npm domestic mirror
export NPM_CONFIG_REGISTRY="https://registry.npmmirror.com"

# OpenCode native background subagents (required by oh-my-opencode-slim)
export OPENCODE_EXPERIMENTAL_BACKGROUND_SUBAGENTS=true

eval "$(_HF_COMPLETE=zsh_source hf)"
eval "$(zoxide init zsh)"


export PATH="$HOME/.local/bin:$PATH"


# GBrain (PGLite, local omlx embedding)
# OPENAI_BASE_URL / OPENAI_API_KEY 已移至 ~/.gbrain/.env —— 全局导出会让 pi
# 误判 openai provider 已认证,于是在 /model 里列出 44 个打不通的 OpenAI 模型。
export PATH="$HOME/.bun/bin:$PATH"


# Ghidra (brew install ghidra) —— JPype/PyGhidra 与 headless 分析需要
export GHIDRA_INSTALL_DIR="/opt/homebrew/opt/ghidra/libexec"
export JAVA_HOME="/opt/homebrew/opt/openjdk@21/libexec/openjdk.jdk/Contents/Home"

# bun completions
[ -s "/Users/innersea/.bun/_bun" ] && source "/Users/innersea/.bun/_bun"
# oMLX: CLI shim path begin
case ":$PATH:" in
  *":$HOME/.omlx/bin:"*) ;;
  *) export PATH="$HOME/.omlx/bin:$PATH" ;;
esac
# oMLX: CLI shim path end


# Splash Monitor — port environment
[ -f "/Users/innersea/.splash_monitor_env" ] && source "/Users/innersea/.splash_monitor_env"

# pnpm
export PNPM_HOME='/Users/innersea/Library/pnpm'
case ":$PATH:" in
  ":$PNPM_HOME/bin:"*) ;;
  *) export PATH="$PNPM_HOME/bin:$PATH" ;;
esac
# pnpm end

# Homebrew Python 3.14 (unversioned python3/pip3 -> 3.14)
export PATH="/opt/homebrew/opt/python@3.14/libexec/bin:$PATH"
