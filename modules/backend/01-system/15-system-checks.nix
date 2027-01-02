{ self, inputs, ... }:
{
  perSystem =
    { pkgs, ... }:
    let
      source = pkgs.lib.cleanSource ../../..;
      localFixture =
        self.nixosConfigurations.fixture or (import ../../../tests/fixture-system.nix {
          inherit self inputs;
          system = pkgs.stdenv.hostPlatform.system;
        });

      oskToggleTest = pkgs.writeShellScriptBin "test-ojuny-osk-toggle" (
        builtins.readFile ../../../scripts/ojuny-osk-toggle.sh
      );
    in
    {
      checks.hardware-profile =
        pkgs.runCommand "check-hardware-profile"
          {
            nativeBuildInputs = [ pkgs.python3 ];
          }
          ''
            python3 ${source}/tests/check-hardware-profile.py --root ${source}
            touch $out
          '';

      checks.btrfs-home =
        pkgs.runCommand "check-btrfs-home"
          {
            nativeBuildInputs = [ pkgs.python3 ];
          }
          ''
            python3 ${source}/tests/check-btrfs-home.py
            touch $out
          '';

      checks.graphics-defaults = import ../../../tests/check-graphics-defaults.nix {
        inherit pkgs;
        nixpkgs = inputs.nixpkgs;
      };

      checks.flake-upstream =
        let
          fixtureCfg = localFixture.config;
          emptyCfg = (localFixture.extendModules {
            modules = [
              { config.ojuny.flakeUpstream = pkgs.lib.mkForce ""; }
            ];
          }).config;
          templateUpstream = "https://github.com/ojuny-project/ojuny-template";
        in
        assert fixtureCfg.ojuny.flakeUpstream == templateUpstream;
        assert fixtureCfg.environment.etc ? "ojuny/flake-upstream";
        assert fixtureCfg.environment.etc."ojuny/flake-upstream".text == templateUpstream + "\n";
        assert !(emptyCfg.environment.etc ? "ojuny/flake-upstream");
        pkgs.runCommand "check-flake-upstream" { } "touch $out";

      checks.minimal-graphics =
        pkgs.runCommand "check-minimal-graphics"
          {
            nativeBuildInputs = [ pkgs.python3 ];
          }
          ''
            python3 ${source}/tests/check-minimal-graphics.py --root ${source}
            touch $out
          '';

      checks.bootorder =
        pkgs.runCommand "check-bootorder"
          {
            nativeBuildInputs = [
              pkgs.bash
              pkgs.coreutils
            ];
          }
          ''
            SCRIPT=${source}/modules/backend/01-system/bootorder.sh bash ${source}/tests/check-bootorder.sh
            touch $out
          '';

      checks.osk-toggle =
        pkgs.runCommand "check-osk-toggle"
          {
            nativeBuildInputs = [
              pkgs.bash
              pkgs.coreutils
              pkgs.gnugrep
            ];
          }
          ''
            bash ${
              builtins.path {
                path = ../../../tests/check-osk-toggle.sh;
                name = "check-osk-toggle.sh";
              }
            } ${oskToggleTest}/bin/test-ojuny-osk-toggle
            touch $out
          '';

      checks.zswap =
        let
          lib = pkgs.lib;
          fixture = localFixture.extendModules {
            modules = [
              {
                ojuny.kernel = inputs.nixpkgs.lib.mkOverride 49 "Derived Minimal (Experimental)";
                boot.zswap.enable = lib.mkForce true;
                boot.zswap.shrinkerEnabled = false;
                boot.zswap.maxPoolPercent = lib.mkForce 30;
                swapDevices = lib.mkForce [ { device = "/dev/sdz"; } ];
              }
            ];
          };
          cfg = fixture.config;
        in
        pkgs.runCommand "check-zswap" { } ''
          ${lib.optionalString (!cfg.boot.zswap.enable) (throw "boot.zswap.enable did not stay true")}
          ${lib.optionalString (cfg.boot.zswap.shrinkerEnabled) (
            throw "boot.zswap.shrinkerEnabled override did not apply"
          )}
          ${lib.optionalString (cfg.boot.zswap.maxPoolPercent != 30) (
            throw "boot.zswap.maxPoolPercent override did not apply"
          )}
          ${lib.optionalString (!(lib.elem "zswap" cfg.ojuny.derivedKernel.activeComponents)) (
            throw "the derived kernel does not provide zswap"
          )}
          touch $out
        '';

      checks.build-resources =
        let
          lib = pkgs.lib;
          synthetic = self.lib.build-resources {
            hardware = {
              cpu = [
                {
                  siblings = 16;
                  cores = 8;
                }
              ];
              memory = [
                {
                  resources = [
                    {
                      type = "phys_mem";
                      range = 34359738368;
                    }
                  ];
                }
              ];
            };
          };
          fallback = self.lib.build-resources null;
          malformed = self.lib.build-resources {
            hardware = {
              cpu = "invalid";
              memory = [ { resources = "invalid"; } ];
            };
          };
          expect = name: condition: lib.optionalString (!condition) (throw "check-build-resources: ${name}");
        in
        pkgs.runCommand "check-build-resources" { } ''
          ${expect "16-thread/32GiB threads" (synthetic.logicalThreads == 16)}
          ${expect "16-thread/32GiB memory" (synthetic.memoryMiB == 32768)}
          ${expect "16-thread/32GiB usable threads" (synthetic.usableThreads == 12)}
          ${expect "16-thread/32GiB build memory" (synthetic.buildMemoryMiB == 24576)}
          ${expect "16-thread/32GiB max jobs" (synthetic.maxJobs == 6)}
          ${expect "16-thread/32GiB cores" (synthetic.cores == 2)}
          ${expect "16-thread/32GiB memory high" (synthetic.memoryHighMiB == 19660)}
          ${expect "16-thread/32GiB memory max" (synthetic.memoryMaxMiB == 24576)}
          ${expect "16-thread/32GiB CPU quota" (synthetic.cpuQuotaPercent == 1200)}
          ${expect "fallback threads" (fallback.logicalThreads == 4)}
          ${expect "fallback memory" (fallback.memoryMiB == 8192)}
          ${expect "fallback max jobs" (fallback.maxJobs == 1)}
          ${expect "fallback cores" (fallback.cores == 3)}
          ${expect "fallback memory high" (fallback.memoryHighMiB == 3276)}
          ${expect "malformed fallback" (malformed.logicalThreads == 4 && malformed.memoryMiB == 8192)}
          touch $out
        '';

      checks.nix-build-resource-overrides =
        let
          lib = pkgs.lib;
          defaultCfg = localFixture.config;
          overrideFixture = localFixture.extendModules {
            modules = [
              {
                ojuny.nix.maxJobs = lib.mkForce "2";
                ojuny.nix.cores = lib.mkForce 2;
              }
            ];
          };
          cfg = overrideFixture.config;
          expect =
            name: condition:
            lib.optionalString (!condition) (throw "check-nix-build-resource-overrides: ${name}");
        in
        pkgs.runCommand "check-nix-build-resource-overrides" { } ''
          ${expect "default max jobs" (defaultCfg.nix.settings.max-jobs == 1)}
          ${expect "default cores" (defaultCfg.nix.settings.cores == 3)}
          ${expect "default memory high" (
            defaultCfg.systemd.services.nix-daemon.serviceConfig.MemoryHigh == "3276M"
          )}
          ${expect "default memory max" (
            defaultCfg.systemd.services.nix-daemon.serviceConfig.MemoryMax == "4096M"
          )}
          ${expect "default memory swap max" (
            defaultCfg.systemd.services.nix-daemon.serviceConfig.MemorySwapMax == "0"
          )}
          ${expect "default CPU quota" (
            defaultCfg.systemd.services.nix-daemon.serviceConfig.CPUQuota == "300%"
          )}
          ${expect "default OOMPolicy" (
            defaultCfg.systemd.services.nix-daemon.serviceConfig.OOMPolicy == "continue"
          )}
          ${expect "default OOMScoreAdjust" (
            defaultCfg.systemd.services.nix-daemon.serviceConfig.OOMScoreAdjust == 500
          )}
          ${expect "override max jobs" (cfg.nix.settings.max-jobs == 2)}
          ${expect "override cores" (cfg.nix.settings.cores == 2)}
          ${expect "override memory max" (cfg.systemd.services.nix-daemon.serviceConfig.MemoryMax == "4096M")}
          touch $out
        '';

      checks.projects-cache =
        let
          lib = pkgs.lib;
          fixture = localFixture.extendModules {
            modules = [
              {
                ojuny.patches = lib.mkForce true;
                ojuny.patch.development.enable = lib.mkForce true;
              }
            ];
          };
          projects = lib.findFirst (
            package: (package.name or "") == "projects"
          ) null fixture.config.environment.systemPackages;
        in
        if projects == null then
          throw "the development patch does not install the projects picker"
        else
          assert fixture.config.systemd.user.services ? ojuny-projects-cache;
          assert fixture.config.systemd.user.services ? ojuny-projects-watch;
          assert fixture.config.systemd.user.timers ? ojuny-projects-cache;
          pkgs.runCommand "check-projects-cache"
            {
              nativeBuildInputs = with pkgs; [
                bash
                coreutils
                findutils
                git
                gnugrep
              ];
            }
            ''
              export HOME=$TMPDIR XDG_CACHE_HOME=$TMPDIR/cache OJUNY_REPO_PATH=$TMPDIR/repos
              mkdir -p "$OJUNY_REPO_PATH/one"
              git init -q "$OJUNY_REPO_PATH/one"
              git -C "$OJUNY_REPO_PATH/one" -c user.email=check@example.invalid -c user.name=check commit -q --allow-empty -m init
              mkdir -p $TMPDIR/bin
              printf '#!/bin/sh\ninput=""\nwhile [ "$#" -gt 0 ]; do\n  case "$1" in\n    --input) input="$2"; shift 2 ;;\n    *) shift ;;\n  esac\ndone\nif [ -n "$input" ]; then\n  cat "$input" > "$DMS_MENU"\nelse\n  cat > "$DMS_MENU"\nfi\n' > $TMPDIR/bin/dms
              chmod +x $TMPDIR/bin/dms
              export DMS_MENU=$TMPDIR/menu
              export PATH=$TMPDIR/bin:$PATH
              ${projects}/bin/projects --refresh
              test -s "$XDG_CACHE_HOME/ojuny/projects.new"
              test ! -e "$XDG_CACHE_HOME/ojuny/projects"
              rm -rf "$OJUNY_REPO_PATH"
              ${projects}/bin/projects
              test -s "$XDG_CACHE_HOME/ojuny/projects"
              grep -q 'repos/one' $TMPDIR/menu
              touch $out
            '';

      checks.vscodium-desktop =
        let
          lib = pkgs.lib;
          fixture = localFixture.extendModules {
            modules = [
              {
                ojuny.patches = lib.mkForce true;
                ojuny.patch.development.enable = lib.mkForce true;
              }
            ];
          };
          vscodium = fixture.config.home-manager.users.user.programs.vscodium.package;
        in
        assert
          fixture.config.home-manager.users.user.programs.vscodium.profiles.nix.userSettings."terminal.integrated.defaultProfile.linux"
          == "zsh";
        pkgs.runCommand "check-vscodium-desktop"
          {
            nativeBuildInputs = with pkgs; [ gnugrep ];
          }
          ''
            test -x ${vscodium}/bin/codium
            test -f ${vscodium}/share/applications/codium.desktop
            grep -q 'Exec=${vscodium}/bin/codium' ${vscodium}/share/applications/codium.desktop
            touch $out
          '';

      checks.border-thickness =
        let
          lib = pkgs.lib;
          fixture = localFixture.extendModules {
            modules = [
              {
                ojuny.style.borderThickness = lib.mkForce 4;
              }
            ];
          };
          cfg = fixture.config;
        in
        pkgs.runCommand "check-border-thickness" { } ''
          ${lib.optionalString (cfg.ojuny.style.borderThickness != 4) (
            throw "ojuny.style.borderThickness override did not apply"
          )}
          ${lib.optionalString (cfg.desktop.ojuny.mango.global.border_px != 4) (
            throw "desktop.ojuny.mango.global.border_px did not follow the override"
          )}
          ${lib.optionalString (cfg.desktop.ojuny.dux.barConfigs.default.borderThickness != 4) (
            throw "desktop.ojuny.dux.barConfigs.default.borderThickness did not follow the override"
          )}
          ${lib.optionalString (cfg.desktop.ojuny.dux.dockConfigs.dock.borderThickness != 4) (
            throw "desktop.ojuny.dux.dockConfigs.dock.borderThickness did not follow the override"
          )}
          touch $out
        '';

      checks.mango-keywords =
        pkgs.runCommand "check-mango-keywords"
          {
            nativeBuildInputs = [
              pkgs.gnugrep
              pkgs.findutils
            ];
          }
          ''
            if grep -R --include='*.nix' --exclude='15-system-checks.nix' -n 'drag_tile_small' ${source}/modules ${inputs.ojuny-desktop.outPath}; then
              echo "drag_tile_small is no longer a mango keyword" >&2
              exit 1
            fi
            touch $out
          '';

      checks.derived-kernel =
        let
          lib = pkgs.lib;

          reportNames = [
            "report-laptop"
            "report-desktop"
            "report-amd-kvm"
            "report-virtio-vm"
            "report-sata-server"
          ];

          readReport =
            name: builtins.fromJSON (builtins.readFile (../../../tests/fixtures + "/${name}.json"));

          settings = {
            default = { };

            all-toggles = {
              ojuny.derivedKernel = {
                wifi = lib.mkForce true;
                usbNetworking = lib.mkForce true;
                webcam = lib.mkForce true;
                gamepad = lib.mkForce true;
                bluetooth = lib.mkForce true;
                printing = lib.mkForce true;
                luks = lib.mkForce true;
                networkFilesystems = lib.mkForce true;
                legacyHardware = lib.mkForce true;
                debugTracing = lib.mkForce true;
              };
              virtualisation.libvirtd.enable = lib.mkForce true;
              virtualisation.docker.enable = lib.mkForce true;
              boot.swraid.enable = lib.mkForce true;
              zramSwap.enable = lib.mkForce true;
              boot.zswap.enable = lib.mkForce true;
              services.printing.enable = lib.mkForce true;
              hardware.bluetooth.enable = lib.mkForce true;
              networking.wireless.enable = lib.mkForce true;
              services.nfs.server.enable = lib.mkForce true;
              services.samba.enable = lib.mkForce true;
              services.btrfs.autoScrub.enable = lib.mkForce true;
              environment.systemPackages = [ pkgs.bpftrace ];
            };

            services = {
              virtualisation.libvirtd.enable = lib.mkForce true;
              virtualisation.docker.enable = lib.mkForce true;
              services.printing.enable = lib.mkForce true;
              hardware.bluetooth.enable = lib.mkForce true;
              networking.wireless.enable = lib.mkForce true;
              services.nfs.server.enable = lib.mkForce true;
              services.samba.enable = lib.mkForce true;
              services.btrfs.autoScrub.enable = lib.mkForce true;
            };

            legacy = {
              ojuny.derivedKernel.legacyHardware = lib.mkForce true;
            };

            debug = {
              ojuny.derivedKernel.debugTracing = lib.mkForce true;
              environment.systemPackages = [ pkgs.bpftrace ];
            };
          };

          mkCase =
            reportName: settingName: setting:
            let
              fixture = localFixture.extendModules {
                modules = [
                  {
                    ojuny.kernel = inputs.nixpkgs.lib.mkOverride 49 "Derived Minimal (Experimental)";
                    hardware.facter.report = lib.mkForce (readReport reportName);
                  }
                  setting
                ];
              };
              cfg = fixture.config;
              payload = pkgs.writeText "derived-kernel-${reportName}-${settingName}.json" (
                builtins.toJSON {
                  coreSymbols = cfg.ojuny.derivedKernel.coreSymbols;
                  activeSymbols = cfg.ojuny.derivedKernel.activeSymbols;
                  moduleSymbols = cfg.ojuny.derivedKernel.moduleSymbols;
                  activeComponents = cfg.ojuny.derivedKernel.activeComponents;
                  reportDrivers = cfg.ojuny.derivedKernel.reportDrivers;
                  reportClasses = cfg.ojuny.derivedKernel.reportClasses;
                  moduleComponents = cfg.ojuny.derivedKernel.moduleComponents;
                  classComponents = cfg.ojuny.derivedKernel.classComponents;
                  initrdModules = cfg.boot.initrd.availableKernelModules ++ cfg.boot.initrd.kernelModules;
                  kernelModules = cfg.boot.kernelModules;
                }
              );
            in
            pkgs.runCommand "check-derived-kernel-${reportName}-${settingName}"
              {
                nativeBuildInputs = [ pkgs.python3 ];
              }
              ''
                python3 ${../../../tests/check-derived-kernel.py} \
                  --config ${cfg.boot.kernelPackages.kernel.configfile} \
                  --base-config ${pkgs.linux_7_3.configfile} \
                  --payload ${payload}
                touch $out
              '';

          cases = lib.concatMap (
            reportName:
            lib.mapAttrsToList (settingName: setting: mkCase reportName settingName setting) settings
          ) reportNames;
        in
        pkgs.runCommand "check-derived-kernel" { } ''
          ${lib.concatMapStringsSep "\n" (case: "echo ${case} >/dev/null") cases}
          touch $out
        '';
    };
}
