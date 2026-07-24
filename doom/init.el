(doom! :input
       ;;bidi

       :completion
       company
       vertico

       :ui
       doom
       doom-dashboard
       (emoji +unicode)
       hl-todo
       modeline
       ophints
       (popup +defaults)
       (treemacs +lsp)
       (vc-gutter +pretty)
       vi-tilde-fringe
       (window-select +numbers)
       workspaces

       :editor
       (evil +everywhere)
       file-templates
       fold
       (format +onsave)
       snippets

       :emacs
       dired
       electric
       (ibuffer +icons)
       undo
       vc

       :term
       vterm

       :checkers
       syntax
       (spell +flyspell)

       :tools
       (eval +overlay)
       (lookup +dictionary +docsets)
       lsp
       magit
       terraform

       :os
       (:if IS-LINUX tty)

       :lang
       (go +lsp +tree-sitter)
       (python +lsp +tree-sitter +pyright)
       (sh +lsp)
       (yaml +lsp)
       (json +lsp +tree-sitter)
       markdown
       (org +roam2)

       :config
       (default +bindings +smartparens))
