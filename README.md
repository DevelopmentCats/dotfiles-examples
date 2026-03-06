# Dotfiles Examples

Test repository for Coder dotfiles module branch testing.

## Branches

- **main**: Production-style dotfiles with standard configuration
- **develop**: Development-style dotfiles with different prompts and aliases

## Installation

The `install.sh` script creates symlinks from this repo to your home directory:

```bash
./install.sh
```

## Files

- `.bashrc` - Bash shell configuration
- `.zshrc` - Zsh shell configuration  
- `.gitconfig` - Git configuration

## Testing

Source your shell config after install:

```bash
source ~/.bashrc
# or
source ~/.zshrc
```

You should see different prompts and aliases depending on which branch you're using.
