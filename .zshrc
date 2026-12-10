# =========================
# Oh My Zsh
# =========================
export PATH="$HOME/.local/bin:$PATH"
export ZSH="$HOME/.oh-my-zsh"

ZSH_THEME="half-life"

plugins=(
  git
  fzf-tab
  zsh-autosuggestions
  fast-syntax-highlighting
)

source "$ZSH/oh-my-zsh.sh"

# =========================
# fzf & fd & fzf-tab & zoxide
# =========================
if command -v fzf >/dev/null 2>&1; then
  source <(fzf --zsh)
fi

if command -v fd >/dev/null 2>&1; then
  typeset -ga _fzf_fd_exclude=(
    --exclude .git
    --exclude .venv
    --exclude venv
    --exclude node_modules
    --exclude __pycache__
    --exclude .cache
    --exclude .pytest_cache
    --exclude .mypy_cache
    --exclude .ruff_cache
    --exclude .ipynb_checkpoints
    --exclude .conda
    --exclude .nvm
    --exclude .npm
    --exclude .cargo
    --exclude .rustup
    --exclude .vscode-server
  )
  export FZF_DEFAULT_COMMAND="fd --type f --hidden --strip-cwd-prefix ${(j: :)_fzf_fd_exclude}"
  export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
  export FZF_ALT_C_COMMAND="fd --type d --hidden --strip-cwd-prefix ${(j: :)_fzf_fd_exclude}"
  export FZF_ALT_C_OPTS="--preview 'ls --color=always {}'"

  _fzf_compgen_path() {
    fd --hidden "${_fzf_fd_exclude[@]}" . "$1"
  }
  _fzf_compgen_dir() {
    fd --type d --hidden "${_fzf_fd_exclude[@]}" . "$1"
  }
fi

zstyle ':completion:*:git-checkout:*' sort false
zstyle ':completion:*:descriptions' format '[%d]'
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}
zstyle ':completion:*' menu no
zstyle ':fzf-tab:complete:cd:*' fzf-preview 'ls --color=always $realpath'
zstyle ':fzf-tab:complete:__zoxide_z:*' fzf-preview 'ls --color=always $realpath'

if command -v zoxide >/dev/null 2>&1; then
  eval "$(zoxide init zsh)"
fi

# =========================
# NVM
# =========================
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && source "$NVM_DIR/nvm.sh"

typeset -U path PATH

# =========================
# Conda lazy loading
# =========================
if [ -f "$HOME/miniconda3/etc/profile.d/conda.sh" ]; then
  conda() {
    unset -f conda
    source "$HOME/miniconda3/etc/profile.d/conda.sh"
    conda "$@"
  }

  alias cda='conda activate'
  alias cdd='conda deactivate'
fi

# =========================
# Emacs vterm 集成 (目录跟踪等)
# =========================
if [[ "$INSIDE_EMACS" = 'vterm' ]] && [[ -f "$HOME/.emacs.d/straight/repos/emacs-libvterm/etc/emacs-vterm-zsh.sh" ]]; then
  source "$HOME/.emacs.d/straight/repos/emacs-libvterm/etc/emacs-vterm-zsh.sh"
fi

# =========================
# Local overrides (机器特定配置放 ~/.zshrc.local，不入库)
# =========================
[[ -f "$HOME/.zshrc.local" ]] && source "$HOME/.zshrc.local"
