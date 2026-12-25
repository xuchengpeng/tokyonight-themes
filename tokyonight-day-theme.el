;;; tokyonight-day-theme.el --- TokyoNight Day. -*- lexical-binding: t -*-
;;; Commentary:
;;; Code:

(require 'tokyonight-themes)

(defconst tokyonight-day-palette
  (modus-themes-generate-palette
   (tokyonight-themes-generate-palette
    '((bg "#e1e2e7")
      (bg-dark "#d0d5e3")
      (bg-dark1 "#c1c9df")
      (bg-hl "#c4c8da")
      (blue0 "#7890dd")
      (blue "#2e7de9")
      (blue1 "#188092")
      (blue2 "#07879d")
      (blue5 "#006a83")
      (blue6 "#2e5857")
      (blue7 "#92a6d5")
      (comment "#848cb5")
      (cyan "#007197")
      (dark3 "#8990b3")
      (dark5 "#68709a")
      (fg "#3760bf")
      (fg-dark "#6172b0")
      (fg-gutter "#a8aecb")
      (green "#587539")
      (green1 "#387068")
      (green2 "#38919f")
      (magenta "#9854f1")
      (magenta2 "#d20065")
      (orange "#b15c00")
      (purple "#7847bd")
      (red "#f52a65")
      (red1 "#c64343")
      (teal "#118c74")
      (terminal-black "#a1a6c5")
      (yellow "#8c6c3e")))
   nil
   nil
   tokyonight-themes-palette-common)
  "TokyoNight Day palette.")

(defcustom tokyonight-day-palette-overrides nil
  "Overrides for `tokyonight-day-palette'."
  :group 'tokyonight-themes
  :type '(repeat (list symbol (choice symbol string)))
  :link '(info-link "(modus-themes) Palette overrides"))

(modus-themes-theme
 'tokyonight-day
 'tokyonight-themes
 "TokyoNight Day"
 'light
 'tokyonight-day-palette
 nil
 'tokyonight-day-palette-overrides
 'tokyonight-themes-custom-faces)

(provide 'tokyonight-day-theme)
;;; tokyonight-day-theme.el ends here
