(use-package hydra)
(elpaca-wait)

(defhydra my/hydra-create (:color blue :hint nil :pre (message "Create"))
  "
  _s_ Scratch buffer
  _t_ Terminal
  "
  ("s" crux-create-scratch-buffer)
  ("t" multi-vterm)
  ("q" nil))

(defhydra my/hydra-desktop (:color blue :hint nil :pre (message "Desktop"))
  "
  _s_ Save
  _r_ Restore
  "
  ("s" (desktop-save desktop-dirname))
  ("r" desktop-read)
  ("q" nil))

(defhydra my/hydra-edit (:color blue :hint nil :pre (message "Edit"))
  "
  _d_ Duplicate
  _f_ Format buffer
  _s_ Insert snippet
  "
  ("d" crux-duplicate-current-line-or-region)
  ("f" crux-cleanup-buffer-or-region)
  ("s" yas-insert-snippet)
  ("q" nil))

(defhydra my/hydra-goto (:color blue :hint nil :pre (message "Go to"))
  "
  _l_ Last change
  "
  ("l" goto-last-change)
  ("q" nil))

(defhydra my/hydra-open (:color blue :hint nil :pre (message "Open"))
  "
  _c_ Emacs configuration
  _r_ Recent file
  _t_ todo.org
  "
  ("c" (find-file user-init-file))
  ("r" consult-recent-file)
  ("t" my/org-find-todo)
  ("q" nil))

(defhydra my/hydra-help (:color blue :hint nil :pre (message "Help"))
  "
  _._ Describe at point
  _s_ Describe symbol
  "
  ("." helpful-at-point)
  ("s" helpful-symbol)
  ("q" nil))

(defhydra my/hydra-git (:color blue :hint nil :pre (message "Git"))
  "
  _f_ Act on file     _d_ Diff hunk
  _c_ Run command     _r_ Revert hunk
  _s_ Show status
  "
  ("d" git-gutter:popup-hunk)
  ("f" magit-file-dispatch)
  ("c" magit-dispatch)
  ("r" git-gutter:revert-hunk)
  ("s" magit-status)
  ("q" nil))

(defhydra my/hydra-packages (:color blue :hint nil :pre (message "Packages"))
  "
  _u_ Update all
  _t_ Try
  _m_ Manage packages
  "
  ("m" elpaca-manager)
  ("t" elpaca-try)
  ("u" my/elpaca-update)
  ("q" nil))

(defhydra my/hydra-toggle (:color blue :hint nil :pre (message "Toggle"))
  "
  _l_ Display line nunbers     _w_ Whitespace mode
  _v_ Visual line mode
  _r_ Read-only mode
  "
  ("l" display-line-numbers-mode)
  ("r" view-mode)
  ("v" visual-line-mode)
  ("w" whitespace-mode)
  ("q" nil))

(defhydra my/hydra-spelling (:color blue :hint nil :pre (message "Spelling"))
  "
  _._ Correct at point
  _n_ Correct next
  _p_ Correct previous
  "
  ("." flyspell-correct-at-point)
  ("n" flyspell-correct-next)
  ("p" flyspell-correct-move)
  ("q" nil))

(defhydra my/hydra-ai (:color blue :hint nil :pre (message "AI"))
  "
  _a_ Ask             _i_ Insetr
  _c_ Open chat       _r_ Rewrite
  _s_ Send to chat
  "
  ("a" gptel-send)
  ("c" gptel)
  ("i" my/gptel-send)
  ("r" my/gptel-rewrite)
  ("s" my/gptel-send-to-chat)
  ("q" nil))

(defhydra my/hydra (:color blue :hint nil :pre (message "General commands"))
  "
  _c_ Create…   _e_ Edit…      _s_ Spelling…    _P_ Packages…   _x_   Expand region    _R_ Reload configuration
  _o_ Open…     _G_ Git…       _h_ Help…        _a_ AI          _;_   Embark
  _g_ Go to…    _t_ Toggle…    _D_ Desktop…                   _TAB_ Snippet
  "
  (";" embark-act)
  ("a" my/hydra-ai/body)
  ("c" my/hydra-create/body)
  ("D" my/hydra-desktop/body)
  ("e" my/hydra-edit/body)
  ("g" my/hydra-goto/body)
  ("G" my/hydra-git/body)
  ("h" my/hydra-help/body)
  ("o" my/hydra-open/body)
  ("R" (load-file user-init-file))
  ("s" my/hydra-spelling/body)
  ("P" my/hydra-packages/body)
  ("t" my/hydra-toggle/body)
  ("T" my/hydra-tools/body)
  ("x" er/expand-region)
  ("TAB" yas-expand)
  ("q" nil))

(global-set-key (kbd "C-;") 'my/hydra/body)
(global-set-key (kbd "C-ö") 'my/hydra/body)
