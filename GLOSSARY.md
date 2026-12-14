# Mivimal

A Neovim configuration that prefers what ships with Neovim and admits third-party code only when it clearly earns its place.

## Language

### Code sources

**Stock**:
Anything that ships in `$VIMRUNTIME`, whether active by default or enabled with configuration.
_Avoid_: core, vanilla

**Built-in**:
Stock behavior that is active with no configuration, such as default mappings.
_Avoid_: default

**Native**:
Describes a solution assembled only from stock pieces, with no plugin in between.

**Plugin**:
Third-party code installed with `vim.pack`, including code that only wraps stock functionality.
_Avoid_: package, extension

**Maintained**:
A plugin with commits in at least 6 of the last 12 months, no more than half of the past year's commits inside any two-month window, and not a fork unless upstream is dead. Small, finished plugins such as colorschemes are exempt from the activity rules.
_Avoid_: active, alive

### Keys

**Stock key**:
A key sequence that has a stock meaning, whether a built-in command or a default mapping.

**Override**:
A plugin mapping that replaces a stock key. Allowed only as a documented exception.
_Avoid_: shadow, remap

**Leader group**:
A `<leader>` prefix reserved for one subject: `b` for buffers, `f` for finding, `o` for Obsidian.
_Avoid_: namespace, prefix
