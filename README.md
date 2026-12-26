# Neovim configuration

<img width="1470" height="956" alt="Screenshot" src="https://github.com/user-attachments/assets/dd8ae0e8-4d3c-4ac6-9465-80d31a3b45e7" />

My personal Neovim configuration focused on TypeScript, Go, and Python development (Also Odin).

The goal is to keep the editor lightweight while providing the features of a modern IDE like LSP, autocompletion,
syntax highlighting, formatting, diagnostics, Git integration, filetree, etc. without using a distro.

## Features

- **LSP** support
  - TypeScript/JavaScript
  - Go
  - Python
  - Odin
  - Docker

- **Treesitter** syntax highlighting
- **Autocompletion**
- **LSP diagnostics**
- **Mason** for managing LSP servers
- **Lazy** for plugin management
- **Lualine** for status line
- **Neotree** for filetree
- **Telescope** for file exploration and buffer switching
- **Harpoon** for quick buffer switching

- **Shameless** addons
  - Bufferline (self-explanatory)
  - Noice (UI for notifications)
  - Alpha (Opening dashboard)
  - Modicator (Line number highlighting)
  - Cursorword (Word highlighting)
  - Persistence (For saving sessions)
  - Fkthemes (Colorscheme switcher)

## Requirements

- Neovim `0.11+`
- Git
- Node.js
- npm
- python version 3.14.4
- A C compiler for treesitter(ex: clang or LLVM)

Some language-specific tools are installed through Mason or their respective package managers.

## Installation

- Install Neovim. [Follow the instructions here](https://neovim.io/doc/install/)
- Make a backup of your config if it exists.
- Clone this repository into `~/.config/` `git clone https://github.com/sayantansnl/nvim ~/.config/nvim`
- Then start Neovim. `nvim`

The configuration will install the plugins on the first launch.

## Keybindings

Run `:map` in Neovim to get a list of keybind mappings for both builtin and customised commands.

## Philosophy

I wanted a lightweight editor as using VSCode produced a large base resource footprint, got slower over time,
and was not really fun to use.

This configuration is intentionally built from individual plugins rather than using a preconfigured distro.

I wanted to understand what each part of the editor is doing and be able to change the configuration without
depending on a larger framework.

The main priorities are:

1. Fast startup
2. Minimal plugins
3. Good LSP support
4. Good autocompletion
5. A good terminal workflow
6. Configuration that is easy to understand and modify.

## Status

This configuration is a work in progress.

Things will change as I learn more about Neovim and improve my workflow.

If something breaks, it is highly probable that I changed something and then forgot about it.
