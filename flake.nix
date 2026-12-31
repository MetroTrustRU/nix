{
  description = "Minimal NixOS flake for Metro PC (NVMe, Hyprland, Kitty, Firefox)";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = { self, nixpkgs, home-manager, ... }: {
    nixosConfigurations."nixos-pc" = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      specialArgs = { inherit inputs; };
      modules = [
        ./configuration.nix
        home-manager.nixosModules.home-manager
        {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          home-manager.users.metro = import ./home.nix;
        }
      ];
    };

    homeConfigurations.metro = home-manager.lib.homeManagerConfiguration {
      inputs = inputs;
      inherit (nixpkgs) lib;
      system = "x86_64-linux";
      homeUsername = "metro";
      homeDirectory = "/home/metro";
      stateVersion = "0.0";
      pkgs = nixpkgs.legacyPackages.x86_64-linux;
      modules = [ ./home.nix ];
    };
  };
}
