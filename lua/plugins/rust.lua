return {
  -- rustaceanvim: Industry standard Rust LSP, DAP, and tooling integration
  {
    "mrcjkb/rustaceanvim",
    version = vim.fn.has("nvim-0.10.0") == 0 and "^4" or "^5",
    ft = { "rust" },
    opts = {
      server = {
        on_attach = function(_, bufnr)
          local map = function(lhs, rhs, desc)
            vim.keymap.set("n", lhs, rhs, { buffer = bufnr, desc = desc })
          end

          -- Rust-specific LSP & analysis keymaps
          map("<leader>ca", function()
            vim.cmd.RustLsp("codeAction")
          end, "Code Action (Rust)")

          map("<leader>cr", function()
            vim.cmd.RustLsp({ "hover", "actions" })
          end, "Hover Actions (Rust)")

          map("<leader>cR", function()
            vim.cmd.RustLsp("runnables")
          end, "Runnables (Rust)")

          map("<leader>ce", function()
            vim.cmd.RustLsp("explainError")
          end, "Explain Error")

          map("<leader>cd", function()
            vim.cmd.RustLsp("openDocs")
          end, "Open Docs.rs")

          map("<leader>cm", function()
            vim.cmd.RustLsp("expandMacro")
          end, "Expand Macro")

          map("<leader>cp", function()
            vim.cmd.RustLsp("parentModule")
          end, "Parent Module")

          map("<leader>co", function()
            vim.cmd.RustLsp("openCargo")
          end, "Open Cargo.toml")

          map("<leader>dr", function()
            vim.cmd.RustLsp("debuggables")
          end, "Debuggables (Rust)")
        end,
        default_settings = {
          -- rust-analyzer language server configuration
          ["rust-analyzer"] = {
            cargo = {
              allFeatures = true,
              loadOutDirsFromCheck = true,
              buildScripts = {
                enable = true,
              },
            },
            -- Enable clippy on save for modern linting
            checkOnSave = true,
            check = {
              command = "clippy",
              extraArgs = { "--no-deps" },
            },
            procMacro = {
              enable = true,
              ignored = {
                ["async-trait"] = { "async_trait" },
                ["napi-derive"] = { "napi" },
                ["async-recursion"] = { "async_recursion" },
              },
            },
            files = {
              excludeDirs = {
                ".direnv",
                ".git",
                ".github",
                ".gitlab",
                "bin",
                "node_modules",
                "target",
                "venv",
                ".venv",
              },
            },
            inlayHints = {
              bindingModeHints = { enable = false },
              chainingHints = { enable = true },
              closingBraceHints = { enable = true, minLines = 25 },
              closureReturnTypeHints = { enable = "never" },
              lifetimeElisionHints = { enable = "never", useParameterNames = false },
              typeHints = {
                enable = true,
                hideClosureInitialization = false,
                hideNamedConstructor = false,
              },
            },
          },
        },
      },
    },
    config = function(_, opts)
      vim.g.rustaceanvim = vim.tbl_deep_extend("keep", vim.g.rustaceanvim or {}, opts or {})
    end,
  },

  -- crates.nvim: Industry standard for Cargo.toml dependency management
  {
    "Saecki/crates.nvim",
    event = { "BufRead Cargo.toml" },
    opts = {
      completion = {
        cmp = {
          enabled = true,
        },
        crates = {
          enabled = true,
          max_results = 8,
          min_chars = 3,
        },
      },
      lsp = {
        enabled = true,
        actions = true,
        completion = true,
        hover = true,
      },
    },
    config = function(_, opts)
      local crates = require("crates")
      crates.setup(opts)

      -- Buffer-local keymaps for Cargo.toml to prevent conflicts with other filetypes
      vim.api.nvim_create_autocmd("BufRead", {
        pattern = "Cargo.toml",
        callback = function(ev)
          local map = function(lhs, rhs, desc)
            vim.keymap.set("n", lhs, rhs, { buffer = ev.buf, desc = desc })
          end

          map("<leader>ct", crates.toggle, "Toggle Crate Info")
          map("<leader>cr", crates.reload, "Reload Crate Info")
          map("<leader>cv", crates.show_versions_popup, "Show Crate Versions")
          map("<leader>cf", crates.show_features_popup, "Show Crate Features")
          map("<leader>cd", crates.show_dependencies_popup, "Show Crate Dependencies")
          map("<leader>cu", crates.update_crate, "Update Crate")
          map("<leader>cU", crates.update_all_crates, "Update All Crates")
          map("<leader>ca", crates.upgrade_crate, "Upgrade Crate")
          map("<leader>cA", crates.upgrade_all_crates, "Upgrade All Crates")
          map("<leader>ch", crates.open_homepage, "Open Crate Homepage")
          map("<leader>cR", crates.open_repository, "Open Crate Repository")
          map("<leader>cD", crates.open_documentation, "Open Crate Docs")
          map("<leader>cC", crates.open_crates_io, "Open Crates.io")
        end,
      })
    end,
  },

  -- Treesitter syntax highlighting for Rust, RON, and TOML
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      if type(opts.ensure_installed) == "table" then
        vim.list_extend(opts.ensure_installed, { "rust", "ron", "toml" })
      end
    end,
  },

  -- Ensure codelldb debugger is installed via Mason
  {
    "mason-org/mason.nvim",
    optional = true,
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}
      vim.list_extend(opts.ensure_installed, { "codelldb" })
    end,
  },

  -- Neotest integration with rustaceanvim test adapter
  {
    "nvim-neotest/neotest",
    optional = true,
    opts = function(_, opts)
      opts.adapters = opts.adapters or {}
      vim.list_extend(opts.adapters, {
        require("rustaceanvim.neotest"),
      })
    end,
  },

  -- Cargo commands integration (convenient shortcuts mirroring UV commands)
  {
    "nvim-lua/plenary.nvim",
    keys = {
      {
        "<leader>cgr",
        function()
          vim.cmd("terminal cargo run")
        end,
        desc = "Cargo Run",
      },
      {
        "<leader>cgt",
        function()
          vim.cmd("terminal cargo test")
        end,
        desc = "Cargo Test",
      },
      {
        "<leader>cgb",
        function()
          vim.cmd("terminal cargo build")
        end,
        desc = "Cargo Build",
      },
      {
        "<leader>cgc",
        function()
          vim.cmd("terminal cargo check")
        end,
        desc = "Cargo Check",
      },
      {
        "<leader>cgl",
        function()
          vim.cmd("terminal cargo clippy")
        end,
        desc = "Cargo Clippy",
      },
      {
        "<leader>cga",
        function()
          local package = vim.fn.input("Crate to add: ")
          if package ~= "" then
            vim.cmd("terminal cargo add " .. package)
          end
        end,
        desc = "Cargo Add Crate",
      },
      {
        "<leader>cgu",
        function()
          vim.cmd("terminal cargo update")
        end,
        desc = "Cargo Update",
      },
    },
  },

  -- Which-key group registration for Cargo
  {
    "folke/which-key.nvim",
    opts = {
      defaults = {
        { "<leader>cg", group = "cargo" },
      },
    },
  },
}
