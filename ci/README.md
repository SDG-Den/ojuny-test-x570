# ojuny-template CI targets

`ci/build` aggregates every derivation in `packages.<system>` plus every
`nixosConfigurations` system toplevel.
`ci/checks` runs the product checks plus the checks in
`tests/light-nix/default.nix`.
`ci/vmTests` runs the heavy tests in `tests/heavy-nix/lifecycle.nix`.

Every target flake exposes one job per system: `hydraJobs.<system>.full`.

## Systems

The product flake declares `systems = [ "x86_64-linux" "aarch64-linux" ]`.
Each CI target exposes both systems, and the test fixture is evaluated for the
target system. The aarch64 jobs use the available aarch64 builder.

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

The result is `[ "aarch64-linux" "x86_64-linux" ]` for every target.

## Lock file

`ci/<target>/flake.lock` is generated once with `nix flake lock` inside the
target directory. It locks `target` to `path:../..` with no `narHash`, `rev` or
`lastModified`, so a parent source change stays visible without a lock update.
Do not run `nix flake update` and do not edit the lock.
