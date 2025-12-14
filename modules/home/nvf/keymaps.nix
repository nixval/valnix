{ ... }:

{
  programs.nvf.settings = {
    # ----------------------------------------------------
    # KEYMAPS
    # ----------------------------------------------------
    vim.keymaps = [
      # --- Telescope ---
      { mode = "n"; key = "<leader>ff"; action = "<cmd>Telescope find_files<cr>"; desc = "Find Files"; }
      { mode = "n"; key = "<leader>fg"; action = "<cmd>Telescope live_grep<cr>"; desc = "Live Grep"; }
      { mode = "n"; key = "<leader>fb"; action = "<cmd>Telescope buffers<cr>"; desc = "Find Buffers"; }
      
      # --- Neo-tree (Sidebar) ---
      # Force toggle on the left side
      { mode = "n"; key = "<leader>e"; action = "<cmd>Neotree toggle left<cr>"; desc = "Explorer"; }

      # --- Window Navigation (Ctrl + h/j/k/l) ---
      # Navigate splits like a window manager
      { mode = "n"; key = "<C-h>"; action = "<C-w>h"; desc = "Window Left"; }
      { mode = "n"; key = "<C-l>"; action = "<C-w>l"; desc = "Window Right"; }
      { mode = "n"; key = "<C-j>"; action = "<C-w>j"; desc = "Window Down"; }
      { mode = "n"; key = "<C-k>"; action = "<C-w>k"; desc = "Window Up"; }

      # --- Buffer Management ---
      # Close current buffer comfortably
      { mode = "n"; key = "<leader>x"; action = "<cmd>bdelete<cr>"; desc = "Close Buffer"; }
      
      # --- Terminal ---
      { mode = "n"; key = "<leader>tf"; action = "<cmd>ToggleTerm direction=float<cr>"; desc = "Float Term"; }
      { mode = "n"; key = "<leader>th"; action = "<cmd>ToggleTerm direction=horizontal<cr>"; desc = "Horizontal Term"; }
    ];

    # ----------------------------------------------------
    # AUTOCOMMANDS
    # ----------------------------------------------------
    vim.augroups = [ { name = "UserSetup"; } ];
    vim.autocmds = [
      {
        event = [ "FileType" ];
        pattern = [ "markdown" ];
        group = "UserSetup";
        desc = "Enable spellcheck for Markdown";
        command = "setlocal spell";
      }
      {
        event = [ "TextYankPost" ];
        pattern = [ "*" ];
        group = "UserSetup";
        desc = "Highlight on yank";
        command = "lua vim.highlight.on_yank({higroup = 'IncSearch', timeout = 300})";
      }
    ];
  };
}
