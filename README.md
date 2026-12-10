# dotfiles

个人配置文件(WSL / Linux)。

## 结构

| 路径 | 对应位置 | 说明 |
|---|---|---|
| `.emacs.d/` | `~/.emacs.d/` | Emacs 配置(straight.el + use-package,模块化存放于 `lisp/`) |
| `.zshrc` | `~/.zshrc` | 通用 zsh 配置(Oh My Zsh、fzf/fd/fzf-tab/zoxide、nvm、conda 懒加载、vterm 集成) |
| `.p10k.zsh` | `~/.p10k.zsh` | Powerlevel10k 主题配置 |

## 部署

```sh
git clone git@github.com:k4ngzy/dotfiles.git ~/dotfiles

# Emacs: 直接软链整个目录
ln -s ~/dotfiles/.emacs.d ~/.emacs.d

# zsh
ln -s ~/dotfiles/.zshrc ~/.zshrc
ln -s ~/dotfiles/.p10k.zsh ~/.p10k.zsh
```

首次启动 Emacs 会自动通过 straight.el 引导安装所有包;
zsh 依赖 [Oh My Zsh](https://ohmyz.sh/) 及插件
`fzf-tab`、`zsh-autosuggestions`、`fast-syntax-highlighting`，
推荐同时安装 CLI 工具 `fzf`、`fd`、`zoxide`（未安装时会自动跳过，不影响启动）。

机器特有的个性化配置（如代理、本机工具链、环境变量等）请写入 `~/.zshrc.local`，`.zshrc` 会在末尾自动加载。
