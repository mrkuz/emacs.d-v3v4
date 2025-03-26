;; See: https://github.com/seagle0128/doom-modeline
(use-package doom-modeline
  :init
  (doom-modeline-mode)
  :custom
  (doom-modeline-position-column-line-format '("C%c L%l"))
  (doom-modeline-total-line-number t)
  (doom-modeline-percent-position nil)
  (doom-modeline-buffer-modification-icon nil)
  (doom-modeline-buffer-encoding nil)
  (doom-modeline-minor-modes t)
  (doom-modeline-major-mode-icon t)
  (doom-modeline-time-icon nil)
  (doom-modeline-height 22))
