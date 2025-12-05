{ pkgs, inputs, ... }:

let
  dag = inputs.nvf.lib.nvim.dag;
in
{
  programs.nvf.settings = {
    vim.debugger.nvim-dap.enable = true;
    vim.debugger.nvim-dap.ui.enable = true;
    vim.languages.go.dap.enable = true;

    vim.luaConfigRC.dapNodeSetup = dag.entryAfter [ "pluginConfigs" ] ''
      require("dap-vscode-js").setup({
        debugger_path = "${pkgs.vscode-js-debug}", 
        adapters = { 'pwa-node' }, 
      })
    '';
  };
}
