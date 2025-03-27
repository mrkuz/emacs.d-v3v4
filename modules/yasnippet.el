(use-package yasnippet
  :diminish yas-minor-mode
  :custom
  (yas-snippet-dirs `(,(expand-file-name "snippets" user-emacs-directory)))
  :init
  (yas-global-mode 1))

(use-package yasnippet-snippets
  :after yasnippet)
