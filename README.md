# Mivimal

<img width="1344" height="1131" alt="image" src="https://github.com/user-attachments/assets/88ff2a6c-b2ec-4fc7-9e36-bd0b938ed9a1" />

A minimal Neovim configuration which tries to leverage as much stock Neovim as possible.

> [!NOTE]
> This configuration assumes that Neovim 0.12+ is installed. This is because [0.12 is the first release which aims to be "Out of the Box."](https://neovim.io/roadmap/)

In order to get started with core tooling, make sure that [mise][mise] is installed and run:

```zsh
mise install
```

## Additional tooling

In order to enhance Neovim, we need to install tools which provide functionality such as LSPs, Formatters, Linters, etc.

Historically, this is done via Mason. In order to keep the set up light and portable, I'm opting to use [mise][mise] as the tool provider instead; whenever a new LSP, formatter, etc needs to be added, it should be installed via [mise][mise].

Server configurations live in the `./lsp` directory, one file per server, using Neovim's built-in `vim.lsp.config` (see `:h lsp-config`). **In order to get LSPs working**:

1. Install new LSP via [mise][mise]
1. Add `lsp/<name>.lua` returning at least `cmd`, `filetypes`, and `root_markers`. [nvim-lspconfig's `lsp/` directory](https://github.com/neovim/nvim-lspconfig/tree/master/lsp) is a good reference.
1. Enable the LSP by adding an entry to the `vim.lsp.enable` table in `plugin/20_lsp.lua`.

[mise]: https://mise.jdx.dev/

## Stock keys this config overrides

Plugins don't take keys that already mean something in stock Neovim, with two deliberate exceptions:

- `-` opens the parent directory in oil.nvim (stock `-` moves to the first non-blank character of the previous line, close to `k`).
- `gs` is the prefix for mini.surround (`gsa`, `gsd`, `gsr`, …). Stock `gs` sleeps for a second.
