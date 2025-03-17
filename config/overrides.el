;; MacOS
(when (eq system-type 'darwin)
  (set-face-attribute 'default nil :family "Ubuntu Mono" :height 140)
  (setq-default line-spacing 2)
  (setq mac-right-option-modifier 'none)
  ;; Focus frame after start
  (add-hook 'emacs-startup-hook (lambda ()
                                  (if (not (daemonp))
                                      (x-focus-frame nil))))
  (add-hook 'server-after-make-frame-hook (lambda () (x-focus-frame nil))))
