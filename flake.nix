{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    # to get back the exact versions of this 26.11 branch:
    # nixpkgs.url = "github:NixOS/nixpkgs/c8885d2a398f53541d10ffc942829889bb43c941";
    home-manager.url = "github:nix-community/home-manager/release-26.11";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = { self, nixpkgs, home-manager }:
    let
      pkgs = import nixpkgs {
        system = "x86_64-linux";
        overlays = [ (import ./overlays/tweaks.nix) ];
      };
    in {
      packages.x86_64-linux.tomate = pkgs.tomate;
      packages.x86_64-linux.my-blog = pkgs.callPackage ./packages/my-blog.nix { };

      nixosConfigurations.workshop = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        ./configuration.nix
        home-manager.nixosModules.home-manager
        { system.configurationRevision = self.rev or self.dirtyRev or null; }
      ];
      };
    };
}
