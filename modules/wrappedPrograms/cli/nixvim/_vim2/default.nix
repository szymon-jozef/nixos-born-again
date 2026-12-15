{pkgs, ...}: 
{
    extraPackages = with pkgs; [
        ripgrep
        fd
    ];

    colorschemes.catppuccin = {
        enable = true;
        autoLoad = true;
        settings.flavour = "mocha";
    };

    imports = [
        ./opts.nix
        ./plugins.nix
        ./lsp.nix
        ./remaps.nix
    ];

}
