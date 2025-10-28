{
  description = "Katenary - Convert docker and podman compose to a configurable Helm Chart";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
        katenary = pkgs.callPackage ./default.nix { };
      in
      {
        packages = {
          default = katenary;
          katenary = katenary;
        };

        apps.default = flake-utils.lib.mkApp {
          drv = katenary;
        };
      });
}