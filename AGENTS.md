# AGENTS.md - Neovim Configuration Guidelines

This is a LazyVim-based Neovim configuration. All configuration files are written in Lua.

## Build, Lint, and Test Commands

- **Format Lua files**: `stylua --check lua/` (checks formatting) or `stylua lua/` (fixes)
- **Lua syntax check**: `luacheck lua/` (requires luacheck installed)
- **Check Neovim config**: `:checkhealth` (run inside Neovim)
- **Reload configuration**: `:Lazy sync` (syncs plugins) or `:source ~/.config/nvim/init.lua`
- **Debug issues**: `:Lazy log level=trace`
- **Test plugin loading**: `:lua require("lazy").load({plugins = true})`
- **Benchmark startup**: `nvim --startuptime /tmp/startup.log +q && cat /tmp/startup.log`
- **Reproduce issues**: Use `.repro/` directory (already in `.gitignore`)

## Code Style Guidelines

### General Principles

- Follow LazyVim conventions when extending or overriding default behavior
- Keep configurations modular in `lua/config/` and plugins in `lua/plugins/`
- Use existing LazyVim patterns before creating custom solutions

### Imports and Module Structure

- Use `require("module.path")` for all imports
- Plugin specs return a table with `{}` structure
- Group related configs logically within files; avoid deep nesting

```lua
-- Good
return {
  "plugin/name",
  opts = {},
  config = function() end,
}

-- Good module pattern
local M = {}
function M.setup() end
return M
```

### Formatting

- **Indent**: 2 spaces (configured in `stylua.toml`)
- **Line width**: 120 characters max
- **Trailing commas**: Allowed in table literals

```lua
-- Good formatting example
return {
  {
    "plugin/name",
    opts = {
      option1 = true,
      option2 = {
        nested = "value",
      },
    },
  },
}
```

### Naming Conventions

- **Variables**: `snake_case` for local variables and table keys
- **Constants**: `SCREAMING_SNAKE_CASE` for module-level constants
- **Functions**: `snake_case` for function names
- **Tables/Modules**: `PascalCase` for module tables returned by `require()`
- **File names**: `snake_case.lua` for all files

### Types

- Lua is dynamically typed; use descriptive variable names to indicate intent
- Add type hints in comments for complex types when using LSP:
```lua
--- @type blink.cmp.Config
local opts = {}
```

### Error Handling

- Use `vim.notify` with appropriate level for user feedback
- Wrap plugin setup in `pcall` when behavior is uncertain:
```lua
local ok, err = pcall(require, "optional.plugin")
if not ok then
  vim.notify("Plugin failed: " .. err, vim.log.levels.ERROR)
end
```
- Check `vim.v.shell_error` after `vim.fn.system` calls

### Keymaps

- Use `vim.api.nvim_set_keymap` or `vim.keymap.set`
- Use `{ noremap = true, silent = true }` for most mappings
- Prefer `vim.keymap.set` over `nvim_set_keymap` for brevity

```lua
vim.keymap.set("n", "<leader>ff", function() require("telescope.builtin").find_files() end, { desc = "Find files" })
```

### Plugin Configuration

- Place plugin configs in `lua/plugins/` as `pluginname.lua`
- Use `opts = {}` for declarative configs (LazyVim style)
- Use `config = function()` for imperative setup

```lua
return {
  { "LazyVim/colorscheme", opts = { ... } },
  { "existing/plugin", opts = { override = true, ... } },
}
```

### Performance Considerations

- Use `VeryLazy` autocmd for plugin configs that don't need immediate startup
- Lazy-load plugins by specifying `ft`, `cmd`, or `keys` triggers

### Neovim-Specific Patterns

- Use `vim.opt.*` for options (not `set` command)
- Use `vim.g.*` for global variables
- Use `vim.api.nvim_*` for advanced API calls
- Check existing LazyVim implementations before creating custom autocmds

## File Organization

```
~/.config/nvim/
├── init.lua              # Bootstrap entry point
├── lazyvim.json          # LazyVim extras and version config
├── stylua.toml           # Code formatter config
├── .neoconf.json         # LSP/Neodev configuration
├── lua/
│   ├── config/           # Core configs (lazy.lua, options.lua, keymaps.lua, autocmds.lua)
│   └── plugins/          # Plugin specifications
└── .gitignore            # Already configured for nvim artifacts
```
