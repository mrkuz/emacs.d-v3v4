(use-package org-agenda
  :ensure nil
  :custom
  (org-agenda-files '("~/org/todo.org" "~/org/projects/"))
  :bind (("C-c a" . 'org-agenda)))

