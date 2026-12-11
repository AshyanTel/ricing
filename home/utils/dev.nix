{ pkgs, ... }:
{
  home.packages = with pkgs; [
    gcc
    nodejs
    rustc
    rustup
    deno
    tree-sitter
    jdk25
    (maven.override { jdk_headless = jdk25_headless; })
    gradle
    
    gnumake
    shellcheck
    fd
    just
    hyperfine
    yq-go
    dust
    tealdeer
    ripgrep
    procs
    xh
    tokei
    difftastic
    glab
    forgejo-cli

    lazydocker
    dive
    hadolint

    (python3.withPackages (ps: with ps; [
      jupyter-client
      ipykernel
      jupytext
      matplotlib
      numpy
      scipy
      scikit-image
      imageio
    ]))
  ];
}
