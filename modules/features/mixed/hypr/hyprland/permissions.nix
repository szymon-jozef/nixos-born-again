{
  flake.homeModules.hyprland =
    {
      inputs,
      pkgs,
      lib,
      osConfig,
      ...
    }:
    {
      wayland.windowManager.hyprland.settings = {

        permission = [
          {
            binary = lib.getExe pkgs.hyprlock;
            type = "screencopy";
            mode = "allow";
          }
          {
            binary = lib.getExe pkgs.grim;
            type = "screencopy";
            mode = "allow";
          }
          {
            binary = "${pkgs.xdg-desktop-portal-hyprland}/libexec/.xdg-desktop-portal-hyprland-wrapped";
            type = "screencopy";
            mode = "allow";
          }
          {
            binary = lib.getExe osConfig.wrappers.hyprscreenshot.wrapper;
            type = "screencopy";
            mode = "allow";
          }
        ];
      };
    };
}
