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
(setq org-directory "~/org/")
;; Org::1 ends here

;; [[file:config.org::*Visuals][Visuals:1]]
(custom-set-faces!
  '(org-level-1 :weight extra-bold :height 1.35)
  '(org-level-2 :weight bold :height 1.2)
  '(org-level-3 :weight bold :height 1.1)
  '(org-level-4 :weight semi-bold :height 1.06)
  '(org-level-5 :weight semi-bold :height 1.04)
  '(org-level-6 :weight semi-bold :height 1.02)
  '(org-level-8 :weight semi-bold)
  '(org-level-9 :weight semi-bold)
  '(org-document-title :weight bold :height 1.8)
  )
;; Visuals:1 ends here

;; [[file:config.org::*Visuals][Visuals:2]]
(setq
 org-superstar-headline-bullets-list '("☰" "☱" "☲" "☳" "☴" "☵" "☶" "☷" "☷" "☷" "☷"))
;; Visuals:2 ends here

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
