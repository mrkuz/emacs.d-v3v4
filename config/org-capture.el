(defun my//org-capture-finalize-hook ()
  (org-id-get-create)
  (org-set-property "CREATED" (format-time-string (org-time-stamp-format t t) (current-time))))

(use-package org-capture
  :ensure nil
  :custom
  (org-capture-templates '(("b" "Backlog entry" entry (file+olp "todo.org" "Backlog")
                            "** %?\n%i" :prepend t)))
  :hook (org-capture-prepare-finalize . my//org-capture-finalize-hook)
  :bind (("C-c c" . 'org-capture)))
