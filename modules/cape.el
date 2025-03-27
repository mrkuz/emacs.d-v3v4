(use-package cape
  :custom
  (cape-dabbrev-min-length 1)
  :config
  (add-to-list 'completion-at-point-functions #'cape-dabbrev)
  (add-to-list 'completion-at-point-functions #'cape-file))


