return {
  {
    'nvim-treesitter/nvim-treesitter',
    lazy = false,
    build = ':TSUpdate',
    config = function() 
      require'nvim-treesitter'.setup {
        -- Directory to install parsers and queries to (prepended to `runtimepath` to have priority)
        install_dir = vim.fn.stdpath('data') .. '/site'
      }
      require'nvim-treesitter'.install { 'python', 'toml', 'bash', 'gitignore', 'sql', 'tmux', 'yaml', 'zsh', 'markdown'}
    end 
  }
}
