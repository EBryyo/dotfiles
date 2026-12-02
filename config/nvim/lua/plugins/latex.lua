return {
  {
    "lervag/vimtex",
    lazy = false, -- important pour LaTeX
    ft = { "tex", "latex" },
    init = function()
      -- IMPORTANT: désactive les plugins LaTeX intégrés de Vim
      vim.g.vimtex_view_method = "zathura" -- ou skim / sumatraPDF selon OS
      vim.g.vimtex_compiler_method = "latexmk"

      vim.g.vimtex_quickfix_mode = 0
      vim.g.vimtex_syntax_enabled = 1

      -- optionnel: clean build files
      vim.g.vimtex_compiler_latexmk = {
        build_dir = "",
        callback = 1,
        continuous = 1,
        executable = "latexmk",
        options = {
          "-pdf",
          "-interaction=nonstopmode",
          "-synctex=1",
        },
      }
    end,
  },
}
