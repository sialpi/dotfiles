;;; -*- lexical-binding: t; -*

(require 'package)

(setq package-archives
      '(("gnu"   . "https://elpa.gnu.org/packages/")
        ("nongnu" . "https://elpa.nongnu.org/nongnu/")
        ("melpa" . "https://melpa.org/packages/")))

(package-initialize)

;; ==========================================
;; INTERFACCIA
;; ==========================================

;; Rimuove le barre superiori e laterali
(menu-bar-mode -1)
(tool-bar-mode -1)
(scroll-bar-mode -1)

;; Numeri di riga relativi
(setq display-line-numbers-type 'relative)
(global-display-line-numbers-mode 1)

;; Ruler: numero di riga e colonna
(line-number-mode 1)
(column-number-mode 1)

;; ==========================================
;; TABULAZIONI
;; ==========================================

;; Tab di 4 caratteri
(setq-default tab-width 8)

;; Usa tabulazioni reali anziché spazi
(setq-default indent-tabs-mode t)

;; ==========================================
;; SINTASSI
;; ==========================================

(global-font-lock-mode 1)

;; ==========================================
;; TEMA
;; ==========================================

(load-theme 'tango-dark t)

;; ==========================================
;; GESTIONE FILE TEMPORANEI E BACKUP
;; ==========================================

;; Disabilita i backup (file~)
(setq make-backup-files nil)

;; Disabilita i file di autosalvataggio (#file#)
(setq auto-save-default nil)

;; Disabilita i file di lock (#.file)
(setq create-lockfiles nil)


;; ==========================================
;; LSP - INTELLISENSE
;; ==========================================

(require 'eglot)

;; Server C / C++
(add-to-list 'eglot-server-programs
             '((c-mode c++-mode)
               . ("clangd"
                  "--background-index"
                  "--clang-tidy"
                  "--completion-style=detailed")))

;; Server CMake
(add-to-list 'eglot-server-programs
             '(cmake-mode . ("cmake-language-server")))

;; Avvio automatico
(add-hook 'c-mode-hook #'eglot-ensure)
(add-hook 'c++-mode-hook #'eglot-ensure)
(add-hook 'cmake-mode-hook #'eglot-ensure)

;; Navigazione
(global-set-key (kbd "M-.") #'xref-find-definitions)
(global-set-key (kbd "M-?") #'xref-find-references)
(global-set-key (kbd "M-,") #'xref-go-back)

;; Completamento manuale
(global-set-key (kbd "C-<tab>") #'completion-at-point)

;; ==========================================
;; AUTOCOMPLETAMENTO
;; ==========================================

(require 'corfu)

(global-corfu-mode 1)

(setq corfu-auto t)
(setq corfu-auto-delay 0.2)
(setq corfu-auto-prefix 2)

(setq corfu-cycle t)
(setq corfu-preselect 'prompt)
(custom-set-variables
 ;; custom-set-variables was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 '(package-selected-packages '(corfu)))
(custom-set-faces
 ;; custom-set-faces was added by Custom.
 ;; If you edit it by hand, you could mess it up, so be careful.
 ;; Your init file should contain only one such instance.
 ;; If there is more than one, they won't work right.
 )
