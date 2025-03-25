;; Enable recursive minibuffers
;; (setq enable-recursive-minibuffers t)
;; (minibuffer-depth-indicate-mode 1)

(use-package minibuffer
  :ensure nil
  :hook (minibuffer-setup . cursor-intangible-mode)
  :custom
  ;; See: https://github.com/minad/vertico
  (minibuffer-prompt-properties '(read-only t cursor-intangible t face minibuffer-prompt)))

;; Hide commands in M-x which do not work in the current mode
(setq read-extended-command-predicate #'command-completion-default-include-p)

;; Persist history over restarts
(use-package savehist
  :ensure nil
  :init
  (savehist-mode)
  :custom
  (history-length 100))
