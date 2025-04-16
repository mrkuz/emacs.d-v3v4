;; MacOS
(when (eq system-type 'darwin)
  (setq mac-right-option-modifier 'none)
  ;; Focus frame after start
  (add-hook 'emacs-startup-hook (lambda ()
                                  (if (not (daemonp))
                                      (x-focus-frame nil))))
  (add-hook 'server-after-make-frame-hook (lambda () (x-focus-frame nil))))
