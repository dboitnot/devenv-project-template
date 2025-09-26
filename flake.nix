{
  description = "Autoproxy";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils, ... }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs {
          inherit system;
        };
      in
      {
        devShells.default = pkgs.mkShell {
          packages = with pkgs; [
            pre-commit
            just
            watchexec
            nushell

            # Make sure nix works within the shell
            nixStatic
          ];

/*
          shellHook = ''
            poetry env use $(which python3)
            poetry install
            . $(poetry env info -p)/bin/activate
          '';
*/
        };
      });
}
