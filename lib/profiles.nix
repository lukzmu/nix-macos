{lib}: layer: profiles:
map (p: ../profiles/${p}/${layer}.nix) (
  lib.filter (p:
    assert lib.assertMsg (builtins.pathExists ../profiles/${p}) "unknown profile '${p}': no directory profiles/${p}";
      builtins.pathExists ../profiles/${p}/${layer}.nix)
  profiles
)
