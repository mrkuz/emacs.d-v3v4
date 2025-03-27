(use-package ibuffer
  :ensure nil
  :custom
  ;; Always use new window
  (ibuffer-use-other-window t)
  :bind (
         ([remap list-buffers] . 'ibuffer)
         :map ibuffer-name-map
         ("<mouse-1>" . ibuffer-visit-buffer-1-window)
         ("<mouse-2>" . ibuffer-mouse-toggle-mark)))
