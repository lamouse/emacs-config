;;; -*- lexical-binding: t -*-
;;; benchmark.el 
(use-package benchmark-init
  :init (benchmark-init/activate)
  :hook (after-init . benchmark-init/deactivate))

(provide 'benchmark)
