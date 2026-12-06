(use-package doom-themes
  :ensure t
  :config
  ;; 设置默认主题
  (load-theme 'doom-gruvbox t)
  ;; 如果你想要在 Org-mode 中有更漂亮的效果
  (doom-themes-org-config))

;; ==========================================
;; 5. Modeline: doom-modeline
;; ==========================================
(use-package doom-modeline
  :init (doom-modeline-mode 1)
  :custom
  (doom-modeline-icon-set 'nerd-icons)
  (doom-modeline-height 25)     ; 状态栏高度
  (doom-modeline-bar-width 3)   ; 左侧修饰条宽度
  (doom-modeline-icon t)        ; 显示图标
  (doom-modeline-major-mode-icon t) ; 显示主模式图标
  (doom-modeline-buffer-encoding t)) ; 显示文件编码

;; modeline 显示 CPU/内存占用 (经 doom-modeline 的 misc-info 段渲染)
;; symon 包实际是 echo area 输出, 不是 modeline, 故自行实现
(defvar my/sysmon-string ""
  "modeline 显示用的系统监控字符串.")
(defvar my/sysmon--prev-stat nil
  "上一次采样的 (total . idle) jiffies, 用于计算 CPU 增量.")

(defun my/sysmon--update ()
  "采样 /proc/stat 与 /proc/meminfo, 更新 `my/sysmon-string'."
  (let (cpu-str mem-str)
    ;; CPU: 两次采样的 jiffies 增量
    (with-temp-buffer
      (insert-file-contents-literally "/proc/stat")
      (when (re-search-forward "^cpu\\s-+\\([0-9 ]+\\)" nil t)
        (let* ((nums (mapcar #'string-to-number (split-string (match-string 1))))
               (idle (nth 3 nums))
               (total (apply #'+ nums)))
          (when my/sysmon--prev-stat
            (let ((d-total (- total (car my/sysmon--prev-stat)))
                  (d-idle (- idle (cdr my/sysmon--prev-stat))))
              (when (> d-total 0)
                (setq cpu-str (format "CPU %d%%%%" ; mode-line 中 %% 才渲染为 %
                                      (round (* 100.0 (- 1 (/ (float d-idle) d-total)))))))))
          (setq my/sysmon--prev-stat (cons total idle)))))
    ;; 内存: MemTotal 与 MemAvailable
    (with-temp-buffer
      (insert-file-contents-literally "/proc/meminfo")
      (let (total avail)
        (when (re-search-forward "^MemTotal:\\s-+\\([0-9]+\\)" nil t)
          (setq total (string-to-number (match-string 1))))
        (when (re-search-forward "^MemAvailable:\\s-+\\([0-9]+\\)" nil t)
          (setq avail (string-to-number (match-string 1))))
        (when (and total avail (> total 0))
          (setq mem-str (format "MEM %d%%%%" (round (* 100.0 (- 1 (/ (float avail) total)))))))))
    (setq my/sysmon-string
          (string-join (delq nil (list cpu-str mem-str)) " "))))

;; 首次采样没有增量, 立即再补一次, 然后每 5 秒刷新
(my/sysmon--update)
(run-with-timer 1 5 #'my/sysmon--update)

;; 挂到 global-mode-string, 由 doom-modeline 的 misc-info 段显示
(add-to-list 'global-mode-string '(:eval my/sysmon-string) t)

;; 备选: doom-modeline (带 Python env 显示), 想换回来就把上面注释掉启用这段
;; (use-package doom-modeline
;;   :init (doom-modeline-mode 1)
;;   :custom
;;   (doom-modeline-icon-set 'nerd-icons)
;;   (doom-modeline-height 25)
;;   (doom-modeline-bar-width 3)
;;   (doom-modeline-icon t)
;;   (doom-modeline-major-mode-icon t)
;;   (doom-modeline-buffer-encoding t))

(provide 'init-theme)
