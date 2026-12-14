{ inputs, pkgs }:
let
  system = pkgs.stdenv.hostPlatform.system;
  fexLib = inputs.nixpkgs-fexwrapped.lib;
  guestPkgs = inputs.nixpkgs.legacyPackages.x86_64-linux;
  wrap = name: guest:
    let
      rootfs = fexLib.autowrap.mkRootfs {
        inherit pkgs guestPkgs;
        name = "ojuny-template-fex-rootfs";
      };
    in
    fexLib.autowrap.mkPackage {
      inherit pkgs rootfs name guest;
      hostSystem = system;
      guestSystem = "x86_64-linux";
      backend = fexLib.fexBackendAarch64;
      source = "template";
      passthru = {
        inherit guest;
        unwrapped = guest;
      };
    };
  withOverride = guest: args: if args == { } then guest else guest.override args;
  select = repo: attr: args:
    let
      packages = repo.packages or { };
      selected = packages.${system} or { };
      x86Package = packages.x86_64-linux.${attr};
    in
    if selected ? ${attr} then
      withOverride selected.${attr} args
    else if system == "aarch64-linux" then
      wrap attr (withOverride x86Package args)
    else
      throw "ojuny-template: package ${attr} is not available for ${system}";
in
{
  mk = repo: attr: select repo attr { };
  mkOverride = repo: attr: args: select repo attr args;
}
