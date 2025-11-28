{ config, pkgs, lib, ... }:
let 
    mainBar_config = builtins.readFile ./waybar-conf.json;
in
{
    programs.waybar = {
        enable = true;
        style = null;
        systemd = {
            enable = true;
        };
        settings.mainBar = builtins.fromJSON mainBar_config;
    };
}
