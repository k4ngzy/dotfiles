# dotfiles

个人配置文件(WSL / Linux)。

## 结构

| 路径 | 对应位置 | 说明 |
|---|---|---|
| `.emacs.d/` | `~/.emacs.d/` | Emacs 配置(straight.el + use-package,模块化存放于 `lisp/`) |
| `.zshrc` | `~/.zshrc` | zsh 配置(Oh My Zsh、nvm、conda 懒加载、代理开关、vterm 集成) |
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
`zsh-autosuggestions`、`zsh-syntax-highlighting`。
