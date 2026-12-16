let
  flakePath = "/etc/nixos";
in
{
  plugins = {
    lsp = {
      enable = true;
      servers = {
        lua_ls.enable = true;

        nixd = {
          enable = true;
          filetypes = [ "nix" ];
          settings = {
            formatting = {
              command = [ "nixfmt" ];
            };

            nixpkgs.expr = ''
              import (builtins.getFlake "${flakePath}").inputs.nixpkgs { }
            '';
            options = {
              nixos.expr = ''(builtins.getFlake ("/etc/nixos")).nixosConfigurations.paderewski.options'';
              home_manager.expr = ''(builtins.getFlake ("/etc/nixos")).nixosConfigurations.paderewski.options.home-manager.users.type.getSubOptions [ ]'';
              nixvim.expr = ''(builtins.getFlake "/etc/nixos").packages.x86_64-linux.nvim.options'';
            };
          };
        };

        rust_analyzer = {
          enable = true;
          installCargo = true;
          installRustc = true;
          installRustfmt = true;

        };

        clangd.enable = true;
        cmake.enable = true;
        pylsp.enable = true;

      };
    };

    blink-cmp = {
      enable = true;

      settings = {
        sources = {
          default = [
            "lsp"
            "path"
            "snippets"
            "buffer"
          ];
        };

        completion = {
          menu = {
            auto_show = false;
          };

          documentation = {
            auto_show = true;
            auto_show_delay_ms = 200;
          };
        };

        signature.enabled = true;
      };
    };
  };
}
