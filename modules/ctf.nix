{ pkgs, ...}:

{
  environment.systemPackages = with pkgs; [
    krita
    picocom
    nmap
  ];
}
