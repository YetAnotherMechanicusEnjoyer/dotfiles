return {
    {
        "mason-org/mason.nvim",
        opts = function(_, opts)
            opts.registries = opts.registries
                or { "github:mason-org/mason-registry" }
            table.insert(opts.registries, "github:Crashdummyy/mason-registry")
        end,
    },

    {
        "seblyng/roslyn.nvim",
        ft = "cs",
        opts = {
            filewatching = "roslyn",
        },
    },

    {
        "nvim-treesitter/nvim-treesitter",
        opts = function(_, opts)
            if type(opts.ensure_installed) == "table" then
                vim.list_extend(opts.ensure_installed, { "c_sharp" })
            end
        end,
    },
}
