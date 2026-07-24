(setq user-full-name "yakruno"
      user-mail-address "hola@madarve.com")

;; Font — matches Omarchy terminal font
(setq doom-font (font-spec :family "JetBrainsMono Nerd Font" :size 14)
      doom-variable-pitch-font (font-spec :family "JetBrainsMono Nerd Font" :size 14))

;; Theme — matches Omarchy nord theme
(setq doom-theme 'doom-nord)

;; Line numbers
(setq display-line-numbers-type 'relative)

;; Split windows open to the right and below (like Vim defaults)
(setq evil-split-window-below t
      evil-vsplit-window-right t)

;; Magit
(map! :leader
      :desc "Magit" "g g" #'magit-status)

;; LSP
(after! lsp-mode
  (setq lsp-idle-delay 0.3
        lsp-enable-symbol-highlighting t
        lsp-lens-enable t))

;; Go — use gopls from PATH (installed via Nix)
(after! go-mode
  (setq lsp-go-analyses '((unusedparams . t)
                           (shadow . t))))

;; Python — use pyright from PATH (installed via Nix)
(after! lsp-pyright
  (setq lsp-pyright-python-executable-cmd "python3"))

;; Terraform — use terraform-ls from PATH (installed via Nix)
(after! terraform-mode
  (add-hook 'terraform-mode-hook #'lsp!))

;; Treemacs
(after! treemacs
  (setq treemacs-width 30))

;; Which-key delay — show keybinding hints faster
(setq which-key-idle-delay 0.3)

;; Auto-save on focus loss
(add-hook 'focus-out-hook #'save-some-buffers)
