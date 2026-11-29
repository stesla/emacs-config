;; Remove extra UI clutter
(mouse-wheel-mode t)
(blink-cursor-mode -1)
(tool-bar-mode -1)
(menu-bar-mode -1)
(scroll-bar-mode -1)
(tooltip-mode -1)

;; Set the window title when we're in a windowing environment
(when window-system
  (setq frame-title-format '(buffer-file-name "%f" ("%b"))))

;; Set the font. Note: height = px * 100
(set-face-attribute 'default nil :font "Ubuntu Mono" :height 120)

;; Resize by pixels instead of whole characters
(setq window-resize-pixelwise t
      frame-resize-pixelwise t)
