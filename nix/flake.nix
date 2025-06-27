{
  description = "logseq/logseq";
  inputs = {
    flake-utils.url = "github:numtide/flake-utils";
    nixpkgs.url = "github:NixOS/nixpkgs/release-25.05";
  };
  outputs =
    { flake-utils, nixpkgs, ... }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs {
          inherit system;
        };
      in
      {
        devShells.default = pkgs.mkShell {
          nativeBuildInputs = with pkgs; [
            clojure

            nodejs
            yarn

            python314

            clojure-lsp
            typescript-language-server

            # For node-gyp
            pkg-config

            # For npm:canvas
            cairo.dev
            giflib
            libjpeg.dev
            librsvg.dev
            pango.dev

            # For npm:electron; match the version used by electron-rebuild
            electron_37-bin

            # For npm:forge
            zip
          ];
          shellHook = ''
            echo -n "electron "; electron --version
            echo -n "node "; node --version
            echo -n "yarn "; yarn --version
            echo -n "python "; python --version

            # We want to use the Nix-built one
            export ELECTRON_SKIP_BINARY_DOWNLOAD=1
            export ELECTRON_OVERRIDE_DIST_PATH="$(dirname $(which electron))"
          '';
        };
      }
    );
}
