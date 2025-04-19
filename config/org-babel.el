(use-package ob
  :ensure nil
  :custom
  ;; Don't auto-indent source
  (org-src-preserve-indentation t)
  ;; Don't ask for confirmation on evaluate
  (org-confirm-babel-evaluate nil)
  :config
  ;; Load language support
  (org-babel-do-load-languages 'org-babel-load-languages
                               '((emacs-lisp . t)
                                 (shell . t))))
