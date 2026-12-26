;;; benchmark.el ---  -*- lexical-binding: t -*-
;;; Commentary:
;;; Code:
(use-package benchmark-init
  :init (benchmark-init/activate)
  :hook (after-init . benchmark-init/deactivate))

(provide 'benchmark)
;;; benchmark.el ends here
