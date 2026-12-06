;;; init.el --- The main entry for emacs -*- lexical-binding: t -*-
;;; Commentary:
;;; Code:

(when (< emacs-major-version 29)
  (error
   (format
    "Only works with Emacs 29 and newer; you have version ~a"
    emacs-major-version)))

;; Set custom file
(setq custom-file (locate-user-emacs-file "custom.el"))
(when (file-exists-p custom-file)
  (load custom-file))

;; Emacs daemon 启动环境的 PATH 可能缺少 ~/.local/bin (如 uv 的安装位置),
;; 且 compile 使用的 zsh -c 不读取 .zshrc, 这里显式补上.
;; exec-path 影响 Emacs 自身查找程序, PATH 环境影响所有子进程.
(let ((local-bin (expand-file-name "~/.local/bin")))
  (add-to-list 'exec-path local-bin)
  (setenv "PATH" (concat local-bin ":" (getenv "PATH"))))

(defvar bootstrap-version)
(let ((bootstrap-file
       (expand-file-name "straight/repos/straight.el/bootstrap.el" user-emacs-directory))
      (bootstrap-version 6))
  (unless (file-exists-p bootstrap-file)
    (with-current-buffer
        (url-retrieve-synchronously
         "https://raw.githubusercontent.com/radian-software/straight.el/develop/install.el"
         'silent 'inhibit-cookies)
      (goto-char (point-max))
      (eval-print-last-sexp)))
  (load bootstrap-file nil 'nomessage))

;; 配置 use-package 使用 straight
(straight-use-package 'use-package)
(setq straight-use-package-by-default t)

;; straight 的 project 必须在内置 python.el (经由 conda/pythonic) 之前加载,
;; 否则内置 project.elc 先 provide 'project, 之后再加载 straight 版会冲突报错
(straight-use-package 'project)
(require 'project)

;; Keep ~/.emacs.d/ clean.
(use-package no-littering
  :demand t)
(setq make-backup-files nil)

(let ((dir (locate-user-emacs-file "lisp")))
  (add-to-list 'load-path (file-name-as-directory dir))
  (add-to-list 'load-path (file-name-as-directory (expand-file-name "lang" dir))))


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;;
;;;   keybinding
;;;
;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;

(defun my/smart-beginning-of-line (arg)
  (interactive "^P")
  (setq arg (or arg 1))

  (when (/= arg 1)
    (let ((line-move-visual nil))
      (forward-line (1- arg))))
  (let ((orig-point (point)))
    (back-to-indentation)
    (when (= orig-point (point))
      (move-beginning-of-line 1))))

(global-set-key [remap move-beginning-of-line] 'my/smart-beginning-of-line)


(require 'init-base)
(require 'init-tabs)
(require 'init-dashboard)
(require 'init-theme)
(require 'init-completion)
(require 'init-dired)
(require 'init-treemacs)
(require 'init-git)
(require 'init-python)
(require 'init-copilot)
(require 'init-pdf)
(require 'init-vterm)
(require 'init-org)
;; if you don't want to use `use-package :vc'
;; (require 'init-package)

;;; init.el ends here
