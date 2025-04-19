(use-package org-refile
  :ensure nil
  ;; :config
  ;; Allow setting refile targets as local file variable
  ;; (put 'org-refile-targets 'safe-local-variable (lambda (_) t))
  :custom
  (org-refile-targets '((nil :maxlevel . 99)))
  ;; Use full path for refile
  (org-refile-use-outline-path t)
  ( org-outline-path-complete-in-steps nil))
