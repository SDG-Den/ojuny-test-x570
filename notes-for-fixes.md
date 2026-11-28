

round 9:

- NOM cache discovery + nix-cache-discovery - 127.0.0.1:5055 is shown when downloading from fallback cache, should show fallback cache URL (just like it shows local device when pulling from the local device)
- ojuny-login-splash now does not end at all for boot. major regression, revert functionality to previous, simpler functionality: starts on login, mango has exec= line that runs --quit with a short delay conditional on DMS being available as checked by mmsg get all-layers. this guarantees that on mango reload, it will quit the splash x seconds later, while mango's initial load will be before DMS is active, so it will not trigger the splash kill. this is the exact method that was used initially, and they significantly more complex current system is a major regression and makes it impossible to troubleshoot.
- wvkbd no longer shows on-boot, but still has 0 actual functionality, making it effectively useless. 
- reload command being run by ojuny rebuild directly says DMS not found, result: failed because of it, rebuild did succeed, login splash did end now. also, reload command as configured in NSG needs to be run *by nsg*, not by ojuny rebuild, these are independent pieces of software and cannot have cross-reliance. we may just want to build the readiness check into ojuny-login-splash directly to avoid all of this complicated stuff. 
- quake terminal: still moves to middle of screen once opened at least once on a different monitor. likely fix: having the bind run a script that first detects state, then toggles the scratchpad, then sets the position of the terminal on enable. > this is a direct copy from round 8, as behaviour is unchanged.
- monitor toggle: now does absolutely nothing except for blink the screens, i'm *guessing* the config reload is turning everything back on. however, it doesn't push windows to other monitors anymore so i think we can remove the config reload 
- automount on boot: still does not work.
- copy from vscodium (xwayland) to ghostty (wayland native) still does not work.
- already noted to the dev agent: autoRotate in the display section uses "never"/"automatic" as two options in a dropdown, which correspond directly to on/off, and so it could be a switch with true/false under the hood. it's being changed. 



