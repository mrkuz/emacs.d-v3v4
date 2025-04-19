(defun my/org-find-todo ()
  "Open configuration file"
  (interactive)
  (find-file (concat org-directory "/todo.org")))

(defun my/org-create-ids ()
  "Add IDs to all headings"
  (interactive)
  (org-map-entries 'org-id-get-create))

;; Ask for timestamp for some states
(defun my//org-trigger-hook (args)
  (setq new-state (plist-get args :to))
  (when (or (string-equal new-state "SCHEDULED")
            (string-equal new-state "REMINDER"))
    (run-with-timer 0 nil (lambda () (org-schedule t))))
  (when (string-equal new-state "STAGED")
    (run-with-timer 0 nil (lambda () (org-deadline t)))))

(use-package org
  :ensure nil
  :init
  (setq org-directory "~/org")
  :custom
  ;; Hide ephasis marker characters
  (org-hide-emphasis-markers t)
  ;; Open files with two levels open
  (org-startup-folded 'show2levels)
  ;; Add tags immediate after the headline
  (org-tags-column 0)
  ;; Never add blank lines before new entries
  (org-blank-before-new-entry '((heading . nil) (plain-list-item . nil)))
  ;; Stop after TODO keyword and before tags on first C-a/C-e
  (org-special-ctrl-a/e t)
  ;; Insert log notes into LOGBOOK
  (org-log-into-drawer t)
  ;; Use IDs for linking
  (org-id-link-to-org-use-id t)
  ;; TODO keywords
  (org-todo-keywords '(
                       (sequence "TODO(t!)" "NEXT(n!)" "SCHEDULED(.!)" "STAGED(:!)" "WAITING(w!)" "|" "DONE(d!)" "CANCELED(c!)")
                       (sequence "OPEN(o!)" "|" "DONE(d!)")
                       (sequence "REMINDER(r!)" "|" "DONE(d!)")
                       (sequence "PROJECT(p!)" "ON_HOLD(h!)" "|" "DONE(d!)" "CANCELED(c!)")))
  ;; Customize ellipsis
  (org-ellipsis " …")
  :custom-face
  (org-ellipsis ((nil :underline nil)))
  ;; :config
  ;; (require 'org-mouse)
  :bind (("C-c l" . 'org-store-link))
  :hook (org-trigger . my//org-trigger-hook))
