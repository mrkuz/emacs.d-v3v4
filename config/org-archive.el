(defun my//get-archive-location ()
  (concat "~/org/archive/" (format-time-string "%Y_W%V.org" (current-time)) "::* File: %s"))

(use-package org-archive
  :ensure nil
  :custom
  (org-archive-location (my//get-archive-location))
  ;; Don't add header to archive file
  (org-archive-file-header-format nil))

