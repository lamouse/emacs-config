;;; packages.el --- package configure  -*- lexical-binding: t -*-
;;; Commentary:
;;; Code:
					;(setq package-archives '(("gnu"    . "https://mirrors.zju.edu.cn/elpa/gnu/")
					;                         ("nongnu" . "https://mirrors.zju.edu.cn/elpa/nongnu/")
					;                         ("melpa"  . "https://mirrors.zju.edu.cn/elpa/melpa/")))

(setq package-archives
      '(("gnu" . "https://elpa.gnu.org/packages/")
        ("melpa" . "https://melpa.org/packages/")
        ("nongnu" . "https://elpa.nongnu.org/nongnu/")))
(setq package-check-signature nil);;解决个别时候签名校验失败的问题


(require 'package)

;; init package manger
(unless (bound-and-true-p package-initialized)
  (package-initialize))

;;refresh package source index
(unless package-archive-contents
  (package-refresh-contents))

(unless (package-installed-p 'use-package)
  (package-refresh-contents)
  (package-install 'use-package))

(eval-when-compile
  (require 'use-package))

(setq use-package-always-ensure t)
(setq use-package-always-demand nil)
(setq use-package-expand-minimally t)
(setq use-package-verbose t)

(provide 'packages)
;;; packages.el ends here
