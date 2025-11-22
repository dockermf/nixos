{ config, pkgs, lib, ... }:

{
    services.hyprpaper = {
        enable = true;
        settings.text = builtins.readFile ./hyprpaper.conf;
    };
}
