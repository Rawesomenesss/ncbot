{
  description = "Discord Bot Development Environment";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs {
          inherit system;
        };
      in {
        devShells.default = pkgs.mkShell {
          packages = with pkgs; [
            python312
            python312Packages.pip
            python312Packages.discordpy
            python312Packages.python-dotenv
            git
          ];

          shellHook = ''
            echo "Discord Bot Development Environment"
            echo "Python: $(python --version)"
          '';
        };
      });
}
