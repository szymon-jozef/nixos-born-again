{
  flake.nixosModules.gaming =
    { pkgs, ... }:
    {
      programs = {
        steam = {
          enable = true;
          gamescopeSession.enable = true;
          protontricks.enable = true;
          extraCompatPackages = [
            pkgs.proton-ge-bin
          ];
        };

        gamemode = {
          enable = true;
        };

        java.enable = true;

        alvr = {
          enable = true;
          openFirewall = true;
        };

      };
      services.wivrn = {
        enable = true;
        openFirewall = true;
      };

      environment.systemPackages = with pkgs; [ epic-games-launcher ];
    };

  flake.homeModules.gaming =
    { pkgs, ... }:
    {
      home.packages = with pkgs; [
        steam
        mangohud
        prismlauncher
        heroic
        lutris
        #        rpcs3
        pcsx2
      ];
    };
}
