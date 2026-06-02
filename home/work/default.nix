{ config, lib, pkgs, userConfig, ... }:

{
  imports = [
    ./aws.nix
  ];

  home = {
    sessionVariables = {
    };
  };

  home.packages = [
    pkgs.claude-code
    pkgs.aws-vault
  ];
}
