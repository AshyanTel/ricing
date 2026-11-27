{ pkgs, ...}:

{
  environment.systemPackages = with pkgs; [
    libreoffice
    obsidian
    onlyoffice-desktopeditors
    thunderbird
    proton-vpn-cli
    protonmail-bridge
  ];

  systemd.user.services.protonmail-bridge = {
    description = "Proton Mail Bridge";
    wantedBy = [ "default.target" ];
    after = [ "network.target" ];
    serviceConfig = {
      ExecStart = "${pkgs.protonmail-bridge}/bin/protonmail-bridge --noninteractive";
      Retart = "on-failure";
      RestartSec = 5;
    };
  };
}
