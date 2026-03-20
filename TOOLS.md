# Agent Tools

A collection of tools and CLI utilities for agent workflows.

## GitHub CLI (`gh`)

The official GitHub command-line tool for interacting with GitHub repositories, issues, pull requests, and more.

### Installation

```bash
# Alibaba Cloud Linux / RHEL / CentOS
sudo dnf install -y 'dnf-command(config-manager)'
sudo dnf config-manager --add-repo https://cli.github.com/packages/rpm/gh-cli.repo
sudo dnf install -y gh
```

### Authentication

```bash
gh auth login
```

Follow the prompts to authenticate via browser or token.

### Common Commands

```bash
# Create a new repository
gh repo create <name> --public --source=. --remote=origin --push

# View repository info
gh repo view

# List issues
gh issue list

# Create a pull request
gh pr create --title "Title" --body "Description"

# View PR status
gh pr status

# Check authentication status
gh auth status
```

### Documentation

- Official docs: https://cli.github.com/manual/