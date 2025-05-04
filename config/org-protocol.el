;; Make capture window the only one
(defun my//org-protocol-capture-hook ()
  (let ((name (cdr (assoc 'name (frame-parameters)))))
    (when (equal name "org-protocol-capture")
      (delete-other-windows)
      (modify-frame-parameters nil '((z-group . above)))
      (select-frame-set-input-focus (selected-frame)))))

;; Delete frame after done
(defun my//org-protocol-after-capture-hook ()
  (let ((name (cdr (assoc 'name (frame-parameters)))))
    (when (equal name "org-protocol-capture")
      (delete-frame))))

(use-package org-protocol
  :ensure nil
  :demand t
  :hook ((org-capture-mode . my//org-protocol-capture-hook)
         (org-capture-after-finalize . my//org-protocol-after-capture-hook)))
