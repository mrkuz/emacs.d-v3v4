(use-package hungry-delete
  :diminish hungry-delete-mode
  :init
  (global-hungry-delete-mode)
  :custom
  ;; Limit hungry delete to space character
  (hungry-delete-chars-to-skip " "))
