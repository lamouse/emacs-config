;;; ui.el --  -*- lexical-binding: t -*-
;;; ui.el --- ui config
;;; Commentary:
;;; Code:
(menu-bar-mode -1)
(tool-bar-mode -1)
(scroll-bar-mode -1)

(setq inhibit-startup-screen t)
(setq frame-resize-pixelwise t)

(use-package vertico
  :ensure t
  :init
  (vertico-mode))

(use-package vertico-posframe
  :ensure t
  :after vertico
  :config
  (vertico-posframe-mode 1)

  ;; 浮层尺寸
  (setq vertico-posframe-width 100
        vertico-posframe-height 20
        vertico-posframe-min-width 60
        vertico-posframe-min-height 8)

  ;; 居中显示，类似 Telescope
  (setq vertico-posframe-poshandler
        #'posframe-poshandler-frame-center)

  ;; 边框
  (setq vertico-posframe-border-width 0)

  ;; 输入框和候选列表的间距
  (setq vertico-posframe-parameters
        '((left-fringe . 8)
          (right-fringe . 8))))

(use-package centaur-tabs
  :ensure t
  :demand
  :config
  (centaur-tabs-mode t)

  ;; 开启图标
  (setq centaur-tabs-set-icons t)

  ;; 图标大小
  (setq centaur-tabs-icon-scale-factor 1.5)

  ;; 是否显示修改标记
  (setq centaur-tabs-set-modified-marker t)

  ;; 使用 nerd-icons（关键）
  (setq centaur-tabs-icon-type 'nerd-icons)
  )

(use-package doom-modeline
  :ensure t
  :init
  (doom-modeline-mode 1)

  :custom
  ;; 高度
  (doom-modeline-height 25)

  ;; 图标（关键）
  (doom-modeline-icon t)

  ;; 使用 nerd-icons
  (doom-modeline-major-mode-icon t)
  (doom-modeline-buffer-file-name-style 'truncate-with-project)

  ;; 显示 LSP
  (doom-modeline-lsp t)
  )


(use-package emacs
  :custom
  (initial-frame-alist '((width . 120) (height . 36)))
  (default-frame-alist '((width . 120) (height . 36)))
  :config
  (set-face-attribute 'default nil
                      :family "MesloLGS NF"
                      :height 130
                      :weight 'normal)

  (set-fontset-font t 'han "Noto Sans CJK SC" nil 'append))



(provide 'ui)

;;; ui.el ends here
