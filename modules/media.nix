{ pkgs, lib, ... }:
let
  tlsCf = ''
    tls {
      dns cloudflare {env.CF_API_TOKEN}
    }
  '';
in
{
  services.qbittorrent = {
    enable = true;
    group = "media";
    webuiPort = 8080;
  };

  services.radarr = { enable = true; group = "media"; };
  services.sonarr = { enable = true; group = "media"; };
  services.lidarr = { enable = true; group = "media"; };  

  services.seerr.enable = true;
  services.prowlarr.enable = true;
  services.flaresolverr.enable = true;

  systemd.services = {
    qbittorrent.serviceConfig.UMask = lib.mkForce "0002";
    radarr.serviceConfig.UMask = lib.mkForce "0002";
    sonarr.serviceConfig.UMask = lib.mkForce "0002";
    lidarr.serviceConfig.UMask = lib.mkForce "0002";
  }; 
  services.jellyfin.enable = true;
  
  networking.firewall.interfaces."tailscale0".allowedTCPPorts = [ 80 443 ];
  
  services.caddy = {
    enable = true;
    package = pkgs.caddy.withPlugins {
      plugins = [ "github.com/caddy-dns/cloudflare@v0.2.4" ];
      hash = "sha256-QSiwKqKvSxhksWBF4/MlBOpyXba5xOQ2sRwA0R7399E=";
    };
    environmentFile = "/etc/caddy/cf.env";
    virtualHosts = {
      "jelly.ashyantel.dev".extraConfig = tlsCf + "reverse_proxy 127.0.0.1:8096";
      "qbit.ashyantel.dev".extraConfig = tlsCf + "reverse_proxy 127.0.0.1:8080";
      "radarr.ashyantel.dev".extraConfig = tlsCf + "reverse_proxy 127.0.0.1:7878";
      "sonarr.ashyantel.dev".extraConfig = tlsCf + "reverse_proxy 127.0.0.1:8989";
      "prowlarr.ashyantel.dev".extraConfig = tlsCf + "reverse_proxy 127.0.0.1:9696";
      "seerr.ashyantel.dev".extraConfig = tlsCf + "reverse_proxy 127.0.0.1:5055";
      "lidarr.ashyantel.dev".extraConfig = tlsCf + "reverse_proxy 127.0.0.1:8686";
    };
  };

  users.groups.media = { };
  users.users.jellyfin.extraGroups = [ "media" ];

  systemd.tmpfiles.rules = [
    "d /srv/media 2775 root media - -"
    "d /srv/media/movies 2775 root media - -"
    "d /srv/media/series 2775 root media - -"
    "d /srv/media/downloads 2775 root media - -"
    "d /srv/media/music 2775 root media - -"
    "d /var/lib/musicseerr/config 0755 root root - -"
    "d /var/lib/musicseerr/cache 0755 root root - -"
  ];
}
