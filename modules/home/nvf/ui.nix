{ ... }:

{
  programs.nvf.settings = {
    # ----------------------------------------------------
    # THEME & ICONS
    # ----------------------------------------------------
    vim.theme = {
      enable = true;
      name = "catppuccin";
      style = "mocha";
      transparent = true; 
    };
    vim.visuals.nvim-web-devicons.enable = true;

    # ----------------------------------------------------
    # MODERN UI COMPONENTS (Noice & Notify)
    # Replaces the standard cmdline with a sleek popup
    # ----------------------------------------------------
    vim.ui.noice.enable = true;
    vim.notify.nvim-notify.enable = true;

    # ----------------------------------------------------
    # STATUSLINE (Lualine)
    # ----------------------------------------------------
    vim.statusline.lualine = {
      enable = true;
      theme = "catppuccin";
      # Aesthetics: Separators for a "pill" look
      componentSeparator = { left = "|"; right = "|"; };
      sectionSeparator = { left = ""; right = ""; };
    };

    # ----------------------------------------------------
    # TABLINE (Bufferline)
    # ----------------------------------------------------
    vim.tabline.nvimBufferline = {
      enable = true;
      mappings = {
        cycleNext = "<Tab>";   
        cyclePrevious = "<S-Tab>"; 
      };
    };

    # ----------------------------------------------------
    # FILE TREE (Neo-tree) - Refined Sidebar
    # ----------------------------------------------------
    vim.filetree.neo-tree = {
      enable = true;
      setupOpts = {
        close_if_last_window = true; # Close nvim if only the tree is left
        window = {
          position = "left";
          width = 30; # Fixed comfortable width
        };
        filesystem = {
          follow_current_file = { enabled = true; }; # Scroll to the active file
          filtered_items = {
            visible = true; 
            hide_dotfiles = false;
            hide_gitignored = true;
          };
        };
        # Enhanced Git status symbols for the tree
        default_component_configs = {
          git_status = {
            symbols = {
              added = "✚";
              modified = "";
              deleted = "✖";
              renamed = "󰁕";
              untracked = "";
              ignored = "";
              unstaged = "󰄱";
              staged = "";
              conflict = "";
            };
          };
        };
      };
    };

    # ----------------------------------------------------
    # DASHBOARD & INDENT GUIDES
    # ----------------------------------------------------
    vim.dashboard.alpha.enable = true;
    
    # Visual indentation guides with scope highlighting
    vim.visuals.indent-blankline = {
      enable = true;
      setupOpts = {
        scope = { enabled = true; };
      };
    };
  };
}
