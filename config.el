;; [[file:config.org::*File setup][File setup:2]]
;;; config.el -*- lexical-binding: t; -*-
;; File setup:2 ends here

;; [[file:config.org::*Identification:][Identification::1]]
(setq user-full-name "Henrique Kirch Heck"
      user-mail-address "me@henriquekh.dev.br")
;; Identification::1 ends here

;; [[file:config.org::*Fine-grained undo][Fine-grained undo:1]]
(setq evil-want-fine-undo t)
;; Fine-grained undo:1 ends here

;; [[file:config.org::*Auto-save][Auto-save:1]]
(setq auto-save-visited-interval 5) ; Save after 5s of idle time.
(auto-save-visited-mode t)
;; Auto-save:1 ends here

;; [[file:config.org::*Auto-save][Auto-save:2]]
(add-hook! '(doom-switch-buffer-hook
             doom-switch-window-hook)
  (if (buffer-file-name) (save-some-buffers t))) ; avoid saving when switching to a non-file buffer
(add-function :after after-focus-change-function
              (lambda () (save-some-buffers t)))
;; Auto-save:2 ends here

;; [[file:config.org::*Line wrapping][Line wrapping:1]]
(setq-default fill-column 120)
;;(add-hook! '(text-mode-hook prog-mode-hook conf-mode-hook)
;;           #'display-fill-column-indicator-mode)
;; Line wrapping:1 ends here

;; [[file:config.org::*Clipboard and Copy/Paste][Clipboard and Copy/Paste:1]]
(setq select-enable-clipboard t)
;; Clipboard and Copy/Paste:1 ends here

;; [[file:config.org::*Clipboard and Copy/Paste][Clipboard and Copy/Paste:2]]
(map!
 :i "C-S-v" #'yank)
;; Clipboard and Copy/Paste:2 ends here

;; [[file:config.org::*Which-key][Which-key:1]]
(setq which-key-idle-delay 0.1)
;; Which-key:1 ends here

;; [[file:config.org::*Completion][Completion:1]]
(setq completing-read-function #'completing-read-default) (setq read-file-name-function #'read-file-name-default)

(setq read-file-name-completion-ignore-case t read-buffer-completion-ignore-case t completion-ignore-case t)
;; Completion:1 ends here

;; [[file:config.org::*Workspaces][Workspaces:1]]
(setq +workspaces-on-switch-project-behavior t)
;; Workspaces:1 ends here

;; [[file:config.org::*Treemacs][Treemacs:1]]
(after! treemacs (treemacs-follow-mode 1) (setq treemacs-width 40))
;; Treemacs:1 ends here

;; [[file:config.org::*Projectile][Projectile:1]]
(setq projectile-project-search-path '("~/src/" "~/org"))
;; Projectile:1 ends here

;; [[file:config.org::*Font:][Font::1]]
(setq doom-font (font-spec :family "JetBrainsMono Nerd Font Mono" :size 12 :weight 'regular)
      doom-variable-pitch-font (font-spec :family "Noto Sans" :size 13)
      doom-symbol-font (font-spec :family "Noto Color Emoji" :size 12))
;; Font::1 ends here

;; [[file:config.org::*Colors:][Colors::1]]
(setq catppuccin-flavor 'mocha)
(setq doom-theme 'catppuccin)
;; Colors::1 ends here

;; [[file:config.org::*Editor][Editor:1]]
(setq display-line-numbers-type t)
;; Editor:1 ends here

;; [[file:config.org::*Modeline][Modeline:1]]
(setq doom-modeline-icon t)
(setq doom-modeline-major-mode-icon t)
(setq doom-modeline-lsp-icon t)
(setq doom-modeline-major-mode-color-icon t)
;; Modeline:1 ends here

;; [[file:config.org::*Transparency][Transparency:1]]
(set-frame-parameter (selected-frame) 'alpha '(96 . 97))
(add-to-list 'default-frame-alist '(alpha . (96 . 97)))
;; Transparency:1 ends here

;; [[file:config.org::*Org:][Org::1]]
(setq org-directory "~/org")
(after! org
  (setq org-log-done 'note)
  (setq org-log-note-clock-out t))
(add-hook 'org-mode-hook #'hl-todo-mode)
;; Org::1 ends here

;; [[file:config.org::*Agenda][Agenda:1]]
(setq org-priority-faces '((?A :foreground "#f38ba8" :weight bold)
                           (?B :foreground "#a6e3a1" :weight bold)
                           (?C :foreground "#94e2d5" :weight bold)))
;; Agenda:1 ends here

;; [[file:config.org::*Roam][Roam:1]]
(setq org-roam-directory org-directory)
(setq org-roam-dailies-directory (concat org-roam-directory "/daily"))
;; Roam:1 ends here

;; [[file:config.org::*Larger headings][Larger headings:1]]
(custom-set-faces!
  '(org-level-9 :inherit outline-3 :height 1.0)
  '(org-level-8 :inherit outline-3 :height 1.0)
  '(org-level-7 :inherit outline-3 :height 1.0)
  '(org-level-6 :inherit outline-3 :height 1.1)
  '(org-level-5 :inherit outline-3 :height 1.2)
  '(org-level-4 :inherit outline-3 :height 1.3)
  '(org-level-3 :inherit outline-3 :height 1.4)
  '(org-level-2 :inherit outline-2 :height 1.5)
  '(org-level-1 :inherit outline-1 :height 1.6)
  '(org-document-title :weight bold :height 1.8 :underline nil))
;; Larger headings:1 ends here

;; [[file:config.org::*Nicer symbols][Nicer symbols:1]]
(setq
 org-superstar-headline-bullets-list '("☰" "☱" "☲" "☳" "☴" "☵" "☶" "☷" "☷" "☷" "☷"))
;; Nicer symbols:1 ends here

;; [[file:config.org::*svelte-mode][svelte-mode:1]]
(use-package! svelte-mode
  :mode "\\.svelte\\'"
  :config
  (setq svelte-basic-offset 2))
;; svelte-mode:1 ends here

;; [[file:config.org::*caddyfile-mode][caddyfile-mode:1]]
(use-package! caddyfile-mode
  :defer t
  :mode (("Caddyfile\\'" . caddyfile-mode)
         ("Corefile\\'" . caddyfile-mode)
         ("caddy\\.conf\\'" . caddyfile-mode)))
;; caddyfile-mode:1 ends here

;; [[file:config.org::*lsp-mode angular][lsp-mode angular:1]]
(after! lsp-mode
  (setq lsp-clients-angular-language-server-command
        '("ngserver" "--stdio")))
;; lsp-mode angular:1 ends here
