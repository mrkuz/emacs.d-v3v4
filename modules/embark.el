(use-package embark
  :custom
  ;; Select action with completion-read
  (embark-prompter 'embark-completing-read-prompter)
  ;; Switch from completion-read to keymap prompt
  (embark-keymap-prompter-key ";")
  ;; Use minimal indicator
  (embark-indicators '(embark-minimal-indicator embark-highlight-indicator embark-isearch-highlight-indicator)))

(use-package embark-consult)
