{ pkgs, ... }:

{
  imports  = [ ./hardware-configuration.nix ];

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
  
  users.users.ash = {
    isNormalUser = true;
    uid = 1000;
    extraGroups = [ "networkmanager" "wheel" ];
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIDa+lOtLbipqpZNVGnaY1SsnpJwIkYQ4E+ZmjMWYAay2 ash@sunshine"
    ];
  };

  services.openssh = {
    enable = true;
    settings = {
      PermitRootLogin = "no";
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
    };
  };
  
  security.sudo.wheelNeedsPassword = true;

  environment.systemPackages = with pkgs; [ git vim ];

  system.stateVersion = "26.05";

}
