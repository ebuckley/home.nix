{ config, lib, pkgs, ... }:

{
  brews.apps = {
    casks = [
      "1password"
      "jetbrains-toolbox"
      "postman"
      "shottr" # screenshot tool
      "slack"
      "ghostty"
    ];
    brews = [
      "gh" # GitHub CLI
      "gemini-cli"
    ];
  };


  brews.vscode = {
    enable = true;
    extensions = [
        "amazonwebservices.aws-toolkit-vscode"
        "arrterian.nix-env-selector"
        "bbenoist.Nix"
        "bierner.markdown-mermaid"
        "coolbear.systemd-unit-file"
        "donjayamanne.githistory"
        "eamodio.gitlens"
        "giltho.comby-vscode"
        "GitHub.copilot"
        "hashicorp.terraform"
        "jnoortheen.nix-ide"
        "JozefChmelar.compare"
        "kmoritak.vscode-mermaid-snippets"
        "ms-azuretools.vscode-docker"
        "ms-vscode-remote.remote-containers"
        "ms-vscode.makefile-tools"
        "PKief.material-icon-theme"
        "redhat.vscode-yaml"
        "vscode-icons-team.vscode-icons"
        "yzhang.markdown-all-in-one"
        "TheNuProjectContributors.vscode-nushell-lang"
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
