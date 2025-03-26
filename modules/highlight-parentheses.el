(use-package highlight-parentheses
  :diminish highlight-parentheses-mode
  :custom
  (highlight-parentheses-delay 0)
  ;; Highlight parens right before cursor
  (hl-paren-highlight-adjacent t)
  :init
  (global-highlight-parentheses-mode))
