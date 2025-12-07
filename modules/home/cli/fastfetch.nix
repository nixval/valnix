{ pkgs, ... }:

{
  programs.fastfetch = {
    enable = true;
    
    # We use settings to map the JSON structure directly to Nix attributes.
    settings = {
      "$schema" = "https://github.com/fastfetch-cli/fastfetch/raw/dev/doc/json_schema.json";
      
      logo = {
        type = "small";
        padding = {
          top = 2;
          left = 2;
        };
      };

      display = {
        separator = " ";
        color = {
          separator = "white";
        };
        key = {
          type = "string";
        };
      };

      modules = [
        # --- Header ---
        {
          type = "custom";
          format = "╭───────────────────────────────────────╮";
          keyColor = "blue";
        }

        # --- Software Group ---
        {
          type = "custom";
          # ANSI escape codes are used here for bold text
          format = "│ \u001b[1m SOFTWARE\u001b[0m";
          keyColor = "blue";
        }
        {
          type = "os";
          key = "│ ├─ ";
          keyColor = "blue";
          format = "{3} {12}";
        }
        {
          type = "kernel";
          key = "│ ├─ ";
          keyColor = "blue";
          format = "{2}";
        }
        {
          type = "wm";
          key = "│ ├─ ";
          keyColor = "blue";
          format = "{1}";
        }
        {
          type = "shell";
          key = "│ ╰─ ";
          keyColor = "blue";
          format = "{1} {4}";
        }

        # --- Divider ---
        {
          type = "custom";
          format = "├───────────────────────────────────────┤";
          keyColor = "blue";
        }

        # --- Hardware Group ---
        {
          type = "custom";
          format = "│ \u001b[1m󰍹 HARDWARE\u001b[0m";
          keyColor = "blue";
        }
        {
          type = "cpu";
          key = "│ ├─ ";
          keyColor = "green";
          format = "{1}";
        }
        {
          type = "gpu";
          key = "│ ├─ 󰾲";
          keyColor = "green";
          format = "{2}";
        }
        {
          type = "display";
          key = "│ ├─ 󰍹";
          keyColor = "green";
          format = "{1}x{2} @ {3}Hz";
        }
        {
          type = "memory";
          key = "│ ├─ ";
          keyColor = "yellow";
          format = "{1} / {2}";
        }
        {
          type = "battery";
          key = "│ ╰─ ";
          keyColor = "red";
          format = "{4}";
        }

        # --- Divider ---
        {
          type = "custom";
          format = "├───────────────────────────────────────┤";
          keyColor = "blue";
        }

        # --- Media Group ---
        {
          type = "media";
          key = "│ ├─ 󰝚";
          keyColor = "magenta";
          format = "{1} - {2}";
        }
        {
          type = "player";
          key = "│ ╰─ 󰥠";
          keyColor = "magenta";
          format = "{1}";
        }

        # --- Footer ---
        {
          type = "custom";
          format = "╰───────────────────────────────────────╯";
          keyColor = "blue";
        }

        # --- Colors ---
        {
          type = "colors";
          symbol = "circle";
          padding = {
            left = 2;
          };
        }
      ];
    };
  };
}
