;;; init-vterm.el --- Terminal via libvterm -*- lexical-binding: t -*-
;;; Commentary:
;;
;; 真正的终端模拟器, 首次加载会自动编译 vterm-module (需要 cmake + libtool).
;;

;;; Code:

(use-package vterm
  :ensure t
  :commands vterm
  :bind ("C-c v" . vterm)
  :custom
  ;; 滚动回溯行数
  (vterm-max-scrollback 10000)
  ;; 刷新更及时, CPU 占用略高
  (vterm-timer-delay nil))

(provide 'init-vterm)

;;; init-vterm.el ends here
