;;; init-tabs.el --- VSCode 风格选项卡 (centaur-tabs) -*- lexical-binding: t -*-

;;; Commentary:
;; 顶部显示已打开文件的选项卡，支持图标、关闭按钮、未保存标记。

;;; Code:

(use-package centaur-tabs
  :straight t
  :demand t
  :bind
  (("C-<prior>" . centaur-tabs-backward)         ; Ctrl+PageUp 前一个选项卡
   ("C-<next>"  . centaur-tabs-forward)          ; Ctrl+PageDown 后一个
   ("C-S-t"     . centaur-tabs--create-new-tab)  ; 新建空选项卡
   ("C-x k"     . kill-current-buffer))          ; 关闭当前 buffer（选项卡随之消失）
  :config
  (centaur-tabs-mode 1)
  (setq centaur-tabs-set-icons t               ; 显示文件图标（需 Nerd Font）
        centaur-tabs-icon-type 'nerd-icons
        centaur-tabs-set-close-button t        ; 显示关闭按钮 ×
        centaur-tabs-set-modified-marker t     ; 未保存显示圆点
        centaur-tabs-modified-marker "●"
        centaur-tabs-set-bar 'over             ; 选中条样式：上方彩色条
        centaur-tabs-style "slant"
        centaur-tabs-height 32
        centaur-tabs-cycle-scope 'tabs         ; 切换只在当前分组内循环
        centaur-tabs-show-new-tab-button t)    ; 右侧显示 + 新建按钮
  ;; 不在这些特殊 buffer 里显示选项卡
  (centaur-tabs-enable-buffer-alphabetical-reordering)
  :hook
  ;; dashboard / treemacs 等界面不显示选项卡行
  ((dashboard-mode term-mode vterm-mode) . centaur-tabs-local-mode))

(provide 'init-tabs)
;;; init-tabs.el ends here
