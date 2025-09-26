# Development helper tasks

default:
    @just --list

setup:
    @echo "1. Ensure Nix with flakes support is installed."
    @echo "2. Run 'direnv allow' to enable the development environment."

shell:
    @echo "Launching devenv shell"
    @nix develop
