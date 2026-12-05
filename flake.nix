{
  description = "AshNazg: One config to rule them all";

  inputs = {
    nixpkgs-stable = {
      url = "github:NixOs/nixpkgs/nixos-26.11";
    };

    nixpkgs-unstable = {
      url = "github:NixOs/nixpkgs/nixos-unstable";
    };

    # nix-minecraft = {
    #   url = "github:Infinidoge/nix-minecraft";
    # };

    nvf = {
      url = "github:notashelf/nvf";
      inputs.nixpkgs.follows = "nixpkgs-stable";
    };

    hjem = {
      url = "github:feel-co/hjem";
      inputs.nixpkgs.follows = "nixpkgs-stable";
    };
  };

  outputs =
    inputs@{
      self,
      nixpkgs-stable,
      nixpkgs-unstable,
      nvf,
      hjem,
      ...
    }:
    {
      # Rivendell, big home computer used for gaming, coding, studying, and much more
      nixosConfigurations.Rivendell = nixpkgs-stable.lib.nixosSystem {
        system = "x86_64-linux";

        specialArgs = {
          inherit inputs;
          pkgs-unstable = import nixpkgs-unstable {
            system = "x86_64-linux";
            config.allowUnfree = true;
          };
        };

        modules = [
          hjem.nixosModules.default

          ./hosts/Rivendell
        ];
      };

      # Erebor: Thinkpad laptop used for studying and coding
      nixosConfigurations.Erebor = nixpkgs-stable.lib.nixosSystem {
        system = "x86_64-linux";

        specialArgs = {
          inherit inputs;
          pkgs-unstable = import nixpkgs-unstable {
            system = "x86_64-linux";
            config.allowUnfree = true;
          };
        };

        modules = [
          hjem.nixosModules.default

          ./hosts/Erebor
        ];
      };

      # Udun: Thinkpad laptop work
      nixosConfigurations.Udun = nixpkgs-stable.lib.nixosSystem {
        system = "x86_64-linux";

        specialArgs = {
          inherit inputs;
          pkgs-unstable = import nixpkgs-unstable {
            system = "x86_64-linux";
            config.allowUnfree = true;
          };
        };

        modules = [
          hjem.nixosModules.default

          ./hosts/Udun
        ];
      };

      # nixosConfigurations.Acerer = nixpkgs.lib.nixosSystem {
      #   system = "x86_64-linux";
      #
      #   specialArgs = {inherit inputs;};
      #
      #   modules = [
      #     ./hosts/Acerer
      #     home-manager.nixosModules.home-manager
      #     {
      #       home-manager = {
      #         useGlobalPkgs = true;
      #         useUserPackages = true;
      #
      #         users.alex = {
      #           imports = [
      #             ./hosts/Acerer/alex_home.nix
      #           ];
      #         };
      #
      #         users.dimitar = {
      #           imports = [
      #             ./hosts/Acerer/dimitar_home.nix
      #           ];
      #         };
      #       };
      #     }
      #   ];
      # };
    };
}
