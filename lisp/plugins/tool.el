;;; -*- lexical-binding: t -*-
;;; tool.el --一些工具配置

;; Settings for which-key - suggest next key
(use-package which-key
  :defer nil
  :diminish
  :init (which-key-mode))

(use-package corfu
  :ensure t
  :demand t
  :init
  (setq tab-always-indent 'complete)
  :config
  ;; 输入时自动弹出补全；不想要可以删掉这一行
  (setq corfu-auto t
        corfu-auto-prefix 2
        corfu-auto-delay 0.2)

  (global-corfu-mode 1))

(use-package cape
  :ensure t
  :after corfu
  :config
  ;; 增加文件、字典、缩写等补全来源
  (add-to-list 'completion-at-point-functions #'cape-file)
  (add-to-list 'completion-at-point-functions #'cape-dabbrev))

(use-package flymake
  :ensure nil
  :init
  (dolist (dir '("lisp" "lisp/plugins"))
    (add-to-list 'elisp-flymake-byte-compile-load-path
                 (expand-file-name dir user-emacs-directory)))
  :hook (prog-mode . flymake-mode)
  :config
  (setq flymake-no-changes-timeout 0.5
        flymake-start-on-save-buffer t)

  (global-set-key (kbd "C-c ! n") #'flymake-goto-next-error)
  (global-set-key (kbd "C-c ! p") #'flymake-goto-prev-error)
  (global-set-key (kbd "C-c ! l") #'flymake-show-buffer-diagnostics)
  (global-set-key (kbd "C-c ! L") #'flymake-show-project-diagnostics))

(use-package crux)

(use-package dashboard
  :ensure t
  :config
  (dashboard-setup-startup-hook))

(provide 'tool)

