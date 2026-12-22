**This repo is supposed to be used as config by NvChad users!**

- The main nvchad repo (NvChad/NvChad) is used as a plugin by this repo.
- So you just import its modules , like `require "nvchad.options" , require "nvchad.mappings"`
- So you can delete the .git from this repo ( when you clone it locally ) or fork it :)

## Cyberdream theme and Discord Rich Presence

Run `:Lazy sync` after updating the config to install the Cyberdream colorscheme and Discord Presence plugin. Restart Neovim afterward.

On Windows, keep the Discord desktop app running and enable **Display current activity as a status message** under Discord's Activity Privacy settings. Open a file in Neovim, then check `:messages` for `Connected to Discord` and `Set activity in Discord` to confirm Rich Presence is active.

## Terminal and file icons

Press `<leader>tt` to open the ToggleTerm floating terminal at full editor size. File icons for `.c`, `.cmake`, and `CMakeLists.txt` are configured in `lua/plugins/devicons.lua`; edit their `icon` and `color` values to customize them.

# Credits

1) Lazyvim starter https://github.com/LazyVim/starter as nvchad's starter was inspired by Lazyvim's . It made a lot of things easier!
