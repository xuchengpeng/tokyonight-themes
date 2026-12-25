;;; tokyonight-night-theme.el --- TokyoNight Night. -*- lexical-binding: t -*-
;;; Commentary:
;;; Code:

(require 'tokyonight-themes)

(defconst tokyonight-night-palette
  (modus-themes-generate-palette
   (tokyonight-themes-generate-palette
    '((bg "#1a1b26")
      (bg-dark "#16161e")
      (bg-dark1 "#0c0e14")
      (bg-hl "#292e42")
      (blue0 "#3d59a1")
      (blue "#7aa2f7")
      (blue1 "#2ac3de")
      (blue2 "#0db9d7")
      (blue5 "#89ddff")
      (blue6 "#b4f9f8")
      (blue7 "#394b70")
      (comment "#565f89")
      (cyan "#7dcfff")
      (dark3 "#545c7e")
      (dark5 "#737aa2")
      (fg "#c0caf5")
      (fg-dark "#a9b1d6")
      (fg-gutter "#3b4261")
      (green "#9ece6a")
      (green1 "#73daca")
      (green2 "#41a6b5")
      (magenta "#bb9af7")
      (magenta2 "#ff007c")
      (orange "#ff9e64")
      (purple "#9d7cd8")
      (red "#f7768e")
      (red1 "#db4b4b")
      (teal "#1abc9c")
      (terminal-black "#414868")
      (yellow "#e0af68")))
   nil
   nil
   tokyonight-themes-palette-common)
  "TokyoNight Night palette.")

(defcustom tokyonight-night-palette-overrides nil
  "Overrides for `tokyonight-night-palette'."
  :group 'tokyonight-themes
  :type '(repeat (list symbol (choice symbol string)))
  :link '(info-link "(modus-themes) Palette overrides"))

(modus-themes-theme
 'tokyonight-night
 'tokyonight-themes
 "TokyoNight Night"
 'dark
 'tokyonight-night-palette
 nil
 'tokyonight-night-palette-overrides
 'tokyonight-themes-custom-faces)

(provide 'tokyonight-night-theme)
;;; tokyonight-night-theme.el ends here
