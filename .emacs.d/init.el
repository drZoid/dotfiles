(require 'package)

(add-to-list 'package-archives '("melpa" . "https://melpa.org/packages/") t)
(add-to-list 'package-archives '("melpa-stable" . "https://stable.melpa.org/packages/"))
(add-to-list 'package-archives '("org" . "http://orgmode.org/elpa/"))

(setq package-enable-at-startup nil)	

(package-initialize)

(unless (package-installed-p 'use-package)
  (package-refresh-contents)
  (package-install 'use-package))
(require 'use-package)
(setq use-package-always-ensure t)

(let ((user-org-init-file
       (expand-file-name
        (format "~/.dotfiles/emacs/%s.org" (user-login-name)))))
  (if (file-exists-p user-org-init-file)
      (org-babel-load-file user-org-init-file)
    (warn "Org init file %S does not exist!" user-org-init-file)))

;; Display a message to indicate all is well.
(message "Happy hacking, %s!" (user-login-name))

(provide 'init)


;;(custom-set-variables     
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
;;  '(package-selected-packages
;;    (quote
;;     (use-package undo-tree treemacs-projectile smartparens py-autopep8 pug-mode popup-imenu material-theme magit highlight-symbol helm-projectile git-gutter expand-region ensime elpy coffee-mode))))
;; (custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
;; )
