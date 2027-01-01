---@brief
---
--- https://github.com/nix-community/nixd
---
--- Nix language server, built on the Nix libraries. Not available in Mason, so it
--- must come from the system (`nixd` in nixpkgs). `nil_ls` is used when it's missing.

---@type vim.lsp.Config
return {
    cmd = { "nixd" },
    filetypes = { "nix" },
    root_markers = { "flake.nix", ".git" },
    settings = {
        nixd = {},
    },
    before_init = function(_, config)
        local root = config.root_dir
        if not root or not vim.uv.fs_stat(vim.fs.joinpath(root, "flake.nix")) then
            return -- nixd defaults to the options and packages from <nixpkgs>
        end

        -- Complete options from this machine's config in the flake, which includes its
        -- custom modules. Flakes without one use the stock NixOS options.
        config.settings.nixd.options = {
            nixos = {
                expr = string.format(
                    [[(builtins.getFlake "%s").nixosConfigurations."%s".options or (import <nixpkgs/nixos> { configuration = { }; }).options]],
                    root,
                    vim.uv.os_gethostname()
                ),
            },
        }
    end,
}
