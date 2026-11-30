# nvim-config

My Neovim config. Uses [lazy.nvim](https://github.com/folke/lazy.nvim) for plugins, with everything under `lua/hacksaw/`.

## Setup

```sh
git clone git@github.com:ericsakmar/nvim-config.git ~/Dev/personal/nvim-config
~/Dev/personal/nvim-config/setup.sh
```

The script:

- symlinks `~/.config/nvim` to this repo (backing up anything already there)
- checks for the CLI tools the config needs and prints a `brew install` line for any that are missing
- installs plugins at the versions pinned in `lazy-lock.json`

It's safe to re-run.

## Manual steps

- **Nerd Font**: install one (e.g. `brew install --cask font-jetbrains-mono-nerd-font`) and set it in your terminal, for the icons in bufferline/lualine.
- **Copilot**: run `:Copilot setup` in Neovim and sign in.
- **Treesitter parsers and LSP servers** install themselves on first launch, so give Neovim a minute the first time you open it.

## Layout

- `lua/hacksaw/set.lua`: options
- `lua/hacksaw/remap.lua`: keymaps
- `lua/hacksaw/plugins/`: one file per plugin (or group of plugins)
