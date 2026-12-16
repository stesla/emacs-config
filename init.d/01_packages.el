(require 'package)

(add-to-list 'package-archives
      '("melpa" . "https://melpa.org/packages/"))

(unless package-archive-contents
  (package-refresh-contents))

(unless (package-installed-p 'vc-use-package)
  (package-vc-install "https://github.com/slotThe/vc-use-package"))
(require 'vc-use-package)

(use-package ef-themes
  :ensure t
  :config
  (modus-themes-load-theme 'ef-dream))

(use-package magit
  :ensure t
  :bind (("C-c g" . magit-status)))

(use-package paredit
  :ensure t
  :hook ((emacs-lisp-mode . enable-paredit-mode)
         (lisp-mode . enable.paredit-mode)
         (lisp-interaction-mode . enable-paredit-mode)
         (scheme-mode . enable-paredit-mode)))

(use-package breadcrumb
  :vc (:fetcher github :repo joaotavora/breadcrumb)
  :init (breadcrumb-mode))

(use-package dockerfile-mode
  :ensure t)

(use-package yaml-mode
  :ensure t)
