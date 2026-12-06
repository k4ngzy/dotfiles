# =========================
# Oh My Zsh
# =========================
export ZSH="$HOME/.oh-my-zsh"

ZSH_THEME="half-life"

plugins=(
  git
  zsh-autosuggestions
  zsh-syntax-highlighting
)

source "$ZSH/oh-my-zsh.sh"

# =========================
# PATH
# =========================
export PATH="$HOME/.local/bin:$PATH"

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && source "$NVM_DIR/nvm.sh"


# =========================
# Proxy
# =========================
proxy_on() {
    local host_ip
    host_ip=$(ip route | awk '/default/ {print $3; exit}')

    export http_proxy="http://$host_ip:7890"
    export https_proxy="$http_proxy"
    export HTTP_PROXY="$http_proxy"
    export HTTPS_PROXY="$https_proxy"

    echo "Proxy enabled → $host_ip:7890"
}

proxy_off() {
    unset http_proxy https_proxy HTTP_PROXY HTTPS_PROXY
    echo "Proxy disabled"
}

proxy_show() {
    echo "http_proxy=$http_proxy"
    echo "https_proxy=$https_proxy"
}

# 默认开启代理
proxy_on >/dev/null 2>&1


# =========================
# Conda lazy loading
# =========================
conda() {
    unset -f conda
    source "$HOME/miniconda3/etc/profile.d/conda.sh"
    conda "$@"
}

alias cda='conda activate base'
alias cdd='conda deactivate'

# opencode
export PATH=/home/ubuntu/.opencode/bin:$PATH

# Emacs vterm 集成 (目录跟踪等)
if [[ "$INSIDE_EMACS" = 'vterm' ]]; then
  source ~/.emacs.d/straight/repos/emacs-libvterm/etc/emacs-vterm-zsh.sh
fi
