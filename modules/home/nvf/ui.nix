{ ... }:

{
  programs.nvf.settings = {
    vim.theme = {
      enable = true;
      name = "catppuccin";
      style = "mocha";
      transparent = true;
    };
    vim.visuals.nvim-web-devicons.enable = true;
    vim.statusline.lualine = {
      enable = true;
      theme = "catppuccin";
    };
    vim.tabline.nvimBufferline = {
      enable = true;
      mappings = {
        cycleNext = "<Tab>";   
        cyclePrevious = "<S-Tab>"; 
      };
    };
    vim.filetree.neo-tree = {
      enable = true;
      setupOpts = {
        window.position = "left";
        filesystem.filtered_items.visible = true; 
      };
    };
    vim.dashboard.alpha.enable = true;
    vim.visuals.indent-blankline.enable = true;
    vim.notify.nvim-notify.enable = true;
    vim.visuals.cellular-automaton.enable = false; # Fun script, opsional
  };
}
