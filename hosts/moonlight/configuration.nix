# Edit this configuration file to define what should be installed on
# your system.  Help is available in the configuration.nix(5) man page
# and in the NixOS manual (accessible by running ‘nixos-help’).

{ lib, config, pkgs, ... }:

{
  imports =
    [ # Include the results of the hardware scan.
    ./hardware-configuration.nix
    ../../modules/packages.nix
    ../../modules/desktop.nix
    ../../modules/fonts.nix
    ../../modules/audio.nix
    ../../modules/burautics.nix
    ../../modules/gaming.nix
    ../../modules/social.nix
    ../../modules/utils.nix
    ../../modules/ctf.nix
    ../../modules/tailscale.nix
  ];

  nixpkgs.overlays = [
    (final: prev: {
      haskellPackages = prev.haskellPackages.override {
        overrides = hfinal: hprev: {
          language-docker = prev.haskell.lib.doJailbreak hprev.language-docker;
        };
      };
    })
  ];

  security = { 
    sudo = {
      enable = true;
      extraConfig = ''
        Defaults timestamp_timeout=0
      '';
    };  
    pam.services.greetd.enableGnomeKeyring = true;
  };

  virtualisation.docker.enable = true;


  # Bootloader.
  boot.loader.systemd-boot.enable = lib.mkForce false;
  boot.loader.efi.canTouchEfiVariables = true;

  boot.lanzaboote = {
    enable = true;
    pkiBundle = "/var/lib/sbctl";
  };

  boot.initrd.luks.devices."cryptroot".crypttabExtraOpts = [ "tpm2-device=auto" ];

  # networking.wireless.enable = true;  # Enables wireless support via wpa_supplicant.

  # Configure network proxy if necessary
  # networking.proxy.default = "http://user:password@proxy:port/";
  # networking.proxy.noProxy = "127.0.0.1,localhost,internal.domain";

  # Enable networking
  networking = {
    hostName = "moonlight";  
    networkmanager.enable = true;
    interfaces.enp42s0.wakeOnLan.enable = true;
    firewall.interfaces."tailscale0".allowedTCPPorts = [ 443 11434 22 ];
  };

  services.openssh = {
    enable = true;
    settings = {
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
    };
  };

  services = {
    xserver.xkb = {
      layout = "fr";
      variant = "us";
    };
    logind.settings.Login = {
      HandlePowerKey = "lock";
      HandlePowerKeyLongPress = "poweroff";
    };
    greetd = { 
      enable = true;
    };
    displayManager.regreet = {
        enable = true;
        font = {
          name = "JetBrainsMono Nerd Font";
          size = 16;
        };

        theme = {
          name = "catppuccin-mocha-mauve-standard";
          package = pkgs.catppuccin-gtk.override {
            accents = [ "mauve" ];
            size = "standard";
            tweaks = [ ];
            variant = "mocha";
          };
        };

        cursorTheme = {
          name = "Bibata-Modern-Classic";
          package = pkgs.bibata-cursors;
        };

        settings = {
      gnome.gnome-keyring.enable = true;    GTK = {
           application_prefer_dark_theme = true;
          };
        };
        extraCss = builtins.readFile ../../regreet/theme.css;
    };
    gnome.gnome-keyring.enable = true;
  };

  hardware.bluetooth.enable = true;
  
  services.ollama = {
    enable = true;
    package = pkgs.ollama-rocm;
    host = "0.0.0.0";
    loadModels = [ "qwen3-code:30b" "devstral:24b" "qwen3:14b" ];
    environmentVariables = {
      OLLAMA_MAX_LOADED_MODELS = "2";
      OLLAMA_FLASH_ATTENTION = "1";
      OLLAMA_KV_CACHE_TYPE = "q8_0";
      OLLAMA_KEEP_ALIVE = "30m";
      OLLAMA_CONTEXT_LENGTH = "8192";
    };
  };

  services.open-webui = {
    enable = true;
    host = "127.0.0.1";
    environment = {
      ENABLE_SIGNUP = "false";
      AIOHTTP_CLIENT_TIMEOUT = "600";
    };
  };

  services.caddy = {
    enable = true;
    package = pkgs.caddy.withPlugins {
      plugins = [ "github.com/caddy-dns/cloudflare@v0.2.4" ];
      hash = "sha256-QSiwKqKvSxhksWBF4/MlBOpyXba5xOQ2sRwA0R7399E=";
    };
    environmentFile = "/var/lib/caddy/cf.env";
    virtualHosts."ai.ashyantel.dev".extraConfig = ''
      tls {
        dns cloudflare {env.CF_API_TOKEN}
      }
      reverse_proxy 127.0.0.1:8080
    '';
  };

  programs = {
    hyprland = {
      enable = true;
      withUWSM = true;
    };
    fish.enable = true;
    starship.enable = true;
    dconf.enable = true;
    obs-studio = {
      enable = true;
      enableVirtualCamera = false;
      plugins = with pkgs.obs-studio-plugins; [
        obs-backgroundremoval
      ];
    };  
    nix-ld = {
      enable = true;
      libraries = with pkgs; [
        stdenv.cc.cc
        zlib
      ];
    };
  };
  
  
  
  xdg.portal = {
    enable = true;

    extraPortals = with pkgs; [
      xdg-desktop-portal-hyprland
      xdg-desktop-portal-gtk
    ];
    config = {
      hyprland = {
        default = [ "hyprland" "gtk" ];
        "org.freedesktop.impl.portal.FileChooser" = [ "gtk" ];
      };
    };
  };

  # wayland.windowManager.hyprland.systemd.enable = false;
  # Set your time zone.
  time.timeZone = "America/Toronto";

  # Select internationalisation properties.
  i18n.defaultLocale = "en_US.UTF-8";

  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_CA.UTF-8";
    LC_IDENTIFICATION = "en_CA.UTF-8";
    LC_MEASUREMENT = "en_CA.UTF-8";
    LC_MONETARY = "en_CA.UTF-8";
    LC_NAME = "en_CA.UTF-8";
    LC_NUMERIC = "en_CA.UTF-8";
    LC_PAPER = "en_CA.UTF-8";
    LC_TELEPHONE = "en_CA.UTF-8";
    LC_TIME = "en_CA.UTF-8";
  };

  # Configure console keymap
  console = { 
    keyMap = "us";
  };
  # Define a user account. Don't forget to set a password with ‘passwd’.
  users.users."ash" = {
    isNormalUser = true;
    description = "ash";
    extraGroups = [ "networkmanager" "wheel" "docker"];
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAILdzB14w5ygeAQpZ5z81ocObW6xw+e8SvBxzGwLHVq7o ash@sunshine"
    ];
    shell = pkgs.fish;
  };

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  # List packages installed in system profile. To search, run:
  # $ nix search wget
  environment = {
    etc."greetd/wallpaper.png".source = config.home-manager.users.ash.wallpaper;
    sessionVariables = {
      GDK_SCALE = "1";
      QT_SCALE_FACTOR = "1";
      GDK_DPI_SCALE = "1";
    };  
    systemPackages = with pkgs; [
      brightnessctl
      efibootmgr
    ];
  };

  # Some programs need SUID wrappers, can be configured further or are
  # started in user sessions.
  # programs.mtr.enable = true;
  # programs.gnupg.agent = {
  #   enable = true;
  #   enableSSHSupport = true;
  # };

  # List services that you want to enable:

  # Enable the OpenSSH daemon.
  # services.openssh.enable = true;

  # Open ports in the firewall.
  # networking.firewall.allowedTCPPorts = [ ... ];
  # networking.firewall.allowedUDPPorts = [ ... ];
  # Or disable the firewall altogether.
  # networking.firewall.enable = false;

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "26.05"; # Did you read the comment?

}
