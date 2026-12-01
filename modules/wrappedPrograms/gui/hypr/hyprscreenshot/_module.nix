{ inputs, ... }:
{
  pkgs,
  wlib,
  lib,
  config,
  ...
}:
{
  imports = [ wlib.modules.default ];

  options = {
    output-dir = lib.mkOption {
      type = lib.types.nullOr lib.types.str;
      default = null;
      description = "Output directory of screenshot. Set to null for hyprscreenshots default";
      example = "/home/john/Pictures/screenshots";
    };

    filename = lib.mkOption {
      type = lib.types.str;
      default = "%Y-%m-%d_%H-%M-%S";
      description = "The name of the screenshot in strftime format";
      example = "%Y-%m-%d_%H-%M-%S";
    };

    notify = lib.mkOption {
      type = lib.types.bool;
      default = false;
      description = "Send a notification about how screenshot went";
      example = true;
    };

    decorate = lib.mkOption {
      type = lib.types.nullOr lib.types.str;
      default = null;
      description = "Decorate the image. Sizes are in logical pixels";
      example = "round=12,shadow=12";
    };
  };

  config = {
    flags = {
      "--output-dir" = lib.mkIf (config.output-dir != null) config.output-dir;
      "--notify" = lib.mkIf (config.notify == true) true;
      "--decorate" = lib.mkIf (config.decorate != null) config.decorate;
      "--filename" = config.filename;
    };

    package = lib.mkDefault inputs.hyprscreenshot.packages.${pkgs.stdenv.hostPlatform.system}.default;
  };
}
