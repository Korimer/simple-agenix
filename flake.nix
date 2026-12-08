{
  description = "Simplifies Agenix by offering a universal entrypoint and adjusted cli";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";
    agenix.url = "github:ryantm/agenix";
    flake-parts.url = "github:hercules-ci/flake-parts";
    systems.url = "github:nix-systems/default";
  };

  outputs = inputs@{flake-parts, systems, ...}: flake-parts.lib.mkFlake {inherit inputs;}
  {
    imports = [
      ./packages
      ./modules
    ];

    systems = import systems;
  };
}
