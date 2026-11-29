;; Performance tweaks for modern machines
(setq gc-cons-threshold 100000000) ; 100 mb
(setq read-process-output-max (* 1024 1024)) ; 1mb

(defconst st-init-dir (expand-file-name "init.d" user-emacs-directory))

(if (file-exists-p st-init-dir)
    (dolist (file (directory-files st-init-dir t "\\.el$"))
      (load file)))
