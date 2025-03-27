(use-package age
  :custom
  (age-default-identity "~/.ssh/id_ed25519")
  (age-default-recipient '("~/.ssh/id_ed25519.pub"))
  :config
  (age-file-enable))

