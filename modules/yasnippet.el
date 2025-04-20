(use-package yasnippet
  :diminish yas-minor-mode
  :custom
  (yas-snippet-dirs `(,(expand-file-name "snippets" user-emacs-directory)))
  :bind (:map yas-minor-mode-map ("TAB" . nil))
  :init
  (yas-global-mode 1))

(use-package yasnippet-snippets
  :after yasnippet)

(use-package yasnippet-capf
  :after cape
  :config
  (add-to-list 'my//completion-functions #'yasnippet-capf))

