{ config, lib, pkgs, userConfig, ... }:

let

  modules = import ../../lib/modules.nix {inherit lib;};
in
{
  imports = [
    ./aws.nix
  ] ++ (modules.importAllModules ./modules);

  home = {
    sessionVariables = {
    };
  };

  home.packages = [
    pkgs.claude-code
  ];
}
