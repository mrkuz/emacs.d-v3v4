(use-package no-littering
  :demand t
  :custom
  (custom-file (no-littering-expand-etc-file-name "custom.el"))
  (no-littering-etc-directory (expand-file-name "etc/" user-emacs-directory))
  (no-littering-var-directory (expand-file-name "var/" user-emacs-directory))
  :config
  ;; Store backup and auto-save files in 'var'
  (no-littering-theme-backups))

