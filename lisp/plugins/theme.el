;;; theme.el --- theme config  -*- lexical-binding: t; -*-
;;; Commentary:
;;; Code:

(use-package gruvbox-theme
  :init(load-theme 'gruvbox-dark-soft t))

(use-package nerd-icons
  :ensure t
  :config
  (setq nerd-icons-font-family  "MesloLGS Nerd Font Mono"))

(use-package doom-modeline
  :ensure t
  :hook (after-init . doom-modeline-mode)
  :custom
  (doom-modeline-height 28)
  (doom-modeline-buffer-file-name-style 'truncate-with-project)
  (doom-modeline-buffer-encoding nil)
  (doom-modeline-buffer-eol-type nil)
  (doom-modeline-github nil)
  (doom-modeline-mu4e nil)
  (doom-modeline-irc nil)
  (doom-modeline-time nil)
  (doom-modeline-vcs-max-length 24))

(use-package smart-mode-line
  :ensure t
  :init (sml/setup))

(use-package good-scroll
  :ensure t
  :if window-system     ; 在图形化界面时才使用这个插件
  :init (good-scroll-mode))

(provide 'theme)
;;; theme.el ends here
