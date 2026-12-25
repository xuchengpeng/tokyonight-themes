# tokyonight-themes

> A clean dark Visual Studio Code theme that celebrates the lights of Downtown [Tokyo at night](https://www.google.com/search?q=tokyo+night&newwindow=1&sxsrf=ACYBGNRiOGCstG_Xohb8CgG5UGwBRpMIQg:1571032079139&source=lnms&tbm=isch&sa=X&ved=0ahUKEwiayIfIhpvlAhUGmuAKHbfRDaIQ_AUIEigB&biw=1280&bih=666&dpr=2).

Tokyo Night theme was firstly published as a plugin for Visual Studio Code, now it has many [other ports](https://github.com/tokyo-night/tokyo-night-vscode-theme#other-ports).

The color palettes adapt from [tokyonight.nvim](https://github.com/folke/tokyonight.nvim), which has four styles (day, night, storm, moon).

These themes are built on top of [modus-themes](https://github.com/protesilaos/modus-themes) (5.0 or newer).

## Install

Load a theme in your configuration:

```elisp
(use-package tokyonight-themes
  :vc (:url "https://github.com/xuchengpeng/tokyonight-themes")
  :config
  (setq modus-themes-to-toggle '(tokyonight-day tokyonight-moon))
  (tokyonight-themes-take-over-modus-themes-mode 1)
  (modus-themes-load-theme 'tokyonight-moon)
  (keymap-global-set "<f5>" #'modus-themes-toggle))
```

With `tokyonight-themes-take-over-modus-themes-mode` enabled, Modus commands only consider TokyoNight themes. The package also provides `tokyonight-themes-toggle`, `tokyonight-themes-select`, `tokyonight-themes-rotate`, `tokyonight-themes-load-random`, and the light/dark variants of those commands.

## Customize

The themes can be customized with palette overrides:

```elisp
(setq tokyonight-night-palette-overrides '((cursor red)))
```

See `modus-themes-common-palette-overrides` for the available mappings.

To add support for faces of other packages or your own faces, for example:

```elisp
(defun +themes-custom-faces (&rest _)
  (modus-themes-with-colors
    (custom-set-faces
     `(echo-bar-red-face ((t :foreground ,red)))
     `(echo-bar-green-face ((t :foreground ,green)))
     `(echo-bar-yellow-face ((t :foreground ,yellow)))
     `(echo-bar-blue-face ((t :foreground ,blue)))
     `(echo-bar-magenta-face ((t :foreground ,magenta)))
     `(echo-bar-cyan-face ((t :foreground ,cyan)))
     `(echo-bar-gray-face ((t :foreground ,comment))))))
(add-hook 'modus-themes-after-load-theme-hook #'+themes-custom-faces)
```
