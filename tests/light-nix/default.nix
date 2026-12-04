{ ... }:
{
  imports = [
    ./flake.nix
    ./install.nix
    ./users.nix
    ./core.nix
    ./desktop.nix
    ./gui.nix
    ./apps.nix
    ./utility.nix
    ./system.nix
    ./patches.nix
    ./docs.nix
    ./existing.nix
  ];
}
