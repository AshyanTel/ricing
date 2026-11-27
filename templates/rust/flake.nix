{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { nixpkgs, ...}:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
    in {
      devShells.${system}.default = pkgs.mkShell {
        packages = with pkgs;
        [
          cargo
          rustc
          rustfmt
          clippy
          rust-analyzer
          cargo-llvm-cov
          cargo-nextest
          cargo-watch
          cargo-audit
          cargo-deny
          cargo-machete
          cargo-outdated
          lldb
        ];
      };
    };
}
