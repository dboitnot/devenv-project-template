# devenv Project Template

This repository provides a Nix flakes-based development environment managed by [devenv](https://devenv.sh/).

## Getting started

1. Install [Nix](https://nixos.org/download.html) with flakes enabled.
2. Allow direnv to load the flake:
   ```sh
   direnv allow
   ```
3. Enter the shell manually with:
   ```sh
   nix develop
   ```

The environment includes:

- [just](https://github.com/casey/just)
- [nushell](https://www.nushell.sh/)

Run `just --list` to see helper tasks. Generate a `flake.lock` by running `nix flake update` once you have Nix installed.
