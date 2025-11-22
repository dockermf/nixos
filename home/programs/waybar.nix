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
        #{
            #layer = "top";
            #position = "top";
            #height = 30;
            #output = [ "eDP-1" ];
            #modules-left = [ ];
            #modules-center = [ "sway/workspaces" ];
            #modules-right = [ "custom/battery" "network" "battery" "temperature" "clock" ];

            #custom.battery = {
                #format = "{icon} {capacity}%";
                #format-charging = "B {capacity}%";
                #format-icons = ["a" "b" "c" "d" "e" "f" "g" "l" "i" "k"];
                #tooltip-format = "Battery is at {capacity}%";
            #};
        #};
    };
}
