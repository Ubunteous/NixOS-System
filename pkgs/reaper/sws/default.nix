{
  pkgs ? import <nixpkgs> { },
}:

{
  sws = pkgs.callPackage ./sws.nix { };
}
