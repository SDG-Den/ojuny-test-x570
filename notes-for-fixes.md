
round 10:

- quake terminal: still does not move the window to the top of the screen when it is spawned, it literally just needs to use `mmsg dispatch movewin,$detected_x,10 client:$quake_client_id` where both detected_x and quake_client_id can be gotten from mmsg get all-clients (or mmsg get focusing-client with the client focused)


- wvkbd is fixed and works correctly now, more upgrades are being worked on.

- ojuny login splash works correctly except for 1 thing: the system service for login still starts during the rebuild (something that was fixed and then un-fixed), the reload also only happens once the user presses enter at the end of ojuny-rebuild, not when the nix rebuild finishes. reload happens correctly and is hidden by ojuny-login-splash > architecture has been resolved. 

- nsg now freezes on "validating package changes" when adding a package to installed applications (eg figlet). must use super+q to quit, click save on that, then re-start the application to get it to register. > found, needs fix


- copy from vscodium (wayland via ozone) to ghostty (wayland native) still does not work. > found: GDK_BACKEND=x11 in virt-manager patch.
 
- NOM cache discovery + nix-cache-discovery - 127.0.0.1:5055 is shown when downloading from fallback cache, should show fallback cache URL (just like it shows local device when pulling from the local device) > note: pending verification, must wait until another rebuild after this fix is applied to the test device > verification failed, still shows 127.0.0.1

- DMS does not update its theme when it is reloaded. 

- corsair RGB: the tags functionality should only show the active tags on the current focused monitor, not across all 3 monitors. 


