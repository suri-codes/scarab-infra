{
  description = "scarab-infra development environment";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
        python = pkgs.python312.withPackages (ps: with ps; [
          packaging
        ]);
      in
      {
        devShells.default = pkgs.mkShell {
          packages = with pkgs; [
            python
            bashInteractive
            coreutils
            curl
            git
            openssh
            which
            docker-client
          ];

          shellHook = ''
            # `./sci --init` installs Miniconda into ~/miniconda3 (runs via nix-ld).
            if [ -d "$HOME/miniconda3/bin" ]; then
              export PATH="$PATH:$HOME/miniconda3/bin"
            fi
          '';
        };
      });
}
