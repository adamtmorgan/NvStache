---@brief
---
--- https://github.com/oxalica/nil
---
--- Nix language server available through Mason. Fallback for when `nixd` isn't installed.

---@type vim.lsp.Config
return {
    cmd = { "nil" },
    filetypes = { "nix" },
    root_markers = { "flake.nix", ".git" },
}
