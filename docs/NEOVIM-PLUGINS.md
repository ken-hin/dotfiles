# Neovim plugins, collisions and language tools

What every plugin in `nvim/lazy-lock.json` does, which ones collide, and which LSPs, linters and formatters are worth keeping.
For keymaps, see [NEOVIM.md](./NEOVIM.md).

Written 2026-12-31 from the working copy of `nvim/`, including changes not yet committed (Neovim 0.13.0, 69 locked plugins, 36 LazyVim extras).
Items marked **tested** were checked by running this config in a scratch copy.

## Contents

1. [What to fix first](#what-to-fix-first)
2. [Every plugin](#every-plugin)
3. [Collisions](#collisions)
4. [LSPs, linters and formatters](#lsps-linters-and-formatters)
5. [Cleanup checklist](#cleanup-checklist)

## What to fix first

1. **auto-save can accept Claude's diffs for you.** Leaving a changed diff window saves it, and claudecode.nvim treats a save as "accept". [Fix](#auto-save-and-claudecode)
2. **Your git gutter is changing.** The `mini-diff` extra turned gitsigns off, but mini.diff isn't installed yet. You also lose the stage, reset and blame keys. [Details](#minidiff-replaced-gitsigns)
3. **The Django server runs on every HTML file** in a git repo, Django or not. [Fix](#django-template-lsp)
4. **The Docker Compose server never starts.** [Fix](#docker-compose)
5. **Six Mason tools are installed but nothing uses them.** [List](#installed-but-unused)

## Every plugin

### Core and libraries

| Plugin | What it does |
| --- | --- |
| lazy.nvim | Plugin manager. Installs, updates and lazy-loads everything, and writes the lockfile |
| LazyVim | The base config: default plugins, keymaps, options and the "extras" system |
| snacks.nvim | A bundle of small tools. You use its picker, file explorer, notifications, terminal, input box and scope text objects |
| plenary.nvim | Lua helper library. Harpoon needs it |
| nui.nvim | UI component library. noice needs it |
| async.nvim | Async helper library. refactoring.nvim needs it |

### Look and feel

| Plugin | What it does |
| --- | --- |
| catppuccin | Your colorscheme. `autocmds.lua` also takes its line number colors from it |
| tokyonight.nvim | LazyVim's default colorscheme. Installed but not active |
| lualine.nvim | Statusline at the bottom |
| bufferline.nvim | Open buffers shown as tabs along the top |
| dashboard-nvim | Start screen |
| noice.nvim | Replaces the UI for messages, the command line and LSP docs |
| which-key.nvim | Popup showing which keys come next |
| mini.icons | File and symbol icons. Also stands in for nvim-web-devicons |
| nvim-web-devicons | Older icon library. Never loads, because mini.icons replaces it (**tested**) |
| indent-blankline.nvim | Vertical line at every indent level |
| mini.indentscope | Animated line for the indent block you're in |
| mini.animate | Animates scrolling and window resizing |
| smear-cursor.nvim | Smear trail behind the cursor |
| mini.hipatterns | Shows color codes like `#ff5500` in their color |
| nvim-navic | Breadcrumbs (class > method) in your statusline |
| nvim-treesitter-context | Pins the current function or class header to the top of the window |

### Moving around

| Plugin | What it does |
| --- | --- |
| flash.nvim | Jump anywhere on screen with `s` and a label |
| harpoon | Bookmark a few files per project and jump to them |
| nvim-spider | `w`, `e` and `b` stop inside camelCase and snake_case |
| vim-illuminate | Highlights other uses of the word under the cursor. `]]` and `[[` jump between them |
| outline.nvim | Sidebar of the symbols in a file |
| trouble.nvim | List view for diagnostics, references and quickfix |
| todo-comments.nvim | Highlights and lists TODO, FIX, HACK and similar comments |
| grug-far.nvim | Search and replace across files |
| persistence.nvim | Saves and restores sessions per folder |

### Editing

| Plugin | What it does |
| --- | --- |
| auto-save.nvim | Saves when you leave a buffer, or about 3 seconds after you stop |
| better-escape.nvim | `jj` or `jk` leaves insert mode without lag |
| mini.ai | More text objects: function, class, argument and so on |
| mini.pairs | Auto-closes brackets and quotes |
| mini.surround | Add, delete or change surrounding characters (`gsa`, `gsd`, `gsr`) |
| mini.comment | Comment toggling with `gc` |
| ts-comments.nvim | Makes Neovim's built-in `gc` use the right comment style in mixed files |
| nvim-ts-context-commentstring | Does the same job for mini.comment |
| dial.nvim | `<C-a>` and `<C-x>` also work on dates, booleans and more |
| yanky.nvim | Yank history, and cycling through it after a paste |
| inc-rename.nvim | Live preview while renaming a symbol |
| refactoring.nvim | Extract function, extract or inline variable, debug prints |

### Completion and snippets

| Plugin | What it does |
| --- | --- |
| nvim-cmp | The completion menu. Replaced blink.cmp |
| cmp-nvim-lsp | Completions from language servers |
| cmp-buffer | Completions from words in the buffer |
| cmp-path | Completions for file paths |
| cmp-git | Completions for commits, issues and PRs, mostly in commit messages |
| cmp-mini-snippets | Shows mini.snippets entries in the menu |
| tailwindcss-colorizer-cmp.nvim | Color swatches beside Tailwind classes in the menu |
| mini.snippets | Expands snippets and jumps between their fields |
| friendly-snippets | Ready-made snippets for many languages |
| nvim-snippets | Older snippet engine. Disabled by the mini-snippets extra |

### Syntax, LSP, formatting and linting

| Plugin | What it does |
| --- | --- |
| nvim-treesitter | Installs syntax parsers for highlighting, folds and indents |
| nvim-treesitter-textobjects | Move by function, class or argument. Feeds mini.ai |
| nvim-ts-autotag | Closes and renames HTML and JSX tags |
| nvim-lspconfig | Ready-made settings for language servers |
| mason.nvim | Installs language servers, linters and formatters |
| mason-lspconfig.nvim | Connects the two, and **auto-starts servers Mason has installed** unless your config disables them |
| conform.nvim | Runs formatters on save |
| nvim-lint | Runs linters that aren't language servers |
| lazydev.nvim | Teaches the Lua server about Neovim's API |
| SchemaStore.nvim | JSON schemas, so files like `package.json` get validated |
| clangd_extensions.nvim | Extra clangd features for C and C++ |
| venv-selector.nvim | Picks the Python virtualenv |

### Git, Markdown and AI

| Plugin | What it does |
| --- | --- |
| gitsigns.nvim | Git change markers, plus hunk staging and blame. **Disabled** by the mini-diff extra |
| render-markdown.nvim | Styles Markdown inside the buffer |
| markdown-preview.nvim | Live Markdown preview in the browser |
| claudecode.nvim | Connects Claude Code to Neovim, including diffs you accept or reject |

### Turned on, but not in the lockfile

| Plugin | Why |
| --- | --- |
| mini.diff | The extra is on but the plugin isn't installed. Neovim should install it on the next start |
| neo-tree.nvim | The extra is on, but LazyVim skips it because the snacks explorer wins |

## Collisions

### Real problems

#### auto-save and claudecode

auto-save writes any changed buffer when you leave it. Claude's proposed changes open in a buffer where writing means "accept". A changed one can be accepted when you only meant to switch windows.

**Tested** with a stand-in buffer of the same type (`acwrite`): auto-save wrote it. claudecode.nvim's README also warns about this. It wasn't tested with a live Claude session.

Fix, in `lua/plugins/auto-save.lua` inside `opts`. **Tested**: the diff-type buffer is left alone and normal files still save.

```lua
condition = function(buf)
  return vim.bo[buf].buftype == "" -- only real files, never Claude diffs
end,
```

#### mini.diff replaced gitsigns

The mini-diff extra disables gitsigns so that only one of them draws in the git gutter. mini.diff shows changes and an overlay (`<leader>go`), but you lose:

- the `<leader>gh…` keys for staging, resetting, previewing and blaming hunks
- the `ih` hunk text object

**Recommendation:** turn off `editor.mini-diff` in `:LazyExtras`. gitsigns does more, and `NEOVIM.md` documents its keys.

#### auto-save and format on save

Every auto-save also runs the formatter (**tested**), so code can reformat itself about 3 seconds after you pause. Nothing is broken, but it can be jarring. If it bothers you, `<leader>uf` turns off format on save, and `<leader>cf` formats by hand.

The comment in `auto-save.lua` says "Wait 1s", but the setting is 3000 ms.

### Duplicates

| Plugins | What happens | Suggestion |
| --- | --- | --- |
| mini.comment + ts-comments | mini.comment takes over `gc`, so ts-comments has little left to do | Turn off `coding.mini-comment`. The built-in `gc` takes over (**tested**), and nvim-ts-context-commentstring goes too |
| `editor.neo-tree` + `editor.snacks_explorer` | Snacks wins and neo-tree never loads (**tested**) | Turn off `editor.neo-tree` |
| `editor.harpoon2` + your `harpoon2.lua` | Your file replaces the extra's keys and ignores its settings | Turn off the extra. Your keys keep working (**tested**) |
| mini.indentscope + snacks scope | Both offer `ii`, `ai`, `[i` and `]i`. Snacks wins (**tested**) | Harmless. Keep mini.indentscope only if you like the animated line |
| vim-illuminate + snacks words | Same feature. The extra turns the snacks one off | Optional: drop the illuminate extra and use snacks |
| nvim-web-devicons + mini.icons | mini.icons answers for both | Optional: remove the dependency line in `lualine.lua` |
| nvim-navic + treesitter-context + outline | Three views of where you are in the file | Personal taste |

### Smaller things to know

- **`<Tab>` and `<C-i>`:** many terminals send the same code for both. Where they do, your `<Tab>` = next buffer mapping also replaces `<C-i>` (jump forward). This is most likely inside tmux.
- **`scrolloff = 999` + mini.animate:** the cursor stays centered, so most jumps scroll the window and get animated. Single-line moves don't. If it feels slow, `<leader>ua` turns animation off.
- **noice + inc-rename:** your `noice.lua` sets `inc_rename = false`, which overrides the extra. Renaming still has its key, just without the popup box.
- **nvim-spider:** the comment in `nvim-spider.lua` says `ciw` and `daw` use sub-words. They don't. Only `w`, `e` and `b` change, so `cw` does but `ciw` doesn't.

### Look like conflicts, but are fine

- **indent-blankline + mini.indentscope:** one draws every level, the other the current one. LazyVim turns off the overlap.
- **smear-cursor + mini.animate:** mini.animate's cursor animation is turned off for you.
- **noice + snacks notifications:** noice handles messages and snacks displays them.
- **flash + mini.surround:** `s` and `gs…` are separate keys.
- **outline + trouble:** both want `<leader>cs`. LazyVim gives it to outline.
- **render-markdown + markdown-preview:** one works in the buffer, the other in the browser.

## LSPs, linters and formatters

- An **LSP** understands your code: errors, completion, go to definition, rename.
- A **linter** flags likely bugs and bad style.
- A **formatter** rewrites layout only.

### What runs for each language

| Language | LSP | Linter | Formatter on save |
| --- | --- | --- | --- |
| Python | pyright, ruff | ruff | black |
| JS / TS | vtsls | eslint, if the project has a config | prettier, then eslint fixes |
| Svelte | svelte | eslint, if configured | prettier if the project has its Svelte plugin, otherwise the svelte LSP |
| HTML | html, djlsp | none | prettier |
| CSS | cssls | cssls | prettier |
| Tailwind | tailwindcss, only in Tailwind projects | tailwindcss | none |
| JSON | jsonls | jsonls | prettier |
| Markdown | marksman | markdownlint-cli2 | prettier, markdownlint-cli2, markdown-toc |
| Shell (sh, bash) | bashls | shellcheck, through bashls | shfmt |
| Zsh | none | none | none |
| C / C++ | clangd | clang-tidy, built into clangd | clangd |
| Dockerfile | dockerls | hadolint | dockerls |
| Docker Compose | none, [see below](#docker-compose) | none | prettier |
| TOML | taplo | taplo | taplo |
| Lua | lua_ls | lua_ls | stylua |
| Java, Makefile | none | none | none |

### Language servers

| Tool | What it does | Keep? |
| --- | --- | --- |
| pyright | Python types, completion and navigation | Yes |
| basedpyright | A fork of pyright with stricter checks. Installed but disabled | **Remove**, or switch to it. Never run both |
| ruff | Very fast Python linter and formatter | Yes |
| vtsls | JavaScript and TypeScript | Yes. The Svelte extra needs it |
| svelte-language-server | Svelte components | Only if you write Svelte |
| tailwindcss-language-server | Tailwind class completion | Only if you use Tailwind |
| eslint-lsp | Runs a project's ESLint rules | Only if you write JS or TS |
| html-lsp, css-lsp | HTML and CSS completion and checks | Yes |
| django-template-lsp | Django template tags and completion | Yes if you use Django, but [limit it](#django-template-lsp) |
| json-lsp | JSON checks and completion with schemas | Yes |
| marksman | Markdown links, headings and references | Yes |
| bash-language-server | Shell completion. Runs shellcheck for you | Yes |
| clangd | C and C++ | Only if you write C or C++ |
| dockerfile-language-server | Dockerfile completion and checks | Yes |
| docker-compose-language-service | Compose completion and checks | Yes, once [fixed](#docker-compose) |
| taplo | TOML checks and formatting, such as `pyproject.toml` | Yes |
| lua-language-server | Lua, for this config | Yes |
| ast-grep | Search and lint by code structure. The server needs an `sgconfig.yml` | Optional. grug-far can use it as a search engine |

To drop Svelte, Tailwind, ESLint or C/C++, turn off the matching extra in `:LazyExtras` first. Otherwise LazyVim reinstalls the server.

### Linters

| Tool | What it does | Keep? |
| --- | --- | --- |
| shellcheck | Finds shell script bugs | Yes |
| hadolint | Dockerfile best practices. Goes deeper than dockerls | Yes |
| markdownlint-cli2 | Markdown style rules, and fixes some | Yes |
| clang-tidy | C and C++ checks | **Remove**. clangd has it built in |
| luacheck | Lua linter | **Remove**. Unused, and lua_ls covers it |
| checkstyle | Java style checks | **Remove**. Unused |
| dotenv-linter | Checks `.env` files | **Remove**, or connect it to nvim-lint |

### Formatters

| Tool | What it does | Keep? |
| --- | --- | --- |
| prettier | JS, TS, HTML, CSS, JSON, YAML and Markdown | Yes |
| stylua | Lua | Yes |
| shfmt | Shell | Yes |
| black | Python | **Redundant**. Ruff formats in nearly the same style |
| markdown-toc | Updates a table of contents in files with a `<!-- toc -->` marker | Fine. It does nothing otherwise |
| clang-format | C and C++ | **Remove**. clangd has it built in |
| spring-javaformat | Java, Spring style | **Remove**. Unused |
| mbake | Makefiles | **Remove**, or connect it to conform |

### Other Mason packages

| Tool | What it does | Keep? |
| --- | --- | --- |
| tree-sitter-cli | Builds syntax parsers | Yes. nvim-treesitter needs it |
| bash-debug-adapter | Bash debugger | **Remove**. You have no debugger plugin |

### Installed but unused

Nothing in your config or LazyVim calls these: `luacheck`, `checkstyle`, `dotenv-linter`, `spring-javaformat`, `mbake`, `bash-debug-adapter`.

Also safe to remove:

- `clang-tidy` and `clang-format`, because clangd includes both
- `basedpyright`, because it's disabled

If you run any of these outside Neovim from Mason's `bin` folder, keep those.

### Python: drop black

Ruff already runs on every Python file, and its formatter is designed to replace black. Turn off `formatting.black` in `:LazyExtras` and ruff formats on save instead (**tested**). Then remove `black` in `:Mason`. Keep black if a project you share requires its exact output.

### Django template LSP

Mason-installed servers start automatically, and this one accepts any HTML file in a git repo. In a non-Django repo it also shows a "Failed to collect project-specific Django data" message (**tested**).

To limit it to Django template files, add a file such as `lua/plugins/lsp.lua` (**tested**):

```lua
return {
  "neovim/nvim-lspconfig",
  opts = { servers = { djlsp = { filetypes = { "htmldjango" } } } },
}
```

The catch: Django templates that Neovim detects as plain `html` won't get it either. For those, run `:set ft=htmldjango`.

### Docker Compose

The server only starts for the filetype `yaml.docker-compose`, but Neovim calls these files plain `yaml`. Add this to `lua/config/options.lua` (**tested**; prettier still formats the file):

```lua
vim.filetype.add({
  filename = {
    ["docker-compose.yml"] = "yaml.docker-compose",
    ["docker-compose.yaml"] = "yaml.docker-compose",
    ["compose.yml"] = "yaml.docker-compose",
    ["compose.yaml"] = "yaml.docker-compose",
  },
})
```

### Gaps

- **Zsh has no tools at all**, even though this repo has zsh config. bashls, shellcheck and shfmt don't run on it.
- **Java and Makefiles** have tools installed but not connected.

## Cleanup checklist

- [ ] Add the auto-save `condition`
- [ ] `:LazyExtras`: turn off `editor.mini-diff`, `editor.neo-tree`, `editor.harpoon2`, `coding.mini-comment` and `formatting.black`
- [ ] Limit djlsp and add the Compose filetypes
- [ ] `:Mason` (`X` uninstalls): `basedpyright`, `black`, `luacheck`, `checkstyle`, `dotenv-linter`, `spring-javaformat`, `mbake`, `bash-debug-adapter`, `clang-tidy`, `clang-format`
- [ ] Restart Neovim, then `:Lazy` and `X` to remove leftover plugins
