(use-package dumb-jump
  :init
  (add-hook 'xref-backend-functions #'dumb-jump-xref-activate)
  :custom
  ;; Workaround for issues with git-grep on MacOS
  (dumb-jump-force-searcher 'rg))
