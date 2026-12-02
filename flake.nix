{
  description = "Rayan's NixOS configs (desktop + laptop)";

  inputs = {
    nixpkgs.url = "nixpkgs/nixos-26.05";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    noctalia = {
      url = "github:noctalia-dev/noctalia";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    zen-browser = {
      url = "github:youwen5/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs@{ nixpkgs, home-manager, ... }:
    let
      # Build one machine. Everything shared lives in ./modules,
      # everything machine-specific lives in ./hosts/<hostname>.
      mkHost = { hostname, username ? "rayan", system ? "x86_64-linux" }:
        let
          args = { inherit inputs hostname username; };
        in
        nixpkgs.lib.nixosSystem {
          inherit system;
          specialArgs = args;
          modules = [
            ./modules/nixos
            ./hosts/${hostname}

            home-manager.nixosModules.home-manager
            {
              home-manager = {
                useGlobalPkgs = true;
                useUserPackages = true;
                backupFileExtension = "backup";
                extraSpecialArgs = args;
                users.${username} = import ./hosts/${hostname}/home.nix;
              };
            }
          ];
        };
    in
    {
      # The attribute name must match networking.hostName so that a plain
      # `sudo nixos-rebuild switch --flake .` picks the right machine.
      nixosConfigurations = {
        desktop = mkHost { hostname = "desktop"; };
        laptop = mkHost { hostname = "laptop"; };
      };
    };
}
