;;; init-dashboard.el --- dashboard configuration -*- lexical-binding: t -*-

;;; Commentary:
;; 使用 straight.el 管理 Dashboard 及其图标依赖

;;; Code:

(defvar my-use-dashboard t "是否启用启动面板。")

;; ==========================================
;; 1. 图标支持 (必须在 Dashboard 之前安装)
;; ==========================================
(use-package nerd-icons
  :straight t)

;; ==========================================
;; 1.5 Perspective: Dashboard 的 Restore 按钮依赖它恢复会话
;; ==========================================
(use-package perspective
  :straight t
  :demand t
  :custom
  (persp-mode-prefix-key (kbd "C-x x")) ; perspective 命令前缀
  ;; 与 dashboard 的 restore-session 读取的路径保持一致
  (persp-state-default-file (expand-file-name "persp-confs" user-emacs-directory))
  :config
  (persp-mode 1)
  ;; 退出时自动保存会话,供下次 Restore
  (add-hook 'kill-emacs-hook #'persp-state-save))

;; ==========================================
;; 2. Dashboard 主配置
;; ==========================================
(use-package dashboard
  :straight t
  :if my-use-dashboard
  :after nerd-icons
  :diminish dashboard-mode
  :bind
  (("<f2>" . open-dashboard)
   :map dashboard-mode-map
   ("q" . quit-dashboard)
   ("M-r" . restore-session))
  :hook (dashboard-mode . (lambda () (setq-local frame-title-format nil)))
  :init
  (defconst my-homepage-url "https://github.com/k4ngzy")
  
  ;; 设置导航栏按钮
  (setq dashboard-navigator-buttons
        `(((,(nerd-icons-octicon "nf-oct-mark_github")
            "GitHub" "Browse Github homepage"
            (lambda (&rest _) (browse-url my-homepage-url)))
           (,(nerd-icons-octicon "nf-oct-history")
            "Restore" "Restore previous session"
            (lambda (&rest _) (restore-session)))
           (,(nerd-icons-octicon "nf-oct-tools")
            "Settings" "Open custom file"
            (lambda (&rest _) (find-file custom-file)))
           (,(nerd-icons-octicon "nf-oct-download")
            "Update" "Update all packages via straight"
            (lambda (&rest _) 
              (message "Straight: Checking for updates...")
              (straight-pull-all))
            success))))
  
  ;; emacsclient -c 没有指定文件时，显示 Dashboard；指定文件时仍直接打开文件。
  ;; dashboard-open 会强制刷新，避免复用 daemon 启动时未缩放的图片。
  (setq initial-buffer-choice #'dashboard-open)

  :config
  (dashboard-setup-startup-hook)

  ;; --- 自定义功能函数 ---

  (defun restore-session ()
    "在当前 frame 恢复 Perspective 会话，并保留恢复后的窗口布局。"
    (interactive)
    (message "Restoring previous session...")
    (condition-case err
        (progn
          (unless (fboundp 'persp-state-load)
            (user-error "Perspective 插件未加载，无法恢复会话"))
          (let ((existing-frames (frame-list)))
            (unwind-protect
                (persp-state-load (expand-file-name "persp-confs" user-emacs-directory))
              ;; persp-state-load 会为保存的每个额外 frame 新建窗口；
              ;; daemon 还会保存不可见初始 frame，这里只保留当前 frame 的布局。
              (dolist (frame (frame-list))
                (unless (or (memq frame existing-frames)
                            (not (frame-live-p frame)))
                  (delete-frame frame)))))
          ;; 不能在这里 quit-window：恢复后的 window 保存了 Dashboard 历史，
          ;; 退出窗口会立刻重新显示 Dashboard，掩盖已经恢复的会话。
          (message "Restoring previous session...done"))
      (error
       (message "Restore failed: %s" (error-message-string err)))))

  (defvar dashboard-recover-layout-p nil "是否需要恢复布局。")

  (defun open-dashboard ()
    "打开 *dashboard* 缓冲区并跳转至第一个组件。"
    (interactive)
    (if (length>
         (window-list-1)
         (if (and (fboundp 'treemacs-current-visibility)
                  (eq (treemacs-current-visibility) 'visible))
             2 1))
        (setq dashboard-recover-layout-p t))
    (delete-other-windows)
    (dashboard-refresh-buffer))

  (defun quit-dashboard ()
    "关闭 dashboard 窗口。"
    (interactive)
    (quit-window t)
    (when dashboard-recover-layout-p
      (cond
       ((bound-and-true-p tab-bar-history-mode) (tab-bar-history-back))
       ((bound-and-true-p winner-mode) (winner-undo)))
      (setq dashboard-recover-layout-p nil)))

  :custom-face
  (dashboard-heading ((t (:inherit (font-lock-string-face bold)))))
  (dashboard-items-face ((t (:weight normal))))
  (dashboard-no-items-face ((t (:weight normal))))

  :custom
  ;; 核心图标设置
  (dashboard-icon-type 'nerd-icons)
  (dashboard-set-heading-icons t)
  (dashboard-set-file-icons t)
  
  ;; 布局设置
  (dashboard-page-separator "\f\n")
  (dashboard-center-content t)
  (dashboard-vertically-center-content t)
  (dashboard-path-style 'truncate-middle)
  (dashboard-path-max-length 60)
  
  ;; 项目后端
  (dashboard-projects-backend 'project-el)
  
  ;; 横幅设置 (请确保路径下有该图片)
  (dashboard-startup-banner (expand-file-name "assets/ATLUSEmacs.png" user-emacs-directory))
  (dashboard-image-banner-max-width 400)
  
  ;; 显示项
  (dashboard-items '((recents . 7) (bookmarks . 5) (projects . 5)))
  (dashboard-startupify-list
   '(dashboard-insert-banner
     dashboard-insert-newline
     dashboard-insert-banner-title
     dashboard-insert-newline
     dashboard-insert-navigator
     dashboard-insert-newline
     dashboard-insert-init-info
     dashboard-insert-items
     dashboard-insert-newline
     dashboard-insert-footer)))

;; ==========================================
;; 3. 辅助美化
;; ==========================================
(use-package page-break-lines
  :straight t
  :diminish
  :hook (after-init . global-page-break-lines-mode)
  :config
  (dolist (mode '(dashboard-mode emacs-news-mode))
    (add-to-list 'page-break-lines-modes mode)))

(provide 'init-dashboard)
;;; init-dashboard.el ends here
