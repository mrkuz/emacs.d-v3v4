(defvar my//gptel-chat "*llama3.1*")

(defun my/gptel-send-to-chat ()
  "Send prompt to gptel chat"
  (interactive)
  (let (
        (prompt (read-string "Prompt: "))
        (is-region (use-region-p))
        (region (filter-buffer-substring (if (mark) (mark) (point)) (point)))
        )
    (gptel my//gptel-chat)
    (with-current-buffer my//gptel-chat
      (insert prompt)
      (when is-region
        (insert "\n")
        (insert region))
      (gptel-send)
      (display-buffer (current-buffer)))))

(use-package gptel
  :hook (gptel-mode . visual-line-mode)
  :config
  (add-hook 'gptel-post-stream-hook 'gptel-auto-scroll)
  (add-hook 'gptel-post-response-functions 'gptel-end-of-response)
  (setq backend-ollama-llama (gptel-make-ollama "llama3.1"
                               :host "localhost:11434"
                               :stream t
                               :models '(llama3.1:latest)))
  (setq backend-ollama-qwen (gptel-make-ollama "qwen2.5"
                              :host "localhost:11434"
                              :stream t
                              :models '(qwen2.5-coder:latest)))
  (setq gptel-backend backend-ollama-llama)
  (setq gptel-model 'llama3.1:latest)
  (setf (alist-get 'org-mode gptel-prompt-prefix-alist) "** ")
  (setf (alist-get 'org-mode gptel-response-prefix-alist) "")
  :custom
  (gptel-rewrite-default-action 'merge)
  (gptel-use-header-line t)
  (gptel-org-branching-context t)
  (gptel-default-mode 'org-mode))
