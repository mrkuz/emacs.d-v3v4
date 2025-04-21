(defvar my//gptel-chat "*llama3.1*")
(defvar my//code-snippet-directive "If asked to write code, provide only the snippets without markers")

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

(defun my/gptel-send ()
  "Send prompt to gptel and insert result"
  (interactive)
  (let ((prompt (read-string "Prompt: ")))
    (gptel-request prompt :system my//code-snippet-directive)))

(defun my/gptel-rewrite ()
  "Ask gptel to rewrite"
  (interactive)
  (let ((prompt (read-string "Rewrite: ")))
    (gptel--suffix-rewrite prompt)))

(use-package gptel
  :demand t
  :hook (gptel-mode . visual-line-mode)
  :config
  (require 'gptel-rewrite)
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
  (setf (alist-get 'org-mode gptel-prompt-prefix-alist) ">>> ")
  (setf (alist-get 'org-mode gptel-response-prefix-alist) "---\n")
  (add-to-list 'gptel-directives `(rewrite . ,my//code-snippet-directive))
  :custom
  (gptel-rewrite-default-action 'merge)
  (gptel-use-header-line t)
  (gptel-org-branching-context t)
  (gptel-default-mode 'org-mode))
