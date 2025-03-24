;; See: https://github.com/minad/consult
(use-package consult
  :bind (([remap goto-line] . consult-goto-line))
  :custom
  ;; Use Consult to select xref locations
  (xref-show-xrefs-function #'consult-xref)
  (xref-show-definitions-function #'consult-xref)
  :config
  ;; Disable expensive automatic previews
  (consult-customize consult-ripgrep consult-git-grep consult-grep consult-man
                     consult-bookmark consult-recent-file consult-xref
                     consult--source-bookmark consult--source-file-register
                     consult--source-recent-file consult--source-project-recent-file
                     :preview-key "M-."))
