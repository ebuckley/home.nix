# Exposes the herdr flake input as pkgs.herdr

self: super:
let
  inputs = super.inputs or {};
  system = super.system;
in {
  herdr = inputs.herdr.packages.${system}.default;
}
