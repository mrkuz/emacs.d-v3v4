(use-package git-gutter
   :diminish git-gutter-mode
   :init
   (global-git-gutter-mode +1)
   :custom
   (git-gutter:modified-sign "│")
   (git-gutter:deleted-sign"│")
   (git-gutter:added-sign "│"))
