{ pkgs, ...}:

{
  environment.systemPackages = with pkgs; [
    lazygit
    rust-analyzer
    jdk25
    (maven.override { jdk_headless = jdk25_headless; })
    gradle
    gnumake
  ];
}
