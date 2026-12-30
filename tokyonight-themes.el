;;; tokyonight-themes.el --- TokyoNight themes. -*- lexical-binding: t; -*-

;; Package-Requires: ((emacs "29.1") (modus-themes "5.0.0"))
;; Keywords: faces, themes

;;; Commentary:
;;; TokyoNight themes implemented as derivatives of the Modus themes.
;;; Code:

(require 'cl-lib)
(require 'subr-x)
(require 'modus-themes)

(defgroup tokyonight-themes nil
  "TokyoNight themes."
  :group 'faces)

(defconst tokyonight-themes-with-properties
  '((tokyonight-day tokyonight-themes "TokyoNight Day" light tokyonight-day-palette nil tokyonight-day-palette-overrides)
    (tokyonight-moon tokyonight-themes "TokyoNight Moon" dark tokyonight-moon-palette nil tokyonight-moon-palette-overrides)
    (tokyonight-night tokyonight-themes "TokyoNight Night" dark tokyonight-night-palette nil tokyonight-night-palette-overrides)
    (tokyonight-storm tokyonight-themes "TokyoNight Storm" dark tokyonight-storm-palette nil tokyonight-storm-palette-overrides))
  "Properties of the TokyoNight themes.")

(defvar tokyonight-themes--declared-p nil)

(defun tokyonight-themes-declare-themes ()
  "Declare the TokyoNight themes."
  (unless tokyonight-themes--declared-p
    (dolist (theme tokyonight-themes-with-properties)
      (apply #'modus-themes-declare theme)
      (modus-themes-register (car theme)))
    (setq tokyonight-themes--declared-p t)))

(tokyonight-themes-declare-themes)

(defconst tokyonight-themes-palette-common
  '((fringe unspecified)
    (fg-region unspecified)
    (bg-diff-context bg-main)

    (bg-tab-bar bg-alt)
    (bg-tab-current bg-main)
    (bg-tab-other fg-gutter)

    (fg-link-symbolic cyan)
    (underline-link teal)
    (underline-link-visited magenta)
    (underline-link-symbolic cyan)

    (bg-mode-line-active bg-alt)
    (bg-mode-line-inactive bg-dim)
    (fg-mode-line-active fg-alt)
    (fg-mode-line-inactive fg-gutter)
    (border-mode-line-active bg-mode-line-active)
    (border-mode-line-inactive bg-mode-line-inactive)

    (bg-line-number-active unspecified)
    (fg-line-number-active orange)
    (bg-line-number-inactive unspecified)
    (fg-line-number-inactive fg-gutter)

    (bg-prominent-err bg-err)
    (bg-prominent-warning bg-warning)
    (bg-prominent-note bg-info)
    (fg-prominent-err err)
    (fg-prominent-warning warning)
    (fg-prominent-note info)

    (bg-space unspecified)
    (fg-space fg-gutter)

    (bg-active-argument bg-warning)
    (fg-active-argument warning)
    (bg-active-value bg-info)
    (fg-active-value info)

    (bg-mark-delete bg-err)
    (fg-mark-delete err)
    (bg-mark-select bg-info)
    (fg-mark-select info)
    (bg-mark-other bg-warning)
    (fg-mark-other warning)

    (bg-search-current bg-red-intense)
    (fg-search-current fg-main)
    (bg-search-lazy bg-blue-intense)
    (fg-search-lazy fg-main)
    (bg-search-static bg-yellow-nuanced)
    (fg-search-static fg-main)
    (bg-search-replace bg-yellow-subtle)
    (fg-search-replace fg-main)
    (bg-search-rx-group-0 bg-blue-subtle)
    (fg-search-rx-group-0 fg-main)
    (bg-search-rx-group-1 bg-green-subtle)
    (fg-search-rx-group-1 fg-main)
    (bg-search-rx-group-2 bg-red-subtle)
    (fg-search-rx-group-2 fg-main)
    (bg-search-rx-group-3 bg-magenta-subtle)
    (fg-search-rx-group-3 fg-main)

    (fg-completion-match-0 accent-0)
    (fg-completion-match-1 accent-1)
    (fg-completion-match-2 accent-2)
    (fg-completion-match-3 accent-3)

    (fg-heading-0 fg-main)
    (fg-heading-1 rainbow-0)
    (fg-heading-2 rainbow-1)
    (fg-heading-3 rainbow-2)
    (fg-heading-4 rainbow-3)
    (fg-heading-5 rainbow-4)
    (fg-heading-6 rainbow-5)
    (fg-heading-7 rainbow-6)
    (fg-heading-8 rainbow-7)

    (bracket fg-dark)
    (delimiter blue5)
    (docmarkup dark5)
    (number orange)
    (operator blue5)
    (property green1)
    (punctuation fg-main)

    (err red1)
    (warning yellow)
    (info blue2)
    (underline-err red1)
    (underline-warning yellow)
    (underline-note teal)
    (modeline-err red1)
    (modeline-warning yellow)
    (modeline-info blue2)

    (fg-link teal)
    (fg-link-visited magenta)
    (name magenta)
    (keybind blue)
    (identifier magenta)
    (fg-prompt cyan)

    (builtin blue1)
    (comment comment)
    (constant orange)
    (fnname blue)
    (fnname-call blue)
    (keyword purple)
    (preprocessor cyan)
    (docstring comment)
    (string green)
    (type blue1)
    (variable fg-main)
    (variable-use fg-main)
    (rx-backslash blue5)
    (rx-construct blue6)

    (accent-0 blue)
    (accent-1 magenta)
    (accent-2 teal)
    (accent-3 orange)

    (date-common cyan)
    (date-deadline red)
    (date-deadline-subtle red1)
    (date-event fg-alt)
    (date-holiday orange)
    (date-holiday-other blue)
    (date-now fg-main)
    (date-range fg-alt)
    (date-scheduled green)
    (date-scheduled-subtle green1)
    (date-weekday cyan)
    (date-weekend purple)

    (fg-prose-code teal)
    (prose-done green)
    (fg-prose-macro magenta)
    (prose-metadata comment)
    (prose-metadata-value fg-alt)
    (prose-table fg-alt)
    (prose-table-formula orange)
    (prose-tag comment)
    (prose-todo orange)
    (fg-prose-verbatim green)

    (mail-cite-0 teal)
    (mail-cite-1 green)
    (mail-cite-2 comment)
    (mail-cite-3 dark5)
    (mail-part teal)
    (mail-recipient blue)
    (mail-subject fg-main)
    (mail-other fg-alt)

    (rainbow-0 blue)
    (rainbow-1 yellow)
    (rainbow-2 green)
    (rainbow-3 teal)
    (rainbow-4 magenta)
    (rainbow-5 purple)
    (rainbow-6 orange)
    (rainbow-7 red)
    (rainbow-8 cyan))
  "Palette mappings shared by all TokyoNight themes.")

(defun tokyonight-themes-generate-palette (base-colors)
  "Generate the TokyoNight palette entries from BASE-COLORS."
  (let* ((c (lambda (name)
              (or (car (alist-get name base-colors))
                  (error "TokyoNight palette lacks `%s'" name))))
         (bl (lambda (fg bg alpha)
               (modus-themes-generate-color-blend
                (funcall c fg) (funcall c bg) alpha)))
         (hues '((red red red1 red1)
                 (green green green1 green)
                 (yellow yellow orange yellow)
                 (blue blue cyan blue)
                 (magenta magenta purple magenta)
                 (cyan cyan blue2 cyan)))
         (named
          (append
           `((bg-main ,(funcall c 'bg))
             (bg-dim ,(funcall c 'bg-dark))
             (bg-alt ,(funcall c 'bg-dark1))
             (fg-main ,(funcall c 'fg))
             (fg-dim ,(funcall c 'comment))
             (fg-alt ,(funcall c 'fg-dark))
             (bg-active ,(funcall c 'bg-hl))
             (bg-inactive ,(funcall c 'bg-dark))
             (border ,(modus-themes-generate-color-blend (funcall c 'bg) "#000000" 0.8))
             (cursor ,(funcall c 'fg))
             (bg-completion ,(funcall c 'bg-hl))
             (bg-popup ,(funcall c 'bg-dark))
             (bg-hover ,(funcall c 'bg-hl))
             (bg-hover-secondary ,(funcall c 'bg-hl))
             (bg-hl-line ,(funcall c 'bg-hl))
             (bg-paren-match ,(funcall c 'bg-hl))
             (bg-paren-expression ,(funcall c 'bg-hl))
             (fg-paren-match ,(funcall c 'orange))
             (bg-region ,(funcall bl 'blue0 'bg 0.4))
             (bg-err ,(funcall bl 'red1 'bg 0.1))
             (bg-warning ,(funcall bl 'yellow 'bg 0.1))
             (bg-info ,(funcall bl 'blue2 'bg 0.1)))
           (cl-loop for (name warmer cooler faint) in hues
                    nconc `((,(intern (format "%s-warmer" name)) ,(funcall c warmer))
                            (,(intern (format "%s-cooler" name)) ,(funcall c cooler))
                            (,(intern (format "%s-faint" name)) ,(funcall c faint))
                            (,(intern (format "%s-intense" name)) ,(funcall c name))))
           (cl-loop for (name accent) in '((red red1) (green green2) (yellow yellow)
                                           (blue blue0) (magenta magenta) (cyan cyan))
                    nconc `((,(intern (format "bg-%s-intense" name)) ,(funcall bl accent 'bg 0.30))
                            (,(intern (format "bg-%s-subtle" name)) ,(funcall bl accent 'bg 0.20))
                            (,(intern (format "bg-%s-nuanced" name)) ,(funcall bl accent 'bg 0.10))))
           (cl-loop for (name accent) in '((added green2) (changed blue7) (removed red1))
                    nconc `((,(intern (format "bg-%s" name)) ,(funcall bl accent 'bg 0.15))
                            (,(intern (format "bg-%s-faint" name)) ,(funcall bl accent 'bg 0.10))
                            (,(intern (format "bg-%s-refine" name)) ,(funcall bl accent 'bg 0.25))
                            (,(intern (format "bg-%s-fringe" name)) ,(funcall c accent))
                            (,(intern (format "fg-%s" name)) ,(funcall c accent))
                            (,(intern (format "fg-%s-intense" name)) ,(funcall c accent)))))))
    (append named base-colors)))

(defconst tokyonight-themes-custom-faces
  '(`(success ((,c :inherit modus-themes-bold :foreground ,green1))))
  "Custom faces for the TokyoNight themes.")

;;;###autoload
(define-minor-mode tokyonight-themes-take-over-modus-themes-mode
  "When enabled, all Modus themes commands consider only TokyoNight themes."
  :global t
  :init-value nil)

(cl-defmethod modus-themes-get-themes (&context (tokyonight-themes-take-over-modus-themes-mode (eql t)))
  "Return TokyoNight themes when take-over mode is enabled."
  (if-let* ((themes (modus-themes-get-all-known-themes 'tokyonight-themes))
            (sorted-a-z (sort themes #'string-lessp))
            (sorted-light-dark (modus-themes-sort sorted-a-z 'light)))
      sorted-light-dark
    (modus-themes-sort (sort (mapcar #'car tokyonight-themes-with-properties) #'string-lessp) 'light)))

;;;; Convenience commands

;;;###autoload (autoload 'tokyonight-themes-toggle "tokyonight-themes")
(modus-themes-define-derivative-command tokyonight-themes toggle)

;;;###autoload (autoload 'tokyonight-themes-select "tokyonight-themes")
(modus-themes-define-derivative-command tokyonight-themes select)

;;;###autoload (autoload 'tokyonight-themes-select-light "tokyonight-themes")
(modus-themes-define-derivative-command tokyonight-themes select-light)

;;;###autoload (autoload 'tokyonight-themes-select-dark "tokyonight-themes")
(modus-themes-define-derivative-command tokyonight-themes select-dark)

;;;###autoload (autoload 'tokyonight-themes-rotate "tokyonight-themes")
(modus-themes-define-derivative-command tokyonight-themes rotate)

;;;###autoload (autoload 'tokyonight-themes-rotate-light "tokyonight-themes")
(modus-themes-define-derivative-command tokyonight-themes rotate-light)

;;;###autoload (autoload 'tokyonight-themes-rotate-dark "tokyonight-themes")
(modus-themes-define-derivative-command tokyonight-themes rotate-dark)

;;;###autoload (autoload 'tokyonight-themes-list-colors "tokyonight-themes")
(modus-themes-define-derivative-command tokyonight-themes list-colors)

;;;###autoload (autoload 'tokyonight-themes-list-colors-current "tokyonight-themes")
(modus-themes-define-derivative-command tokyonight-themes list-colors-current)

;;;###autoload (autoload 'tokyonight-themes-load-random "tokyonight-themes")
(modus-themes-define-derivative-command tokyonight-themes load-random)

;;;###autoload (autoload 'tokyonight-themes-load-random-light "tokyonight-themes")
(modus-themes-define-derivative-command tokyonight-themes load-random-light)

;;;###autoload (autoload 'tokyonight-themes-load-random-dark "tokyonight-themes")
(modus-themes-define-derivative-command tokyonight-themes load-random-dark)

;;;; Add themes from package to path

;;;###autoload
(when load-file-name
  (let ((dir (file-name-directory load-file-name)))
    (unless (equal dir (expand-file-name "themes/" data-directory))
      (add-to-list 'custom-theme-load-path dir))))

(provide 'tokyonight-themes)
;;; tokyonight-themes.el ends here
