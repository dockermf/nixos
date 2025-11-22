{ config, pkgs, lib, ... }:

{
    programs.foot = {
        enable = true;
        server.enable = true;
        settings = {
            # More at https://codeberg.org/dnkl/foot/src/branch/master/foot.ini
            main = {
                font = "monospace:size=10";
                dpi-aware = "yes";
            };
        };
    };
}
