# Static lua_ls library instead of lazydev

lua_ls gets its whole library once, in `on_init` (`lsp/lua_ls.lua`): `$VIMRUNTIME/lua`, luv, and the `lua/` directory of every active plugin. A custom `workspace/configuration` handler returns nothing for lua_ls's `<fallback>` scope so the library is not loaded twice. We pay a slower first load (3–8 s in the background) so that opening a file never re-indexes the workspace. lazydev's on-demand library re-indexed everything each time a buffer required a new plugin (1.4 s and 3.6 s reloads in a trace), and indexing it as one change at startup is the only way to avoid that.

## Considered Options

- **Keep lazydev.** Fastest first load (about 0.7 s), but every new `require` triggers a full reload, and it is unmaintained and built around lazy.nvim.
- **Index the whole `vim.pack` directory.** Simple, but about 2,000 files including nvim-lspconfig's server definitions; still loading after 30 s.
- **Enumerate plugins with `vim.pack.get()`.** It runs git per plugin (about 380 ms), long enough inside `on_init` that lua_ls never received the library. `nvim_get_runtime_file("lua", true)` returns the same directories in under 1 ms.
