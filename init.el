;;; init.el --- emacs init -*- lexical-binding: t -*-
;;; Commentary:
;;; Code:
(add-to-list 'load-path
             (expand-file-name "lisp" user-emacs-directory))
(add-to-list 'load-path
             (expand-file-name "lisp/plugins" user-emacs-directory))
(setq custom-file (expand-file-name "custom.el" user-emacs-directory))


(require 'config)
(require 'ui)
(require 'packages)
(require 'lsp)

(require 'benchmark)
(require 'theme)
(require 'restart)
(require 'edit)
(require 'tool)

(when (file-exists-p custom-file)
  (load-file custom-file))

(provide 'init)
;;; init.el ends here
