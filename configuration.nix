{ config, lib, pkgs, ...
}:
# home-manager's sha256 sum
#sha256 = "0q3lv288xlzxczh6lc5lcw0zj9qskvjw3pzsrgvdh8rl8ibyq75s";
{
    imports = [
        # Include the results of the hardware scan.
        ./hardware-configuration.nix
    ];

    boot.loader = {
        # Use the systemd-boot EFI boot loader.
        systemd-boot.enable = false;
        efi.canTouchEfiVariables = true;
        efi.efiSysMountPoint = "/boot/EFI";

        grub = {
            enable = true;
            device = "/dev/nvme0n1";
            useOSProber = true;
            forceInstall = true;
            efiSupport = true;
            #theme = pkgs.nixos-grub2.theme;
            #extraEntries = "
            #    menuentry 'Windows 10' {
            #        insmod part_gpt
            #        insmod fat
            #        insmod chain
            #        set root='(hd0,gpt1)'
            #        chainloader /EFI/Microsoft/Boot/bootmgfw.efi
            #    }
            #";
        };
    };

    # Mirrors for faster build.
    nix.settings.substituters = [
        # Chinese
        "https://mirrors.tuna.tsinghua.edu.cn/nix-channels/store"
        "https://mirror.sjtu.edu.cn/nix-channels/store"
        "https://mirrors.bfsu.edu.cn/nix-channels/store"
        "https://mirrors.ustc.edu.cn/nix-channels/store"
        # European
        "https://cache.nixos.org"
    ];

    nix.extraOptions = "
        connect-timeout = 5
        stalled-download-timeout = 20

        http-connections = 30

        fallback = true
        log-lines = 100

        experimental-features = nix-command flakes
    ";

    networking.hostName = "nixos"; # Define your hostname.
    # Pick only one of the below networking options.
    # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.
    networking.networkmanager.enable = true;  # Easiest to use and most distros use this by default.

    # Set your time zone.
    # time.timeZone = "Europe/Amsterdam";

    # Configure network proxy if necessary
    # networking.proxy.default = "http://user:password@proxy:port/";
    # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

    # Select internationalisation properties.
    # i18n.defaultLocale = "en_US.UTF-8";
    # console = {
    #    font = "Lat2-Terminus16";
    #    keyMap = "us";
    #    useXkbConfig = true; # use xkb.options in tty.
    # };

    programs = {
        adb.enable = true;
        xwayland.enable = true;
        hyprland.enable = true;
        hyprlock.enable = true;
        firefox.enable = true;
    };

    services.displayManager = {
        defaultSession = "hyprland";
        sddm = {
            enable = true;
            wayland.enable = true;
        };
    };

    # Enable CUPS to print documents.
    services.printing.enable = false;

    # Enable sound.
    # services.pulseaudio.enable = true;
    # OR
    services.pipewire = {
        enable = true;
        pulse.enable = true;
    };

    # Enable touchpad support (enabled default in most desktopManager).
    services.libinput.enable = true;

    # Define a user account. Don't forget to set a password with ‘passwd’.
    users.users.regular = {
        isNormalUser = true;
        description = "regular user";
        extraGroups = [ "wheel" "adbusers" ]; # Enable ‘sudo’ for the user.
        shell = pkgs.bash;
        home = "/home/regular";
        openssh.authorizedKeys.keys = [
            "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIByE7d96uQAoX2e4yPGAoYibiuYzJ0KUS3f178+fQCYM u0_a293@localhost"
        ];
        # packages = with pkgs; [
        #   tree
        # ];
    };


  # List packages installed in system profile.
  # You can use https://search.nixos.org/ to find more packages (and options).
    environment.systemPackages = with pkgs; [
        v2raya
        file
        cargo
        os-prober
        git
        vim
        nekoray
        gcc
        home-manager
        foot
        rofi-wayland
        wl-clipboard
        grim slurp
        unzip
    ];

    environment.sessionVariables = {
        TERMINAL = "foot";
    };

    security.pam.services.hyprlock = {};

    # Some programs need SUID wrappers, can be configured further or are
    # started in user sessions.
    # programs.mtr.enable = true;
    # programs.gnupg.agent = {
    #   enable = true;
    #   enableSSHSupport = true;
    # };

    services.xray = {
        enable = true;
        settings = null;
        settingsFile = "/etc/xray/vless-reality.json";
    };

    systemd.services.xray = {
        serviceConfig = {
            LogsDirectory = "xray";
            LogsDirectoryMode = "0755";
        };
    };

    services.openssh = {
        enable = true;
        ports = [ 22 ];
        settings = {
            PasswordAuthentication = false;
            PubkeyAuthentication = true;
            AllowUsers = null;
            UseDns = true;
            X11Forwarding = false;
            PermitRootLogin = "no";
        };
    };

    networking.firewall = {
        enable = true;
        allowedTCPPorts = [
            22
            80
            443
            10808
            10809
        ];
        allowedUDPPorts = [
            22
            80
            443
            10808
            10809
        ];
    };

    # Copy the NixOS configuration file and link it from the resulting system
    # (/run/current-system/configuration.nix). This is useful in case you
    # accidentally delete configuration.nix.
    system.copySystemConfiguration = false;

    # This option defines the first version of NixOS you have installed on this particular machine,
    # and is used to maintain compatibility with application data (e.g. databases) created on older NixOS versions.
    #
    # Most users should NEVER change this value after the initial install, for any reason,
    # even if you've upgraded your system to a new NixOS release.
    #
    # This value does NOT affect the Nixpkgs version your packages and OS are pulled from,
    # so changing it will NOT upgrade your system - see https://nixos.org/manual/nixos/stable/#sec-upgrading for how
    # to actually do that.
    #
    # This value being lower than the current NixOS release does NOT mean your system is
    # out of date, out of support, or vulnerable.
    #
    # Do NOT change this value unless you have manually inspected all the changes it would make to your configuration,
    # and migrated your data accordingly.
    #
    # For more information, see `man configuration.nix` or https://nixos.org/manual/nixos/stable/options#opt-system.stateVersion .
    system.stateVersion = "25.05"; # Did you read the comment?
}
