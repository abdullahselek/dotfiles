# Neovim Configuration

Personal dotfiles of my Neovim configurations and plugins for local development, built on top of [LazyVim](https://www.lazyvim.org/).

Features comprehensive, industry-standard IDE support for **Python**, **Rust**, and **C/C++** with language servers, formatters, linters, debuggers (DAP), and test runners.

---

## Prerequisites

Before starting, ensure the necessary language tools are installed on your system:

### Python
- **Python 3** (`python3`)
- **[uv](https://github.com/astral-sh/uv)** (fast Python package and project manager):
  ```bash
  curl -LsSf https://astral.sh/uv/install.sh | sh
  ```

### Rust
- **Rust toolchain** via [rustup](https://rustup.rs/):
  ```bash
  curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
  ```
- **Required Rust components** (rust-analyzer, standard library source, Clippy, and Rustfmt):
  ```bash
  rustup component add rust-analyzer rust-src clippy rustfmt
  ```

---

## Python

Python support includes LSP (`pyright`, `ruff_lsp`), formatting (`black`, `isort`), linting and diagnostics (`ruff`, `mypy`), debugging via DAP (`nvim-dap-python`, `nvim-dap-ui`), test execution via Neotest (`neotest-python`), docstring generation (`neogen`), and UV CLI integration.

### Virtual Environment & Code Actions
| Shortcut | Action | Description |
| --- | --- | --- |
| `<leader>cv` | Select VirtualEnv | Browse and activate workspace virtual environments (`.venv`, `venv`) |
| `<leader>co` | Organize Imports | Organize and sort Python imports via LSP code action |
| `<leader>cn` | Generate Docstring | Generate Google-style Python docstring for function/class via `neogen` |

### UV Integration Commands (`<leader>cu`)
| Shortcut | Action | Description |
| --- | --- | --- |
| `<leader>cua` | UV Add Package | Prompt for package name and execute `uv add <package>` |
| `<leader>cur` | UV Remove Package | Prompt for package name and execute `uv remove <package>` |
| `<leader>cus` | UV Sync | Execute `uv sync` to sync project dependencies |
| `<leader>cuu` | UV Update Lock | Execute `uv lock --upgrade` to update lockfile |
| `<leader>cur` | UV Run File | Execute `uv run %` to run the active Python script |

### Debugging & Testing
| Shortcut | Action | Description |
| --- | --- | --- |
| `<leader>du` | Toggle DAP UI | Open or close the interactive debugger interface |
| `<leader>de` | DAP Eval | Evaluate expression under cursor or visual selection |
| `<leader>tt` | Run Nearest Test | Run closest Python test under cursor via `neotest` |
| `<leader>tf` | Run File Tests | Run all tests in current Python file |
| `<leader>ts` | Toggle Test Summary | Toggle Neotest interactive test summary tree |

---

## Rust

Rust development is powered by **[`mrcjkb/rustaceanvim`](https://github.com/mrcjkb/rustaceanvim)** (the official successor to `rust-tools.nvim`) with `rust-analyzer` configured with Clippy linting on save, **[`Saecki/crates.nvim`](https://github.com/Saecki/crates.nvim)** for `Cargo.toml` dependency management, Treesitter syntax highlighting for `rust`, `ron`, and `toml`, native debugging with `codelldb`, and testing with `neotest`.

### Rust Code & LSP Actions (`rustaceanvim`)
| Shortcut | Action | Description |
| --- | --- | --- |
| `<leader>ca` | Code Action (Rust) | Open Rust-specific code actions and quickfixes |
| `<leader>cr` | Hover Actions (Rust) | Open rich hover actions menu for symbol under cursor |
| `<leader>cR` | Runnables | Select and run executable targets, main functions, and tests |
| `<leader>ce` | Explain Error | Show detailed compiler diagnostic explanation for error under cursor |
| `<leader>cd` | Open Docs.rs | Open documentation on [docs.rs](https://docs.rs) for symbol under cursor |
| `<leader>cm` | Expand Macro | Recursively expand the macro under cursor |
| `<leader>cp` | Parent Module | Jump to definition of parent module |
| `<leader>co` | Open Cargo.toml | Jump directly to crate's `Cargo.toml` file |
| `<leader>dr` | Debuggables (Rust) | Select and debug targets via `codelldb` |

### Cargo Shortcuts (`<leader>cg`)
| Shortcut | Action | Description |
| --- | --- | --- |
| `<leader>cgr` | Cargo Run | Execute `cargo run` in integrated terminal |
| `<leader>cgt` | Cargo Test | Execute `cargo test` in integrated terminal |
| `<leader>cgb` | Cargo Build | Execute `cargo build` in integrated terminal |
| `<leader>cgc` | Cargo Check | Execute `cargo check` in integrated terminal |
| `<leader>cgl` | Cargo Clippy | Execute `cargo clippy` in integrated terminal |
| `<leader>cga` | Cargo Add Crate | Prompt for crate name and execute `cargo add <crate>` |
| `<leader>cgu` | Cargo Update | Execute `cargo update` in integrated terminal |

### `Cargo.toml` Dependency Management (`crates.nvim`)
*These buffer-local shortcuts become active when opening any `Cargo.toml` file:*

| Shortcut | Action | Description |
| --- | --- | --- |
| `<leader>ct` | Toggle Crate Info | Toggle inline crate version hints on/off |
| `<leader>cr` | Reload Crate Info | Fetch and refresh latest crate data from crates.io |
| `<leader>cv` | Show Crate Versions | Open popup listing all available versions of crate |
| `<leader>cf` | Show Crate Features | Open interactive popup to view and toggle crate features |
| `<leader>cd` | Show Dependencies | Open popup listing dependencies for crate |
| `<leader>cu` | Update Crate | Update crate under cursor to latest matching version |
| `<leader>cU` | Update All Crates | Update all crates in `Cargo.toml` |
| `<leader>ca` | Upgrade Crate | Upgrade crate under cursor to newest version (even breaking) |
| `<leader>cA` | Upgrade All Crates | Upgrade all crates in `Cargo.toml` to newest versions |
| `<leader>ch` | Open Homepage | Open crate's homepage in web browser |
| `<leader>cR` | Open Repository | Open crate's git repository in web browser |
| `<leader>cD` | Open Documentation | Open crate's docs on [docs.rs](https://docs.rs) |
| `<leader>cC` | Open Crates.io | Open crate's page on [crates.io](https://crates.io) |

### Debugging & Testing
- **Debugging**: Integrated via `nvim-dap` and Mason's `codelldb`. Press `<leader>dr` inside any Rust file to launch debuggables or `<leader>du` to toggle DAP UI.
- **Testing**: Integrated via `rustaceanvim.neotest` with `neotest`. Use `<leader>tt` to run nearest test or `<leader>ts` to inspect test results.
