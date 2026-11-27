# zsh-terragrunt-plugin

Native Zsh completion for [Terragrunt](https://terragrunt.com/), generated from the command tree of Terragrunt 1.0.6.

## Features

- Multi-level completion for native Terragrunt commands and options.
- File, directory, and enum-aware argument completion.
- Support for the `terragrunt` and `tg` commands.
- Delegation to `_terraform` or `_tofu` for `run` and shortcut commands.
- Lazy loading through `fpath` and `autoload`; no Bash compatibility completion and no CLI subprocesses when pressing Tab.
- Versioned command-tree documentation in `doc/terraform-1.0.6.yaml`.

## Requirements

- Zsh with the completion system (`compinit`).
- Terragrunt 1.0.6 for an exact match with the included command tree.
- Optional: a native `_terraform` or `_tofu` completion in `fpath` for full delegated OpenTofu/Terraform argument completion. Without one, delegated branches fall back to default completion.

## Installation

Clone the repository:

```zsh
mkdir -p "$HOME/.zsh/plugins"
git clone git@github.com:dingt0x2a/zsh-terragrunt-plugin.git \
  "$HOME/.zsh/plugins/zsh-terragrunt-plugin"
```

Add this line to `.zshrc`:

```zsh
source "$HOME/.zsh/plugins/zsh-terragrunt-plugin/init.zsh"
```

The plugin works whether it is loaded before or after `compinit`:

- Before `compinit`: it adds the versioned completion directory to `fpath`, and `compinit` discovers `_terragrunt` later.
- After `compinit`: it immediately registers completion for both `terragrunt` and `tg`.

Start a new shell or reload `.zshrc` after installation.

## Usage

```zsh
terragrunt <Tab>
terragrunt backend <Tab>
terragrunt run -- <Tab>
terragrunt plan <Tab>
tg <Tab>
```

## Repository layout

```text
.
├── init.zsh                    # Stable plugin entry point
├── init-1.0.6.zsh              # Version-specific loader
├── functions-1.0.6/
│   └── _terragrunt             # Native Zsh completion function
└── doc/
    └── terraform-1.0.6.yaml    # Terragrunt 1.0.6 command-tree snapshot
```

The YAML filename is kept as `terraform-1.0.6.yaml`; its `tool` field identifies the documented CLI as `terragrunt`.
