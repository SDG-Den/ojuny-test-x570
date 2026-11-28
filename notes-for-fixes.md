- ojuny login splash works correctly except for 1 thing: the system service for login still starts during the rebuild (something that was fixed and then un-fixed), the reload also only happens once the user presses enter at the end of ojuny-rebuild, not when the nix rebuild finishes. reload happens correctly and is hidden by ojuny-login-splash > architecture has been resolved. 

- nsg now freezes on "validating package changes" when adding a package to installed applications (eg figlet). must use super+q to quit, click save on that, then re-start the application to get it to register. > found, needs fix
 
- NOM cache discovery + nix-cache-discovery - 127.0.0.1:5055 is shown when downloading from fallback cache, should show fallback cache URL (just like it shows local device when pulling from the local device) > note: pending verification, must wait until another rebuild after this fix is applied to the test device > verification failed, still shows 127.0.0.1


new observations:

- splash screen now doesnt work on startup at all. rebuild has not been checked due to later mentioned NSG issue.

- quake terminal: now gets centered correctly, but timing is either a bit early or a bit late, so it stutters.

- save and rebuild in NSG now results in zsh:1: read-only variable: status

`evaluation warning: 'system' has been renamed to/replaced by 'stdenv.hostPlatform.system'
error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'nixos-system-ojuny-26.11.20261121.2786a2a'
         whose name attribute is located at «github:nixos/nixpkgs/2786a2a72088ecf32aea5b3ec52099e6a7cff78f?narHash=sha256-f/VVvxf5RsQgWVhUtefoca5ktVg0DA2bnkMOcmSnozo%3D»/pkgs/stdenv/generic/make-derivation.nix:651:11

       … while evaluating attribute 'buildCommand' of derivation 'nixos-system-ojuny-26.11.20261121.2786a2a'
         at «github:nixos/nixpkgs/2786a2a72088ecf32aea5b3ec52099e6a7cff78f?narHash=sha256-f/VVvxf5RsQgWVhUtefoca5ktVg0DA2bnkMOcmSnozo%3D»/nixos/modules/system/activation/top-level.nix:64:7:
           63|       # We handle assertions here so that merely evaluating the name attribute (e.g. in `nix flake show`) doesn't trigger heavy instantiations.
           64|       buildCommand = lib.asserts.checkAssertWarn config.assertions config.warnings systemBuilder;
             |       ^
           65|

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: store path ('/nix/store/q237frz7k9gm29rwwxbjw7j1fqrr6zga-source') was hashed to avoid a full copy at first, but upon reading it again, the contents have changed ('/nix/store/2djnrs8y823b1aph0ll408vxqksi2b16-source'), so we can not proceed. Make sure files do not change during evaluation
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/home/den/repos/nix-flake#nixosConfigurations."ojuny".config.system.build.toplevel' --no-link' returned non-zero exit status 102.

happened once, trying sudo ojuny rebuild again worked


- NOM cache discovery is still showing 127.0.0.1:5055, fix shape for this was determined, unsure why not fixed.

