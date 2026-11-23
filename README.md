# Dotfiles

This repository is organized for GNU Stow.

## Packages

- `common`: shared shell/editor/terminal config
- `fedora`: Fedora Sway config
- `omarchy`: Omarchy-specific config
- `linux`: legacy links, don't use for new machines
- `macos`: macOS-specific config and install helpers
- `exports`: reference files that are kept in git but are not stowed

Each stow package mirrors the final path under `$HOME`.

Examples:

- `common/.config/nvim` -> `~/.config/nvim`
- `common/.zshrc` -> `~/.zshrc`
- `fedora/.config/sway` -> `~/.config/sway`
- `macos/.config/karabiner/karabiner.json` -> `~/.config/karabiner/karabiner.json`

## Usage

From the repo root:

```bash
stow --target="$HOME" common
```

Add the platform-specific package you want on that machine:

```bash
stow --target="$HOME" fedora
stow --target="$HOME" omarchy
stow --target="$HOME" macos
```

Or restow a full machine profile:

```bash
stow --target="$HOME" --restow common fedora
stow --target="$HOME" --restow common omarchy
stow --target="$HOME" --restow common macos
```

## Themes

Same format as Omarchy themes. Themes live in `common/.config/themes`, templates in `.config/themed`, and `theme-render` renders them to `~/.config/theme/current`.

```bash
theme-set ink-paper
theme-toggle
```

On Omarchy, `theme-set` calls `omarchy-theme-set`.

## Notes

- `exports/raycast` is not a stow package. It stores exported config snapshots only.
- `macos-install.sh` bootstraps the current macOS dependency set and then stows `common` and `macos`.
- `macos/Brewfile` remains in the `macos` package because its natural target is `$HOME`.
- `omarchy-install.sh` bootstraps Omarchy and then stows `common` and `omarchy`.
- `fedora-install.sh` bootstraps Fedora and then stows `common` and `fedora`.
