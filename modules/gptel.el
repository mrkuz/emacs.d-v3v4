(defun my/gptel-send ()
  "Send prompt to gptel"
  (interactive)
  (let ((prompt (read-string "Prompt: ")))
    (kill-new prompt))
  (when (use-region-p)
    (kill-append "\n" nil)
    (kill-append (filter-buffer-substring (mark) (point)) nil))
  (gptel--suffix-send '("y" "g*Ollama*"))
  (pop kill-ring)
  (setq kill-ring-yank-pointer kill-ring))

(use-package gptel
  :config
  (require 'gptel-transient)
  (add-hook 'gptel-post-stream-hook 'gptel-auto-scroll)
  (add-hook 'gptel-post-response-functions 'gptel-end-of-response)
  (setq gptel-model 'qwen2.5-coder:latest
        gptel-backend (gptel-make-ollama "Ollama"
                        :host "localhost:11434"
                        :stream t
                        :models '(qwen2.5-coder:latest))))
