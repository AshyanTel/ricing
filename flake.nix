{
  description = "NixOS";
  
  inputs = { 
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    catppuccin.url = "github:catppuccin/nix";
    lanzaboote = {
      url = "github:nix-community/lanzaboote";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    hyprland-src = {
      url = "github:hyprwm/Hyprland";
      flake = false;
    };
    caelestia-shell = {
      url = "github:caelestia-dots/shell";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nix-index-database = {
      url = "github:nix-community/nix-index-database";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, home-manager, catppuccin, lanzaboote, ...}@inputs: {
    nixosConfigurations = {
      sunshine = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [ 
          ./hosts/sunshine/configuration.nix
          
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.extraSpecialArgs = { inherit inputs self; };

            home-manager.users.ash = {
              imports = [
                catppuccin.homeModules.catppuccin
                inputs.nix-index-database.homeModules.nix-index
                ./home
                ./home/utils
                ./home/desktop
              ];
            };
          }
        ];
      };
      
      moonlight = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [ 
          ./hosts/moonlight/configuration.nix
          lanzaboote.nixosModules.lanzaboote 
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.extraSpecialArgs = { inherit inputs self; };

            home-manager.users.ash = {
              imports = [
                catppuccin.homeModules.catppuccin
                inputs.nix-index-database.homeModules.nix-index
                ./home
                ./home/utils
                ./home/desktop.nix
              ];
            };
          }
        ];
      };

      starlight = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [
          ./hosts/starlight/configuration.nix
          
          home-manager.nixosModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.extraSpecialArgs = { inherit inputs self; };

            home-manager.users.ash = {
              imports = [
                catppuccin.homeModules.catppuccin
                inputs.nix-index-database.homeModules.nix-index
                ./home
                ./home/utils
              ];
            };
          }
        ];
      };
      starlight = nixpkgs.lib.nixosSystem {
        system = "x86_64-linux";
        modules = [ ./hosts/starlight/configuration.nix ];
      };
    };
    templates = {
      rust = {
        path = ./templates/rust;
        description = "rust minimal config with rustc, cargo.";
      };
      python = {
        path = ./templates/python;
        description = "Python minimal config with uv.";
      };
      c = {
        path = ./templates/c;
        description = "C minimal config with gcc, gnumake, gdb.";
      };
    };
  };
}
