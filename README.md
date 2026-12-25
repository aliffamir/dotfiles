# dotfiles ☕

This directory contains the dotfiles for my system and development workflow.

## Requirements

Make sure the following tools are installed on your system. The commands below use Homebrew for macOS, substitute with your preferred package manager for Linux or Windows.

### Git

```
brew install git
```

### Stow

```
brew install stow
```

## Installation

1. Check out the dotfiles repo in your $HOME directory using git

```
$ git clone git@github.com:aliffamir/dotfiles.git
$ cd dotfiles
```

2. Use GNU stow to create symlinks

```
$ stow .
```

## Neovim Keybindings

Press `Space` for `<leader>`. Keys are case-sensitive. These tables cover the custom mappings in this configuration and selected built-in and plugin shortcuts.

### Notation

| Notation | Meaning |
| --- | --- |
| `<leader>` | Space |
| `<C-x>` | Ctrl + x |
| `<S-x>` | Shift + x |
| `<CR>` | Enter |
| `<Esc>` | Escape |
| `<Tab>` | Tab |

### Modes

| Symbol | Mode |
| --- | --- |
| `N` | Normal |
| `I` | Insert |
| `V` | Visual |
| `T` | Terminal |

### General

| Keybinding | Mode | Description |
| --- | --- | --- |
| `<leader>w` | N | Save current file |
| `<leader>?` | N | Show buffer-local keybindings (WhichKey) |
| `<leader>x` | N | Make current file executable |
| `<leader>s` | N | Prepare global substitution of word under cursor |
| `Q` | N | Disabled |

### Navigation

| Keybinding | Mode | Description |
| --- | --- | --- |
| `<C-d>` | N | Scroll half a page down and centre cursor |
| `<C-u>` | N | Scroll half a page up and centre cursor |
| `n` | N | Repeat search forwards in search direction, centre cursor and open folds |
| `N` | N | Repeat search in opposite direction, centre cursor and open folds |
| `<C-k>` | N | Next quickfix entry and centre cursor |
| `<C-j>` | N | Previous quickfix entry and centre cursor |

### Editing

| Keybinding | Mode | Description |
| --- | --- | --- |
| `J` | N | Join next line while preserving cursor position |
| `J` | V | Move selected lines down and reindent |
| `K` | V | Move selected lines up and reindent |
| `<Tab>` | N | Indent current line |
| `<S-Tab>` | N | Unindent current line |
| `<Tab>` | V | Indent selected lines and keep them selected |
| `<S-Tab>` | V | Unindent selected lines and keep them selected |
| `<S-Tab>` | I | Decrease indentation |
| `<leader>d` | N | Delete using the black hole register, followed by a motion |
| `<leader>d` | V | Delete selection without overwriting registers |

### System Clipboard

| Keybinding | Mode | Description |
| --- | --- | --- |
| `<leader>y` | N | Yank to system clipboard, followed by a motion |
| `<leader>y` | V | Yank selection to system clipboard |
| `<leader>yy` | N | Yank current line to system clipboard |
| `<leader>Y` | N | Yank from cursor to last non-blank character of line |
| `<leader>p` | N | Paste from system clipboard after cursor |
| `<leader>P` | N | Paste from system clipboard before cursor |
| `<leader>p` | V | Replace selection with system clipboard contents |
| `<leader>P` | V | Replace selection with system clipboard contents using `P` |

### File Explorer — Neo-tree

| Keybinding | Mode | Description |
| --- | --- | --- |
| `<C-m>` | N | Toggle file explorer |
| `<C-n>` | N | Open filesystem explorer on the right and reveal current file |

### Buffer switching — Snipe

Press **`gb`** in Normal mode, then type the tag beside the buffer you want.
For example, if `main.cpp` has the tag `a`, press `gba` to switch to it.
`<leader>gb` toggles Git blame instead.

Inside the menu, Snipe uses a comma as its own leader. Replace `a` with the displayed tag.

| Key | Action |
| --- | --- |
| `a` | Switch to the buffer tagged `a` |
| `,av` | Open that buffer in a vertical split |
| `,ah` | Open it in a horizontal split |
| `,ad` | Close that buffer |
| `<CR>` | Switch to the buffer under the cursor |
| `V` / `H` | Open the highlighted buffer in a vertical / horizontal split |
| `D` | Close the highlighted buffer |
| `J` / `K` | Next / previous page |
| `<Esc>` | Dismiss the menu |

### Fuzzy Finder — Telescope

| Keybinding | Mode | Description |
| --- | --- | --- |
| `<leader>ff` | N | Find files |
| `<leader>fg` | N | Live grep across project |
| `<leader>fb` | N | Find open buffers |

### Language Server Protocol (LSP)

Available when a language server is attached to the current buffer.

| Keybinding | Mode | Description |
| --- | --- | --- |
| `K` | N | Show hover documentation |
| `gd` | N | Go to definition |
| `gD` | N | Go to declaration |
| `<leader>vws` | N | Search workspace symbols |
| `<leader>vd` | N | Show diagnostics in a floating window |
| `<leader>vca` | N | Show available code actions |
| `<leader>vrr` | N | Find references |
| `<leader>vrn` | N | Rename symbol |
| `<C-h>` | I | Show signature help |

### Diagnostics — Neovim defaults

| Keybinding | Mode | Description |
| --- | --- | --- |
| `[d` / `]d` | N | Previous / next diagnostic |
| `[D` / `]D` | N | First / last diagnostic |

### Formatting — none-ls

| Keybinding | Mode | Description |
| --- | --- | --- |
| `<leader>f` | N | Format current buffer using LSP |

### Autocompletion — nvim-cmp

| Keybinding | Mode | Description |
| --- | --- | --- |
| `<C-Space>` | I | Trigger completion menu |
| `<C-n>` | I | Select next completion item |
| `<C-p>` | I | Select previous completion item |
| `<C-e>` | I | Abort completion |
| `<CR>` | I | Confirm selected completion or accept first item |

### Git — Gitsigns

| Keybinding | Mode | Description |
| --- | --- | --- |
| `<leader>gh` | N | Preview Git hunk |
| `<leader>gb` | N | Toggle current line Git blame |

### Debugging — nvim-dap

| Keybinding | Mode | Description |
| --- | --- | --- |
| `<leader>dt` | N | Toggle breakpoint |
| `<leader>dc` | N | Start or continue debugging |

The debugging UI opens automatically when a debugging session starts
and closes when the session terminates.

### Terminal — ToggleTerm

| Keybinding | Mode | Description |
| --- | --- | --- |
| `<C-\>` | N, T | Toggle floating terminal |
| `<Esc>` | T | Exit terminal input mode and enter Normal mode |

### Dashboard — Alpha

Available on the startup dashboard.

| Keybinding | Description |
| --- | --- |
| `e` | Create new file and enter Insert mode |
| `f` | Find file |
| `c` | Open Neovim configuration directory |
| `l` | Open Lazy plugin manager |
| `m` | Open Mason package manager |
| `q` | Quit Neovim |

### Leader Key Reference

| Prefix | Category |
| --- | --- |
| `<leader>f` | Formatting and file searching |
| `<leader>g` | Git |
| `<leader>v` | LSP |
| `<leader>d` | Deletion and debugging |
| `<leader>y` | System clipboard yank |
| `<leader>p` | System clipboard paste |
