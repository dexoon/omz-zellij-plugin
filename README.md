# Zellij Oh My Zsh Plugin

This plugin enables zsh completion for [`zellij`](https://zellij.dev/).

It uses Zellij's generated zsh completion and adds active session name
completion from `zellij list-sessions --short` for:

- `zellij attach` / `zellij a`
- `zellij watch` / `zellij w`
- `zellij kill-session` / `zellij k`
- `zellij delete-session` / `zellij d`

## Install

Clone this repository into your Oh My Zsh custom plugins directory:

```zsh
git clone https://github.com/dexoon/omz-zellij-plugin.git ${ZSH_CUSTOM:-~/.oh-my-zsh/custom}/plugins/zellij
```

Then add `zellij` to the plugins array in your `.zshrc`:

```zsh
plugins=(... zellij)
```

Restart your shell or run:

```zsh
omz reload
```
