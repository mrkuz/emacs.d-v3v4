(defvar my//completion-functions '(cape-dabbrev cape-file))

(defun my//setup-cape ()
  (setq completion-at-point-functions (delq t completion-at-point-functions))
  (dolist (item my//completion-functions) (add-to-list 'completion-at-point-functions item))
  (setq-local completion-at-point-functions (list (apply 'cape-capf-super completion-at-point-functions))))

(use-package cape
  :custom
  (cape-dabbrev-min-length 1)
  :hook ((prog-mode . my//setup-cape)
         (text-mode . my//setup-cape)))

