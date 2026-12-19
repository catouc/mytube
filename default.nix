let
  sources = import ./.tack;
  nixpkgs = sources.nixpkgs;
  pkgs = import nixpkgs { config = {}; overlays = []; };
in
{
  mytube = pkgs.callPackage ./mytube.nix { };
}
