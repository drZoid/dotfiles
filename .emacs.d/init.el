(require 'package)

(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
(add-to-list 'package-archives '("melpa-stable" . "https://stable.melpa.org/packages/"))
(add-to-list 'package-archives '("org" . "http://orgmode.org/elpa/"))

(setq package-enable-at-startup nil)	

(package-initialize)

(unless (package-installed-p 'use-package)
  (package-refresh-contents)
  (package-install 'use-package))

(let ((user-org-init-file
       (expand-file-name
        (format "~/.dotfiles/emacs/%s.org" (user-login-name)))))
  (if (file-exists-p user-org-init-file)
      (org-babel-load-file user-org-init-file)
    (warn "Org init file %S does not exist!" user-org-init-file)))

;; Display a message to indicate all is well.
(message "Happy hacking, %s!" (user-login-name))

(provide 'init)

;; (setq backup-directory-alist `(("." . "~/.saves")))
;; (setq backup-by-copying t)

;; (use-package magit
;;   :ensure t
;;   :pin melpa-stable
;;   :config
;;   (global-set-key (kbd "C-x g") 'magit-status))

;; (use-package git-gutter
;;   :ensure t
;;   :pin melpa)

;; ;; theme
;; (use-package material-theme
;;   :ensure t
;;   :pin melpa)

;; ;; ace-window
;; (use-package ace-window
;;   :ensure t
;;   :pin melpa
;;   :config
;;   (global-set-key (kbd "C-x p") 'ace-window)
;;   (global-set-key (kbd "C-x c") 'ace-delete-window))


;; ;; fix undo
;; (use-package undo-tree
;;   :ensure t
;;   :pin melpa
;;   :diminish undo-tree-mode
;;   :config (global-undo-tree-mode)
;;   :bind ("s-/" . undo-tree-visualize))

;; ;; highlights a symbol everywhere in the file
;; (use-package highlight-symbol
;;   :ensure t
;;   :pin melpa
;;   :diminish highlight-symbol-mode
;;   :commands highlight-symbol
;;   :bind ("s-h" . highlight-symbol))

;; ;; smart parens
;; (use-package smartparens
;;   :ensure t
;;   :pin melpa
;;   :diminish smartparens-mode
;;   :commands
;;   smartparens-strict-mode
;;   smartparens-mode
;;   sp-restrict-to-pairs-interactive
;;   sp-local-pair
;;   :init
;;   (setq sp-interactive-dwim t)
;;   :config
;;   (require 'smartparens-config)
;;   (sp-use-smartparens-bindings)

;;   (sp-pair "(" ")" :wrap "C-(") ;; how do people live without this?
;;   (sp-pair "[" "]" :wrap "s-[") ;; C-[ sends ESC
;;   (sp-pair "{" "}" :wrap "C-{")

;;   ;; WORKAROUND https://github.com/Fuco1/smartparens/issues/543
;;   (bind-key "C-<left>" nil smartparens-mode-map)
;;   (bind-key "C-<right>" nil smartparens-mode-map)

;;   (bind-key "s-<delete>" 'sp-kill-sexp smartparens-mode-map)
;;   (bind-key "s-<backspace>" 'sp-backward-kill-sexp smartparens-mode-map))


;; (use-package popup-imenu
;;   :ensure t
;;   :pin melpa
;;   :commands popup-imenu
;;   :bind ("M-i" . popup-imenu))

;; (use-package yasnippet
;;   :diminish yas-minor-mode
;;   :commands yas-minor-mode
;;   :config (yas-reload-all))

;; (use-package helm
;;   :ensure t
;;   :pin melpa-stable
;;   :config
;;   (global-set-key (kbd "M-x") 'helm-M-x)
;;   (global-set-key (kbd "C-x b") 'helm-mini)
;;   (global-set-key (kbd "C-x C-f") 'helm-find-files)
;;   (global-set-key (kbd "C-x C-m") 'helm-M-x))


;; (use-package projectile
;;   :demand
;;   :ensure t
;;   :pin melpa
;;   :init (setq projectile-use-git-grep t)
;;   :bind (("s-f" . projectile-find-file)
;; 	 ("s-F" . projectile-grep)))

;; (use-package helm-projectile
;;   :ensure t
;;   :pin melpa
;;   :config
;;     (projectile-global-mode)
;;     (setq projectile-completion-system 'helm)
;;     (helm-projectile-on))

;; (use-package treemacs
;;   :ensure t
;;   :defer t
;;   :pin melpa
;;   :config
;;   (progn
;;     (setq treemacs-follow-after-init          t
;;           treemacs-width                      35
;;           treemacs-indentation                2
;;           treemacs-git-integration            t
;;           treemacs-collapse-dirs              3
;;           treemacs-silent-refresh             nil
;;           treemacs-change-root-without-asking nil
;;           treemacs-sorting                    'alphabetic-desc
;;           treemacs-show-hidden-files          t
;;           treemacs-never-persist              nil
;;           treemacs-is-never-other-window      nil
;;           treemacs-goto-tag-strategy          'refetch-index)

;;     (treemacs-follow-mode t)
;;     (treemacs-filewatch-mode t))
;;   :bind
;;   (:map global-map
;;         ([f8]        . treemacs-toggle)
;; 	("C-c tf" . treemacs-find-file)))

;; (use-package treemacs-projectile
;;   :defer t
;;   :ensure t
;;   :config
;;   (setq treemacs-header-function #'treemacs-projectile-create-header)
;;   :bind
;;   (:map global-map
;;     ("C-c fp" . treemacs-projectile-toggle)))


;; ;; languages

;; ;; jade/pug
;; (use-package pug-mode
;;   :ensure t
;;   :pin melpa)

;; ;; coffeescript
;; (use-package coffee-mode
;;   :ensure t
;;   :pin melpa)


;; ;; python pep8
;; (use-package py-autopep8
;;   :ensure t
;;   :pin melpa-stable)

;; ;; python
;; (use-package elpy
;;   :ensure t
;;   :pin melpa-stable
;;   :config
;;   (require 'py-autopep8)
;;   (add-hook 'elpy-mode-hook 'py-autopep8-enable-on-save)
;;   (elpy-enable))

;; ;; scala
;; (use-package ensime 
;;   :ensure t	    
;;   :pin melpa
;;   :config)

;; (use-package scala-mode
;;   :ensure t
;;   :pin melpa
;;   :interpreter
;;   ("scala" . scala-mode))

;; (use-package expand-region
;;   :pin melpa
;;   :ensure t
;;   :commands 'er/expand-region
;;   :bind ("C-=" . er/expand-region)
;;   :config
;;   (require 'ensime-expand-region))

;; (add-hook 'scala-mode-hook
;;           (lambda ()
;;             (show-paren-mode)
;;             (smartparens-strict-mode)
;;             (yas-minor-mode)
;;             (git-gutter-mode)
;;             (company-mode)
;;             (ensime-mode)
;;             (scala-mode:goto-start-of-code)
;; 	    (setq comment-start "/* "
;;                	  comment-end " */"
;;         	  comment-style 'multi-line
;; 	          comment-empty-lines t)))


;; ;;org-mode
;; (require 'org)
;; (global-set-key "\C-cl" 'org-store-link)
;; (global-set-key "\C-ca" 'org-agenda)
;; (global-set-key "\C-cc" 'org-capture)
;; (global-set-key "\C-cb" 'org-iswitchb)
;; (setq org-agenda-files (list "~/org/work.org"))
;; (setq org-log-done t)

;; ;; get rid of ui cruft
;; (tool-bar-mode 0) 
;; (menu-bar-mode 0)
;; (toggle-frame-fullscreen) 
;; (scroll-bar-mode 0)
;; (fset `yes-or-no-p `y-or-n-p)

;; (global-set-key (kbd "M-]") 'next-buffer)
;; (global-set-key (kbd "M-[") 'previous-buffer)
;; (global-set-key (kbd "M-;") 'comment-line)

;; ;; enable recentf
;; (recentf-mode 1)
;; (setq recentf-max-menu-items 25)

;; ;; scala mode newline comment
;; (defun scala-mode-newline-comments ()
;;   "Custom newline appropriate for `scala-mode'."
;;   ;; shouldn't this be in a post-insert hook?
;;   (interactive)
;;   (newline-and-indent)
;;   (scala-indent:insert-asterisk-on-multiline-comment))

;; (bind-key "RET" 'scala-mode-newline-comments scala-mode-map)


;; (custom-set-variables
;;  ;; custom-set-variables was added by Custom.
;;  ;; If you edit it by hand, you could mess it up, so be careful.
;;  ;; Your init file should contain only one such instance.
;;  ;; If there is more than one, they won't work right.
;;  '(package-selected-packages
;;    (quote
;;     (pug-mode magit material-theme green-screen-theme treemacs-projectile treemacs ensime helm-projectile projectile helm monokai-theme))))
;; (custom-set-faces
;;  ;; custom-set-faces was added by Custom.
;;  ;; If you edit it by hand, you could mess it up, so be careful.
;;  ;; Your init file should contain only one such instance.
;;  ;; If there is more than one, they won't work right.
;;  )
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(package-selected-packages
   (quote
    (use-package undo-tree treemacs-projectile smartparens py-autopep8 pug-mode popup-imenu material-theme magit highlight-symbol helm-projectile git-gutter expand-region ensime elpy coffee-mode))))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
