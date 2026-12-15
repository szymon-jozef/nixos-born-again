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
  };
}
