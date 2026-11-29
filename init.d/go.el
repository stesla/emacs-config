(use-package go-mode
  :ensure t
  :bind (:map go-mode-map
              ("C-c C-f" . 'gofmt))
  :hook (before-save . gofmt-before-save))
