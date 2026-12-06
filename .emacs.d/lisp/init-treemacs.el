(use-package treemacs
  :ensure t
  :defer t
  :bind
  (:map global-map
        ("M-0"       . treemacs-select-window)
        ("C-x t 1"   . treemacs-delete-other-windows)
        ("C-x t t"   . treemacs)
        ("C-x t B"   . treemacs-bookmark)
        ("C-x t C-t" . treemacs-find-file)
        ("C-x t M-t" . treemacs-find-tag)))

;; Nerd Icons 主题：文件/目录前显示对应图标
(use-package treemacs-nerd-icons
  :straight t
  :after treemacs
  :config
  (treemacs-load-theme "nerd-icons"))

;; Projectile 项目管理
(use-package projectile
  :straight t
  :init
  (projectile-mode 1)
  :bind-keymap
  ("C-c p" . projectile-command-map)
  :config
  (setq projectile-completion-system 'auto
        projectile-enable-caching t))

;; Treemacs 集成 Projectile：打开项目文件时自动加入工作区
(use-package treemacs-projectile
  :straight t
  :after (treemacs projectile))

;; 集成 Projectile (可选)
;; (use-package treemacs-projectile
;;   :after (treemacs projectile)
;;   :ensure t)



(provide 'init-treemacs)
