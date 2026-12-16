{
  plugins = {
    nvim-autopairs.enable = true;
    auto-session = {
      enable = true;
      settings = {
        suppressed_dirs = [
          "~/"
          "~/Kodowanie"
          "~/Pobrane"
          "~/Dokumenty"
        ];

        git_use_branch_name = true;
        purge_after_minutes = (60 * 24 * 7); # week
      };

    };
    gitsigns.enable = true;
    lsp-format.enable = true;
    mini-surround.enable = true;
    treesitter = {
      enable = true;
      settings = {
        highlight.enable = true;
        indent.enable = false;
      };
    };
    flash.enable = true;
    oil = {
      enable = true;
      settings.delete_to_trash.enable = true;
    };

    web-devicons.enable = true;
    lualine = {
      enable = true;

      settings.sections = {
        lualine_a = [
          "mode"
        ];
        lualine_b = [
          "branch"
          "diff"
        ];
        lualine_c = [
          "buffers"

        ];

        lualine_x = [

        ];
        lualine_y = [
          "diagnostics"
          "searchcount"
          "selectioncount"
        ];
        lualine_z = [
          "lsp_status"
          "location"
          "progress"
        ];
      };
    };
  };
}
