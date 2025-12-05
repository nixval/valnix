{ inputs, pkgs, ... }:

let
  dag = inputs.nvf.lib.nvim.dag;
in
{
  programs.nvf.settings = {
    vim.startPlugins = with pkgs.vimPlugins; [
      plenary-nvim
      mini-nvim
      telescope-nvim
      which-key-nvim
      nvim-dap-vscode-js
    ];

    vim.luaConfigRC = {
      myCustomSettings = dag.entryAfter [ "pluginConfigs" ] ''
        vim.g.my_global_setting = true
        require('telescope').setup{}
        require('which-key').setup{}
      '';
    };
  };
}
