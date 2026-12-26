;;; config.el --- general configuration  -*- lexical-binding: t; -*-
;;; Commentary:
;;; Code:

;; 备份集中存放
(setq backup-directory-alist
      `(("." . ,(expand-file-name "backups/" user-emacs-directory))))
(setq backup-by-copying t)
(setq delete-old-versions t)
(setq kept-new-versions 6)
(setq kept-old-versions 2)

;; 自动保存集中存放
(setq auto-save-file-name-transforms
      `((".*" ,(expand-file-name "auto-save/" user-emacs-directory) t)))

;; 不生成锁文件
(setq create-lockfiles nil)


(prefer-coding-system 'utf-8)
(set-default-coding-systems 'utf-8)
(set-terminal-coding-system 'utf-8)
(set-keyboard-coding-system 'utf-8)
(setq default-buffer-file-coding-system 'utf-8)

(setq gc-cons-threshold most-positive-fixnum)
(setq ring-bell-function 'ignore)

(setq use-short-answers t)

(setq display-line-numbers-type 'relative)
(global-display-line-numbers-mode )

(setq tab-width 4)
(setq fill-column 120)
(global-auto-revert-mode t)
(electric-pair-mode t)
(show-paren-mode t)

(provide 'config)
;;; config.el ends here
