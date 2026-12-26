;;; lsp.el --- LSP config  -*- lexical-binding: t -*-
;;; Commentary:
;;; Code:
(use-package treesit-auto
  :custom
  (treesit-auto-install 'prompt)
  :config
  (treesit-auto-add-to-auto-mode-alist 'all)
  (global-treesit-auto-mode))

(setq eglot-autostart t)
(use-package eglot
  :defer t
  :hook((rust-ts-mode
	 python-ts-mode
	 go-ts-mode
	 c-ts-mode
	 c++-ts-mode) . eglot-ensure)
  :config
  (setf (alist-get '(c-ts-mode c++-ts-mode)
                   eglot-server-programs
                   nil nil #'equal)
        '("clangd"
	  "--pch-storage=memory"
          "--clang-tidy"
          "--header-insertion=never"
          "--all-scopes-completion"
          "--background-index"
          "--completion-style=detailed"
          "-j=4"
          "--experimental-modules-support"
          "--log=info"
          "--enable-config"
          )))

(use-package corfu
  :demand t
  :init
  (setq tab-always-indent 'complete)
  :config
  ;; 输入时自动弹出补全；不想要可以删掉这一行
  (setq corfu-auto t
        corfu-auto-prefix 2
        corfu-auto-delay 0.1)

  (global-corfu-mode 1))

(use-package apheleia
  :config
  (apheleia-global-mode +1)
  (setf (alist-get 'go-mode apheleia-mode-alist) 'goimports)
  (setf (alist-get 'go-ts-mode apheleia-mode-alist) 'goimports)
  (push '(go-ts-mode . gofmt) apheleia-mode-alist)
  (push '(go-mode . gofmt) apheleia-mode-alist)
  (push '(c++-ts-mode . clang-format) apheleia-mode-alist)
  (push '(c++-ts-mode . clang-format) apheleia-mode-alist)
  (push '(rust-mode . rustfmt) apheleia-mode-alist)
  (push '(rust-ts-mode . rustfmt) apheleia-mode-alist))

(provide 'lsp)
;;; lsp.el ends here
