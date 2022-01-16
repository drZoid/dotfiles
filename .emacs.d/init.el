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
       (expand-file-name "~/.dotfiles/emacs/sraghuvanshi.org")))
  (if (file-exists-p user-org-init-file)
      (org-babel-load-file user-org-init-file)
    (warn "Org init file %S does not exist!" user-org-init-file)))

;; Display a message to indicate all is well.
(message "Happy hacking, %s!" (user-login-name))

(provide 'init)


