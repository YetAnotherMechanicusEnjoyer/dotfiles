return {
    {
        "neovim/nvim-lspconfig",
        opts = {
            servers = {
                roslyn_ls = {
                    mason = false,
                    cmd = {
                        vim.fn.expand("~/.dotnet/tools/roslyn-language-server"),
                        "--stdio",
                        "--autoLoadProjects",
                    },
                },
            },
        },
    },
}
