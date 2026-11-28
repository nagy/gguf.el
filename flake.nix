{
  description = "Major mode for viewing GGUF file metadata";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-parts.url = "github:hercules-ci/flake-parts";
    treefmt-nix = {
      url = "github:numtide/treefmt-nix";
      # One nixpkgs closure, no duplicates.
      inputs.nixpkgs.follows = "nixpkgs";
    };
    # The house Emacs package build, ERT run, lint gate and formatter.
    common.url = "github:nagy/common";
  };

  outputs =
    inputs@{
      flake-parts,
      treefmt-nix,
      common,
      ...
    }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      imports = [
        treefmt-nix.flakeModule
        common.flakeModules.treefmt
        common.flakeModules.emacs
      ];

      systems = [ "x86_64-linux" ];

      perSystem = _: {
        # Version, description, licence, homepage and maintainers come from the
        # header of gguf.el. No `;; NIX-EMACS-PROGRAM:' annotation: the package
        # shells out to the external `ggufmeta' binary, which stays outside the
        # store on purpose, so users install it or point `gguf-ggufmeta-program'
        # at it themselves.
        nagy.emacs = {
          enable = true;
          src = ./.;
          name = "gguf";
        };
      };
    };
}
