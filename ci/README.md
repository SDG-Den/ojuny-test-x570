# ojuny-template CI targets

`ci/build` aggregates every derivation in `packages.<system>` plus every
`nixosConfigurations` system toplevel.
`ci/checks` runs the product checks plus the checks in
`tests/light-nix/default.nix`.
`ci/vmTests` runs the heavy tests in `tests/heavy-nix/lifecycle.nix`.

Every target flake exposes one job per system: `hydraJobs.<system>.full`.

## Systems

`x86_64-linux` only. The product flake declares
`systems = [ "x86_64-linux" ]`, both `nixosConfigurations` (the fixture and
`ojuny`) are created with `system = "x86_64-linux"`, and the boot and kernel
packages are x86_64 hardware-specific. An `aarch64-linux` target would have no
packages or systems to aggregate, so the target is explicitly x86-only.

`ci/vmTests` is x86_64-only for the same reason. aarch64 VM coverage waits
until the aarch64 builder is online; do not add an `aarch64-linux` job before
then.

## Run locally

Build the aggregate from inside the target directory:

```sh
cd ci/build
nix build .#hydraJobs.x86_64-linux.full
```

```sh
cd ci/checks
nix build .#hydraJobs.x86_64-linux.full
```

```sh
cd ci/vmTests
nix build .#hydraJobs.x86_64-linux.full
```

## Check the target shape without building

```sh
nix eval --option allow-import-from-derivation true --option pure-eval true \
  --option flake-registry "" --no-write-lock-file \
  "git+file://$PWD?dir=ci/build#hydraJobs" --apply builtins.attrNames
```

```sh
nix eval --option allow-import-from-derivation true --option pure-eval true \
  --option flake-registry "" --no-write-lock-file \
  "git+file://$PWD?dir=ci/checks#hydraJobs" --apply builtins.attrNames
```

```sh
nix eval --option allow-import-from-derivation true --option pure-eval true \
  --option flake-registry "" --no-write-lock-file \
  "git+file://$PWD?dir=ci/vmTests#hydraJobs" --apply builtins.attrNames
```

The result is `[ "x86_64-linux" ]` for every target.

## Lock file

`ci/<target>/flake.lock` is generated once with `nix flake lock` inside the
target directory. It locks `target` to `path:../..` with no `narHash`, `rev` or
`lastModified`, so a parent source change stays visible without a lock update.
Do not run `nix flake update` and do not edit the lock.
