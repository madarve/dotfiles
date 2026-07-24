#!/bin/bash
set -e

DOTFILES="$HOME/dotfiles"
DOOM="$HOME/.config/emacs"
DOOM_CONFIG="$HOME/.config/doom"

echo "==> Installing Nix (Determinate Systems)..."
if ! command -v nix &>/dev/null; then
  curl --proto '=https' --tlsv1.2 -sSf -L https://install.determinate.systems/nix | sh -s -- install
  . /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh
else
  echo "    Nix already installed, skipping."
fi

echo "==> Installing devtools from flake..."
nix profile install "path:$DOTFILES"

echo "==> Installing Doom Emacs..."
if [[ ! -d $DOOM ]]; then
  git clone --depth 1 https://github.com/doomemacs/doomemacs "$DOOM"
else
  echo "    Doom already cloned, skipping."
fi

echo "==> Adding Doom to PATH..."
BASHRC="$HOME/.bashrc"
if ! grep -q "doom/bin" "$BASHRC"; then
  echo 'export PATH="$HOME/.config/emacs/bin:$PATH"' >> "$BASHRC"
fi
export PATH="$DOOM/bin:$PATH"

echo "==> Symlinking Doom config..."
if [[ -e $DOOM_CONFIG && ! -L $DOOM_CONFIG ]]; then
  echo "    ERROR: $DOOM_CONFIG exists and is not a symlink. Move it first."
  exit 1
fi
ln -sf "$DOTFILES/doom" "$DOOM_CONFIG"

echo "==> Running doom install..."
"$DOOM/bin/doom" install --no-config

echo "==> Configuring git..."
git config --global gpg.format ssh
git config --global user.signingkey "$HOME/.ssh/id_ed25519.pub"
git config --global commit.gpgsign true
git config --global user.email "hola@madarve.com"

echo ""
echo "Done! Next steps:"
echo "  1. Generate an SSH key:  ssh-keygen -t ed25519 -C 'hola@madarve.com'"
echo "  2. Add it to GitHub (as both Auth key and Signing key): https://github.com/settings/keys"
echo "  3. Open Emacs: emacs"
