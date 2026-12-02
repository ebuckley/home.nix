{ config, lib, pkgs, ... }:

{
  brews.apps = {
    casks = [
      "1password"
      "jetbrains-toolbox"
      "shottr" # screenshot tool
      "ghostty"
      "obsidian"
      "sonarqube-cli" # SonarQube CLI
    ];
    brews = [
      "gh" # GitHub CLI
      "circleci" # CircleCI CLI
    ];
  };


  brews.vscode = {
    enable = true;
    extensions = [
        "amazonwebservices.aws-toolkit-vscode"
        "arrterian.nix-env-selector"
        "bbenoist.Nix"
        "bierner.markdown-mermaid"
        "hashicorp.terraform"
        "jnoortheen.nix-ide"
        "JozefChmelar.compare"
        "kmoritak.vscode-mermaid-snippets"
        "PKief.material-icon-theme"
        "redhat.vscode-yaml"
        "vscode-icons-team.vscode-icons"
        "yzhang.markdown-all-in-one"
    ];
  };

  brews.rancher = {
    enable = false;
    hostResolver = false;
  };

  # Add other shared app configurations here as needed
  # brews.someOtherApp = {
  #   enable = true;
  #   someOption = "value";
  # };
}
