# @path: ~/projects/nixproj/derivations/unrpyc/flake.nix
# @author: redskaber
# @datetime: 2026-02-22
# @description: Production-ready flake for unrpyc
# @directory: https://nix.dev/manual/nix/2.33/command-ref/new-cli/nix3-flake.html


{
  description = "Nix Flake for Unrpyc - Ren'Py Script Decompiler";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
  };

  outputs = {
    self,
    nixpkgs,
  } @ inputs :
  let
    systems = [
      "x86_64-linux"
      "aarch64-linux"
      "x86_64-darwin"
      "aarch64-darwin"
    ];
    fn-forAllSystems = nixpkgs.lib.genAttrs systems;
    fn-allowUnfree = system:
      import nixpkgs {
        inherit system;
        config.allowunfree = true;
      };
    fn-importSystems = fn-forAllSystems(system:
      let pkgs = fn-allowUnfree system;
      in {
        default = import ./package.nix { inherit pkgs; };
        }
    );
  in
  {
    # nix build .#packages.x86_64-linux.default
    packages = fn-importSystems;
  };
}



