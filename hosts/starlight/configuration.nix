{ pkgs, config, ... }:

{
  imports  = [ 
    ./hardware-configuration.nix
    ../../modules/tailscale.nix
  ];

  boot.loader.grub = {
    enable = true;
    device = "/dev/sda";
    fsIdentifier = "provided";
  };

  fileSystems = {
    "/".options = [ "compress=zstd" "noatime" ];
    "/home".options = [ "compress=zstd" "noatime" ];
    "/nix".options = [ "compress=zstd" "noatime" ]; 
  };
  
  networking = {
    hostName = "starlight";
    networkmanager.enable = true;
  };

  time.timeZone = "America/Toronto";
  i18n.defaultLocale = "en_US.UTF-8";
  
  nixpkgs.config.allowUnfree = true;

  nix.settings = {
    max-jobs = 1;
    cores = 2;
  };

  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.graphics.enable = true;
  hardware.nvidia = {
    open = false;
    modesetting.enable = true;
    package = config.boot.kernelPackages.nvidiaPackages.stable;
  };

  services.ollama = {
    enable = true;
    package = pkgs.ollama-cuda;
    host = "127.0.0.1";
    loadModels = [ "qwen2.5-coder" ];
  };

  services.open-webui.enable = true;

  users.users.ash = {
    isNormalUser = true;
    uid = 1000;
    extraGroups = [ "networkmanager" "wheel" ];
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIDa+lOtLbipqpZNVGnaY1SsnpJwIkYQ4E+ZmjMWYAay2 ash@sunshine"
    ];
    shell = pkgs.fish;
  };

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  services.openssh = {
    enable = true;
    ports = [ 2223 ];
    openFirewall = true;
    settings = {
      PermitRootLogin = "no";
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
    };
  };
  
  security.sudo.wheelNeedsPassword = false;

  programs.fish.enable = true;

  environment.systemPackages = with pkgs; [ kitty ];

  system.stateVersion = "26.05";

  virtualisation.docker.enable = true;
  virtualisation.oci-containers.backend = "docker";
  systemd.services.create-forgejo-network = {
    wantedBy = [ "multi-user.target" ];
    before = [ "docker-forgejo_db.service" "docker-forgejo.service" ];
    serviceConfig.Type = "oneshot";
    script = ''
      ${pkgs.docker}/bin/docker network inspect forgejo > /dev/null 2>&1 || \
        ${pkgs.docker}/bin/docker network create forgejo
    '';
  };

  virtualisation.oci-containers.containers.forgejo_db = {
    image = "postgres:17.5-alpine";
    volumes = [ "/home/ash/forgejo/postgres:/var/lib/postgresql/data" ];
    environmentFiles = [ "/home/ash/forgejo/db.env" ];
    extraOptions = [ "--network=forgejo" "--network-alias=db" ];
  };

  virtualisation.oci-containers.containers.forgejo = {
    image = "codeberg.org/forgejo/forgejo:17";
    dependsOn = [ "forgejo_db" ];
    volumes = [ "/home/ash/forgejo/forgejo:/data" ];
    ports = [ "3000:3000" "222:22" ];
    environment = {
      USER_UID = "1000";
      USER_GID = "1000";
      TZ = "America/Toronto";
      FORGEJO__database__DB_TYPE = "postgres";
      FORGEJO__database__HOST = "db:5432";
    };
    environmentFiles = [ "/home/ash/forgejo/forgejo.env" ];
    extraOptions = [ "--network=forgejo" ];
  };

  systemd.services.yamato-build = {
    wantedBy = [ "multi-user.target" ];
    after = [ "docker.service" ];
    requires = [ "docker.service" ];
    before = [ "docker-yamato.service" ];
    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
    };
    script = ''
      ${pkgs.docker}/bin/docker build -t yamato:latest /home/ash/yamato
    '';
  };

  systemd.services.docker-yamato = {
    after = [ "yamato-build.service" ];
    requires = [ "yamato-build.service" ];
  };

  virtualisation.oci-containers.containers.yamato = {
    image = "yamato:latest";
    volumes = [ "/home/ash/yamato/users.json:/app/users.json:ro" ];
    environmentFiles = [ "/home/ash/yamato/.env" ];
  };

  networking.firewall.allowedTCPPorts = [ 3000 222 ];
}
