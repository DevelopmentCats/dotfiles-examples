#!/bin/bash
# Dotfiles installer - creates symlinks

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Installing dotfiles from $DOTFILES_DIR"

# List of dotfiles to symlink
files=(
  "bashrc:.bashrc"
  "zshrc:.zshrc"
  "gitconfig:.gitconfig"
)

for file_pair in "${files[@]}"; do
  src="${file_pair%%:*}"
  dest="${file_pair##*:}"
  
  source_file="$DOTFILES_DIR/$src"
  target_file="$HOME/$dest"
  
  # Backup existing file if it exists and isn't a symlink
  if [[ -f "$target_file" && ! -L "$target_file" ]]; then
    echo "Backing up existing $dest to $dest.backup"
    mv "$target_file" "$target_file.backup"
  fi
  
  # Remove old symlink if exists
  [[ -L "$target_file" ]] && rm "$target_file"
  
  # Create symlink
  ln -s "$source_file" "$target_file"
  echo "✓ Linked $src -> $dest"
done

echo ""
echo "Dotfiles installed! Source your shell config:"
echo "  source ~/.bashrc"
echo "  # or"
echo "  source ~/.zshrc"
