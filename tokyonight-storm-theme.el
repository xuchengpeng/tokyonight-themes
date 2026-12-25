;;; tokyonight-storm-theme.el --- TokyoNight Storm. -*- lexical-binding: t -*-
;;; Commentary:
;;; Code:

(require 'tokyonight-themes)

(defconst tokyonight-storm-palette
  (modus-themes-generate-palette
   (tokyonight-themes-generate-palette
    '((bg "#24283b")
      (bg-dark "#1f2335")
      (bg-dark1 "#1b1e2d")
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
  "TokyoNight Storm palette.")

(defcustom tokyonight-storm-palette-overrides nil
  "Overrides for `tokyonight-storm-palette'."
  :group 'tokyonight-themes
  :type '(repeat (list symbol (choice symbol string)))
  :link '(info-link "(modus-themes) Palette overrides"))

(modus-themes-theme
 'tokyonight-storm
 'tokyonight-themes
 "TokyoNight Storm"
 'dark
 'tokyonight-storm-palette
 nil
 'tokyonight-storm-palette-overrides
 'tokyonight-themes-custom-faces)

(provide 'tokyonight-storm-theme)
;;; tokyonight-storm-theme.el ends here
