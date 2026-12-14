---@brief
---
--- https://github.com/leanprover/lean4
---
--- Lean 4 language server, built into the Lean toolchain and started through Lake.
--- Mason only packages the old Lean 3 server, so the toolchain comes from mise
--- (`lean` in the global mise config in dotfiles).

---@type vim.lsp.Config
return {
    cmd = { "lake", "serve", "--" },
    filetypes = { "lean" },
    root_markers = { "lakefile.lean", "lakefile.toml", "lean-toolchain", ".git" },
}
