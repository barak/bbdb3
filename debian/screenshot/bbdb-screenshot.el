;;; bbdb-screenshot.el --- stage Emacs for the screenshots.debian.net image  -*- lexical-binding: t -*-

;; Loaded by make-screenshot (which see) as "emacs -Q -l bbdb-screenshot.el".
;; Creates a throw-away BBDB of fictional people, then shows a mail
;; draft above the *BBDB* buffer, saves a screenshot, and exits.
;;
;; Environment:
;;   BBDB_LISP_DIR    directory holding the built BBDB lisp files
;;   BBDB_SHOT_DIR    scratch directory for the bbdb file
;;   BBDB_SHOT_OUT    file to write the screenshot to
;;   BBDB_SHOT_SIZE   "WIDTHxHEIGHT" in pixels to request for the frame

(setq inhibit-startup-screen t
      initial-scratch-message nil
      ring-bell-function #'ignore
      make-backup-files nil)

(add-to-list 'load-path (getenv "BBDB_LISP_DIR"))
(setq bbdb-file (expand-file-name "bbdb" (getenv "BBDB_SHOT_DIR")))

(tool-bar-mode -1)
(scroll-bar-mode -1)
(blink-cursor-mode -1)
(set-face-attribute 'default nil :family "DejaVu Sans Mono" :height 100)
(load-theme 'modus-operandi t)

(require 'bbdb-loaddefs)
(bbdb-initialize 'message)
(require 'bbdb-com)

;; Fictional data only: example.* domains, reserved phone number ranges.
(bbdb-create-internal
 :name '("Ada" . "Lovelace") :organization '("Analytical Engines Ltd")
 :mail '("ada@engines.example.org" "countess@example.com")
 :phone '(["work" "+44 20 7946 0123"] ["mobile" "+44 7700 900815"])
 :address '(["work" ("12 St James's Square") "London" "" "SW1Y 4JH"
             "United Kingdom"])
 :xfields '((notes . "Wrote the first published program.  Prefers mail to phone.")
            (birthday . "1815-12-10")))
(bbdb-create-internal
 :name '("Alan" . "Turing") :organization '("Bletchley Park")
 :mail '("alan@bletchley.example.org")
 :phone '(["work" "+44 1908 640404"])
 :xfields '((notes . "Marathon runner.  Ask about morphogenesis.")))
(bbdb-create-internal
 :name '("Grace" . "Hopper") :affix '("RADM") :aka '("Amazing Grace")
 :organization '("US Navy" "Eckert-Mauchly Computer Corp.")
 :mail '("grace@cobol.example.com")
 :phone '(["office" 202 555 0147 0])
 :address '(["home" ("1 Nanosecond Way") "Arlington" "VA" "22201" "USA"])
 :xfields '((notes . "Keeps a 30cm length of wire on her desk.")))
(bbdb-create-internal
 :name '("John" . "McCarthy") :organization '("Stanford AI Lab")
 :mail '("jmc@sail.example.edu")
 :phone '(["work" 650 555 0199 0])
 :xfields '((notes . "Lisp.")))
(bbdb-create-internal
 :name '("Kurt" . "Gödel") :organization '("Institute for Advanced Study")
 :mail '("kurt@ias.example.edu")
 :address '(["work" ("1 Einstein Drive") "Princeton" "NJ" "08540" "USA"]))
(bbdb-create-internal
 :name '("Emmy" . "Noether") :organization '("Universität Göttingen")
 :mail '("noether@math.example.de")
 :phone '(["work" "+49 551 555 0100"]))
(bbdb-save)

;; Top window: a mail draft.  Bottom window: the matching BBDB records.
(require 'message)
(setq user-full-name "Debian User"
      user-mail-address "user@example.net")
(message-mail "Ada Lovelace <ada@engines.example.org>"
              "Notes on the Analytical Engine"
              '((Cc . "Grace Hopper <grace@cobol.example.com>")))
(message-goto-body)
(insert "Dear Ada, Grace,\n\nI've attached my notes on Bernoulli numbers.\n")
(delete-other-windows)
(bbdb-display-records (bbdb-search (bbdb-records) :name "Ada\\|Grace\\|Alan")
                      'multi-line)
(message "")

(setq frame-resize-pixelwise t
      frame-inhibit-implied-resize t)
(set-frame-position nil 0 0)
(let ((size (mapcar #'string-to-number
                    (split-string (getenv "BBDB_SHOT_SIZE") "x"))))
  (set-frame-size nil (nth 0 size) (nth 1 size) t))

;; Lay out the windows once the frame has its final size, then shoot.
(run-at-time
 1 nil
 (lambda ()
   (let ((mailwin (frame-first-window)))
     (window-resize mailwin (- 11 (window-body-height mailwin)))
     (with-selected-window (get-buffer-window bbdb-buffer-name)
       (goto-char (point-min)))
     (select-window mailwin)
     (goto-char (point-max))
     (set-window-start mailwin (point-min)))))
(run-at-time
 2 nil
 (lambda ()
   (call-process "import" nil nil nil "-window" "root"
                 (getenv "BBDB_SHOT_OUT"))
   (kill-emacs 0)))

;;; bbdb-screenshot.el ends here
