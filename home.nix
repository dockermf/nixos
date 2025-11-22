{
    config,
    pkgs,
    lib,
    ...
}:
let
    nightlight-config = builtins.readFile ./home/night-light.conf;
in
{
    imports = [
        ./home/services/hyprland.nix
        ./home/services/hyprpaper.nix
        ./home/programs/hyprlock.nix
        ./home/programs/waybar.nix
        ./home/programs/foot.nix
    ];

    systemd.user.targets.hyprland-session.Unit.Wants = [
        "xdg-desktop-autostart.target"
    ];

    xdg.configFile."hypr/shaders/night.glsl".text = nightlight-config;

    home = {
        username = "regular";
        homeDirectory = "/home/regular";
        stateVersion = "25.05";
        sessionVariables = {
            XDG_SESSION_TYPE = "wayland";
            XDG_SESSION_DESKTOP = "Hyprland";
            XDG_CURRENT_DESKTOP = "Hyprland";
        };
        packages = with pkgs; [
            wayland
            cargo
            neovim
            hyprland
            hyprpaper
            hyprlock
            proxychains
            nmap
        ];
    };
}
