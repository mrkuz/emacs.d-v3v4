(use-package tab-bar
  :ensure nil
  :custom
  (tab-bar-show 1)
  ;; Hide close button
  (tab-bar-close-button-show nil)
  ;; Don't stretch buttons
  (tab-bar-auto-width nil)
  (tab-bar-separator "  ")
  (tab-bar-format '(tab-bar-format-tabs tab-bar-separator))
  (tab-bar-new-tab-choice "*scratch*")
  :custom-face
  (tab-bar ((nil :box (:line-width 8 :color ,(face-background 'default)))))
  (tab-bar-tab ((nil :underline nil)))
  :init
  (tab-bar-mode))
