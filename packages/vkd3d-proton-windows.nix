{ pkgs, cross ? pkgs.pkgsCross.mingw-msvcrt-x86_64 }:
(cross.vkd3d-proton.override { wine = pkgs.wineWow64Packages.stable; }).overrideAttrs (old: {
  postPatch = (old.postPatch or "") + ''
    substituteInPlace meson.build \
      --replace-fail "vkd3d_extra_libs = [ threads_dep, lib_version, lib_pathcch ]" "vkd3d_extra_libs = [ lib_version, lib_pathcch ]"
  '';
  meta = (old.meta or { }) // { platforms = pkgs.lib.platforms.all; };
})
