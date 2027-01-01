--------------------------------------------------------
-- Mason is a package manager for various CLI and
-- server applications that connect to neovim for
-- various LSP, formatting, and other features.
--------------------------------------------------------

return {
    "williamboman/mason.nvim",
    config = function()
        -- Checked before setup, which puts Mason's own packages on the PATH
        local has_system_nixfmt = vim.fn.executable("nixfmt") == 1

        require("mason").setup()

        -- Checks listed packages and installs them
        -- if they are not already:

        local registry = require("mason-registry")

        -- These are package names sourced from the Mason registry,
        -- and may not necessarily match the server names used in lspconfig.
        -- Apply version property if a specific version is desired.
        local ensure_installed = {
            -- LSPs
            { name = "codelldb" }, -- Debugging for Rust/C/C++/Zig
            { name = "cpptools" }, -- Debugging for Rust/C/C++
            { name = "lua-language-server" }, -- lua
            { name = "vue-language-server" },
            { name = "vtsls" }, -- typescript
            { name = "ty" }, -- python
            { name = "json-lsp" }, -- json
            { name = "yaml-language-server" }, -- yaml
            { name = "html-lsp" }, -- html
            { name = "css-lsp" }, -- css
            { name = "intelephense" }, -- php
            { name = "kotlin-lsp" }, -- kotlin
            { name = "rust-analyzer" }, -- rust
            { name = "clangd" }, -- C, C++
            { name = "taplo" }, -- toml
            { name = "sqlls" }, -- sql
            { name = "bash-language-server" }, -- bash
            { name = "dockerfile-language-server" }, -- docker
            { name = "docker-compose-language-service" }, -- docker compose
            { name = "terraform-ls" }, -- terraform
            { name = "graphql-language-service-cli" }, -- graphql
            { name = "buf" }, -- gRPC/Protobuf
            { name = "glsl_analyzer" }, -- webgl
            { name = "wgsl-analyzer" }, -- webgpu
            -- QML: use system qmlls6 (qt6-declarative), not Mason's nightly build
            -- Lean 4: `lake serve` comes from the mise-managed toolchain (Mason only has Lean 3)

            -- Formatting
            { name = "prettierd" }, -- Formatting for various common filetypes
            { name = "clang-format" }, -- Formatting C, C++

            -- Linting
            { name = "eslint-lsp" }, -- JS/TS linting
            { name = "ktlint" }, -- kotlin linting

            -- Hybrid
            { name = "ruff" }, -- Python linting and formatting
        }

        -- Nix: prefer system packages, and only use Mason for what's missing.
        -- nixd isn't in Mason's registry, so nil is the fallback LSP (built with cargo).
        if vim.fn.executable("nixd") == 0 then
            table.insert(ensure_installed, { name = "nil" })
        end
        if not has_system_nixfmt then
            table.insert(ensure_installed, { name = "nixfmt" })
        end

        -- Ensure packages are installed and up to date
        registry.refresh(function()
            for _, package_details in pairs(ensure_installed) do
                local package = registry.get_package(package_details.name)
                local current_version = package:get_installed_version()
                local install_version = package:get_latest_version()
                if package_details.version ~= nil then
                    install_version = package_details.version
                end
                local updated = current_version == install_version
                local installed = registry.is_installed(package_details.name)
                if not installed or not updated then
                    package:install({ version = install_version })
                end
            end
        end)
    end,
}
