{
  description = "Static websites, one folder per site under sites/";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs?ref=nixos-unstable";

  outputs =
    { nixpkgs, ... }:
    let
      inherit (nixpkgs) lib;
      forAllSystems =
        f: lib.genAttrs lib.systems.flakeExposed (system: f nixpkgs.legacyPackages.${system});
    in
    {
      # Each site is a set of { webroot, serve }. They are in legacyPackages
      # because packages may not be nested.
      legacyPackages = forAllSystems (
        pkgs:
        let
          mkServe = pkgs.callPackage ./lib/serve.nix { };
          site = path: pkgs.callPackage path { inherit mkServe; };
        in
        {
          erowiki-net = site ./sites/erowiki-net;
          glop-tech = site ./sites/glop-tech;
        }
      );
    };
}
