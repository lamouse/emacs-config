;;; tool.el --- some tool  -*- lexical-binding: t -*-
;;; Commentary:
;;; Code:

;; Settings for which-key - suggest next key
(use-package which-key
  :defer nil
  :diminish
  :init (which-key-mode))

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
;;; tool.el ends here
