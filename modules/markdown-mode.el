(use-package markdown-mode
  :mode (("\\.md\\'" . gfm-mode))
  :custom
  (markdown-command "pandoc -t html5"))
