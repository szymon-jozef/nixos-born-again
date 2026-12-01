{ self, inputs, ... }:
{
  flake.wrappers.hyprscreenshot = {
    imports = [
      (import ./_module.nix { inherit inputs; })
    ];
    notify = true;
    filename = "%d-%m-%Y_%H:%m:%s";
  };

  flake.nixosModules.hyprscreenshot = { config, ... }: {
    imports = [ self.wrappers.hyprscreenshot.install ];

    wrappers.hyprscreenshot = {
      enable = true;
      output-dir = "~/${config.paths.screenshots}";
    };
  };
}
