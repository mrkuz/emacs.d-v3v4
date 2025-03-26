(setq tab-bar-show 1
      ;; Hide close button
      tab-bar-close-button-show nil
      ;; Don't stretch buttons
      tab-bar-auto-width nil
      tab-bar-separator "  "
      tab-bar-format '(tab-bar-format-tabs tab-bar-separator)
      tab-bar-new-tab-choice "*scratch*")

(tab-bar-mode)
(set-face-attribute 'tab-bar nil :box (list :line-width 4 :color (face-background 'default)))
(set-face-attribute 'tab-bar-tab nil :underline nil)
