{
  globals = {
    mapleader = " ";
    maplocalleader = "\\";
    autocomplete = true;
  };

  opts = {
    number = true;
    relativenumber = true;
    exrc = true;

    signcolumn = "yes";

    # highlight current line for cursor
    cursorline = false;

    # better colors
    termguicolors = true;

    wrap = false;
    shiftwidth = 4;
    tabstop = 4;
    expandtab = true;
    list = true;
    clipboard = "unnamed";
    spell = true;
    spelllang = [
      "pl"
      "en"
    ];

    completeopt = [
      "menuone"
      "noselect"
      "popup"
    ];

    undofile = true;

    # ignore case unless big letter is typed in
    ignorecase = true;
    smartcase = true;

    updatetime = 250;

    winborder = "rounded";

    # open new buffers on the right bellow side
    splitbelow = true;
    splitright = true;

    scrolloff = 8;
  };

  diagnostic.settings = {
    update_in_insert = false;
    severity_sort = true;

    virtual_lines = false;
    underline = false;

    virtual_text = {
      prefix = "●";
      spacing = 4;
      source = "if_many";
      current_line = true;
    };

    signs = {
      text = {
        "__rawKey__vim.diagnostic.severity.ERROR" = " ";
        "__rawKey__vim.diagnostic.severity.WARN" = " ";
        "__rawKey__vim.diagnostic.severity.INFO" = " ";
        "__rawKey__vim.diagnostic.severity.HINT" = "󰌵 ";
      };
    };

    float = {
      border = "rounded";
    };

    jump = {
      severity.__raw = "vim.diagnostic.severity.WARN";
    };
  };

  colorschemes.catppuccin = {
    enable = true;
    autoLoad = true;
    settings.flavour = "mocha";
  };

  autoGroups.YankHighlight.clear = true;
  autoCmd = [
    {
      event = "TextYankPost";
      group = "YankHighlight";
      callback.__raw = ''
        function()
          vim.highlight.on_yank({ higroup = "IncSearch", timeout = 200 })
        end
      '';
    }
  ];
}
