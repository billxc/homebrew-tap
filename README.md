# billxc's Homebrew Tap

Personal Homebrew tap with the following formulas:

- **gfv** – [Git File Vault](https://github.com/billxc/git-file-vault), tool for managing dotfiles across machines.
- **claude-code** – [Claude Code](https://claude.com/product/claude-code), Anthropic's terminal-based AI coding assistant, pinned to a specific upstream binary release.

## Installation

```bash
# Add this tap
brew tap billxc/tap

# Install a formula
brew install gfv
brew install claude-code
```

Or install directly with one command:

```bash
brew install billxc/tap/gfv
brew install billxc/tap/claude-code
```

## About Git File Vault

Git File Vault (gfv) is a tool for managing your dotfiles and configuration files across multiple machines using Git.

### Features

- 🔒 Secure vault management
- 🔗 Smart file linking
- 📦 Easy backup and restore
- 🌐 Multi-machine sync
- ⚙️ Configuration management

## Repository

- Source code: [billxc/git-file-vault](https://github.com/billxc/git-file-vault)
- Issues: [Report bugs](https://github.com/billxc/git-file-vault/issues)
- License: MIT

## Updating

To upgrade to the latest version:

```bash
brew update
brew upgrade gfv
```

## Uninstallation

```bash
brew uninstall gfv
brew untap billxc/tap
```
