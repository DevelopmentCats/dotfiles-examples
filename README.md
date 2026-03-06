# Dotfiles Examples

Test repository for Coder dotfiles module branch testing.

## Branches

### main (Production Style)
- **Prompt**: Blue/Green color scheme
- **Aliases**: Basic, production-focused
- **Marker**: `🟢 MAIN branch dotfiles loaded`

### develop (Development Style)
- **Prompt**: Yellow/Magenta color scheme
- **Aliases**: More verbose with debugging helpers
- **Additional tools**: `ports`, `myip`, enhanced git aliases
- **Marker**: `🟡 DEVELOP branch dotfiles loaded` + "Development environment active"

## Installation

The `install.sh` script creates symlinks from this repo to your home directory:

```bash
./install.sh
```

## Files

- `.bashrc` - Bash shell configuration
- `.zshrc` - Zsh shell configuration  
- `.gitconfig` - Git configuration

## Testing Branch Differences

After installing dotfiles from either branch:

```bash
source ~/.bashrc
# or
source ~/.zshrc
```

**You'll immediately see:**
1. Different colored prompts (blue/green vs yellow/magenta)
2. Different marker messages on shell startup
3. Different aliases (try `gs`, `gl`, etc.)

## Usage with Coder

This repo is designed to test the Coder dotfiles module's branch parameter:

```hcl
module "dotfiles" {
  source         = "registry.coder.com/modules/dotfiles/coder"
  version        = "1.0.20"
  agent_id       = coder_agent.main.id
  dotfiles_uri   = "https://github.com/DevelopmentCats/dotfiles-examples"
  dotfiles_branch = "develop"  # or "main"
}
```
