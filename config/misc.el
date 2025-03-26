;; No dialog boxes
;; (setq use-dialog-box nil)
;; Disable bell
;; (setq ring-bell-function 'ignore)
;; Always ask for y/n instead of yes/no
(fset 'yes-or-no-p 'y-or-n-p)
;; Ask before exiting emacs
(setq confirm-kill-emacs 'yes-or-no-p)

;; Set fill column
(setq-default fill-column 120)

;; Enable all disabled commands
;; (setq disabled-command-hook nil)
;; (setq disabled-command-function nil)

;; Enable indentation and completion using the TAB key
(setq tab-always-indent 'complete)

;; Disable suspend-frame keybinding
(global-unset-key (kbd "C-z"))

;; Always follow VC links
(setq vc-follow-symlinks t)

;; Disable show matching parens
(show-paren-mode 0)

;; Disable blinking cursor
(blink-cursor-mode 0)
;; Set cursor to bar
;; (setq-default cursor-type 'bar)

;; Highlight current line
;; (global-hl-line-mode 1)

;; Prettify symbols
;; (setq prettify-symbols-unprettify-at-point t)
;; (global-prettify-symbols-mode)

;; Configure line numbers
(add-hook 'display-line-numbers-mode-hook (lambda () (set-face-attribute 'line-number-current-line nil :background 'unspecified)))

;; Configure fringe
(setq-default left-fringe-width 10)
(setq-default right-fringe-width 10)
(setq-default indicate-buffer-boundaries 'right)

;; Show all files on completion
;; (setq completion-ignored-extensions nil)

(use-package eldoc
  :diminish eldoc-mode
  :ensure nil)
