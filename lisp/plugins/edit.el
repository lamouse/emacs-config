;;; edit.el --- edit plugins  -*- lexical-binding: t -*-
;;; Commentary:
;;; Code:

(use-package hungry-delete
  :bind (("C-c DEL" . hungry-delete-backward))
  :bind (("C-c d" . hungry-delete-forward)))

(use-package drag-stuff
  :bind(("<M-up>" . drag-stuff-up)
	("<M-down>" . drag-stuff-down)))

(use-package ivy
  :ensure t
  :defer 1
  :demand t
  :hook (after-init . ivy-mode)
  :config
  (ivy-mode 1)
  (setq ivy-use-virtual-buffers t
        ivy-initial-inputs-alist nil
        ivy-count-format "%d/%d "
        enable-recursive-minibuffers t
        ivy-re-builders-alist
        '((t . ivy--regex-ignore-order))))

(use-package ivy-posframe
  :ensure t
  :after ivy
  :config
  (ivy-posframe-mode 1))

(use-package counsel
  :ensure t
  :after ivy
  :bind
  (("M-x" . counsel-M-x)
   ("C-x C-f" . counsel-find-file)
   ("C-c f" . counsel-recentf)
   ("C-c g" . counsel-git)))

(use-package swiper
  :ensure t
  :after ivy
  :bind
  (("C-s" . swiper-isearch)
   ("C-r" . swiper-isearch-backward))
  :config
  (setq swiper-action-recenter t
	swiper-include-line-number-in-search t))

(provide 'edit)
;;; edit.el ends here
