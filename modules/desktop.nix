{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    hypridle
    hyprlock
    hyprshot
    hyprpicker
    mpvpaper
    kitty
    waybar
    rofi
    rofi-calc
    rofimoji
    rofi-nerdy
    rofi-power-menu
    mako
    pavucontrol
    bluetui
    firefox
    librewolf
    papirus-icon-theme
    adwaita-icon-theme
    adwaita-qt
    streamcontroller
    jq
  ];

  programs.gpu-screen-recorder.enable = true;

  hardware.graphics = {
    enable = true;
    extraPackages = with pkgs; [ intel-media-driver ];
  };
}
