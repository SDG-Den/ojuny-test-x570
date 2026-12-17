{ self, ... }:
{
  flake.modules.nixos.system-nixsettings-resources =
    { config, lib, ... }:
    let
      facterPath = ../../facter.json;
      report =
        if builtins.pathExists facterPath then
          let
            parsed = builtins.tryEval (builtins.fromJSON (builtins.readFile facterPath));
          in
          if parsed.success then parsed.value else null
        else
          null;
      resources = self.lib.build-resources report;
    in
    {
      options.ojuny.nix = {
        maxJobs = lib.mkOption {
          type = lib.types.str;
          default = "auto";
          description = "Maximum concurrent build jobs: auto derives a CPU- and memory-bounded value from hardware; explicit positive integers override it.";
        };
        cores = lib.mkOption {
          type = lib.types.ints.unsigned;
          default = 0;
          description = "Cores per build job: 0 derives a value from usable hardware threads; explicit values override it.";
        };
      };

      config = {
        assertions = [
          {
            assertion =
              config.ojuny.nix.maxJobs == "auto" || builtins.match "[1-9][0-9]*" config.ojuny.nix.maxJobs != null;
            message = "ojuny.nix.maxJobs must be \"auto\" or a positive integer string";
          }
        ];

        nix.settings.max-jobs =
          if config.ojuny.nix.maxJobs == "auto" then
            resources.maxJobs
          else
            lib.toInt config.ojuny.nix.maxJobs;
        nix.settings.cores =
          if config.ojuny.nix.cores == 0 then resources.cores else config.ojuny.nix.cores;

        systemd.services.nix-daemon.serviceConfig = {
          MemoryHigh = "${toString resources.memoryHighMiB}M";
          MemoryMax = "${toString resources.memoryMaxMiB}M";
          MemorySwapMax = toString resources.memorySwapMax;
          CPUQuota = "${toString resources.cpuQuotaPercent}%";
          OOMPolicy = "continue";
          OOMScoreAdjust = 500;
        };
      };
    };
}
