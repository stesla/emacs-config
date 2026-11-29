(set-terminal-coding-system 'utf-8)
(set-keyboard-coding-system 'utf-8)
(prefer-coding-system 'utf-8)

(ansi-color-for-comint-mode-on)

(defalias 'yes-or-no-p 'y-or-n-p)

(require 'uniquify)

(setq backup-by-copying t
      confirm-kill-emacs 'yes-or-no-p
      custom-file (expand-file-name "custom.el" user-emacs-directory)
      echo-keystrokes 0.1
      font-lock-maximum-decoration t
      inhibit-startup-message t
      kill-whole-line t
      load-prefer-newer t
      require-final-newline t
      select-enable-clipboard t
      transient-mark-mode t
      uniquify-buffer-name-style 'forward
      visible-bell t)

;; Transparently open compressed files
(auto-compression-mode t)

;; Automatically pick up changes on the filesystem
(global-auto-revert-mode 1)

;; Enable syntax highlighting for older Emacsen that have it off
(global-font-lock-mode t)

;; Automatically insert closing parents
(electric-pair-mode t)

;; Highlight matching parentheses when the point is on them.
(show-paren-mode 1)

;; Show the column number in the modeline
(column-number-mode 1)

;; Prefer spaces to tabs
(set-default 'indent-tabs-mode nil)

;; Show empty lines
(set-default 'indicate-empty-lines t)

;; Automatically save your place in files
(save-place-mode t)

;; Save history in minibuffer to keep recent commands easily accessible
(savehist-mode t)

;; Keep track of open files
(recentf-mode t)

;; Seed the random-number generator
(random t)

;; I use these all the time, enable them by default.
(put 'upcase-region 'disabled nil)
(put 'narrow-to-region 'disabled nil)

;; Display line numbers only when in programming modes
(add-hook 'prog-mode-hook 'display-line-numbers-mode)
