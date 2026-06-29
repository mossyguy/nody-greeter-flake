{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    utils.url = "github:numtide/flake-utils";
  };

  outputs = {
    nixpkgs,
    utils,
    ...
  }: utils.lib.eachDefaultSystem (system: (pkgs: rec {
    packages.nody-greeter = pkgs.callPackage ./package.nix {};
    packages.default = packages.nody-greeter;
  }) nixpkgs.legacyPackages.${system});
}
