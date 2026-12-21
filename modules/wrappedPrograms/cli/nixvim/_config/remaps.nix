{
  keymaps = [
    # unmap space
    {
      mode = [
        "n"
        "v"
      ];
      key = "<Space>";
      action = "<Nop>";
      options.silent = true;
    }

    # Shifting code
    {
      mode = "x";
      key = ">";
      action = ">gv";
      options.desc = "Shift code right";
    }
    {
      mode = "x";
      key = "<";
      action = "<gv";
      options.desc = "Shift code right";
    }
    {
      mode = "v";
      key = "J";
      action = ":m '>+1<CR>gv=gv";
      options.desc = "Move selected lines down";
    }
    {
      mode = "v";
      key = "K";
      action = ":m '<-2<CR>gv=gv";
      options.desc = "Move selected lines up";
    }

    # Buffer remaps
    {
      mode = "n";
      key = "<M-h>";
      action = "<C-w>h";
    }
    {
      mode = "n";
      key = "<M-j>";
      action = "<C-w>j";
    }
    {
      mode = "n";
      key = "<M-k>";
      action = "<C-w>k";
    }
    {
      mode = "n";
      key = "<M-l>";
      action = "<C-w>l";
    }
    {
      mode = "t";
      key = "<M-o>";
      action = "<C-\\><C-n>";
      options.desc = "Leave term mode";
    }
    {
      mode = [
        "t"
        "n"
      ];
      key = "<M-q>";
      action = "<cmd>close<cr>";
    }
    {
      mode = "n";
      key = "<M-v>";
      action = "<cmd>vsplit<cr>";
    }
    {
      mode = "n";
      key = "<M-s>";
      action = "<cmd>split<cr>";
    }
    {
      mode = "n";
      key = "<M-t>";
      action = "<cmd>term<cr>";
    }

    # Other
    {
      mode = "n";
      key = "-";
      action = "<cmd>Oil<cr>";
      options.desc = "Open file explorer";
    }

    {
      mode = "n";
      key = "grd";
      action.__raw = "function() vim.lsp.buf.definition() end";
      options.desc = "Go to definition";
    }
    {
      mode = "n";
      key = "<M-b>";
      action = "<cmd>b# | bd#<cr>";
      options.desc = "Close current buffer";
    }
  ];
}
