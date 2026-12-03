/* Headless dev box: a spare MacBook left plugged in and driven over SSH.

   Gets the full shared setup (dev tools, nix, home-manager, brew apps) plus:
   - Remote Login on, key-only
   - never sleeps, including with the lid closed
   - no unattended macOS updates (they reboot the machine)
   - mosh and a browser for headless/automation work
*/
{ lib, pkgs, inputs, user, hostname, ... }:
{
  networking = {
    hostName = hostname;
    computerName = hostname;
  };

  nix.settings = {
    max-jobs = "auto";
    cores = 0; # 0 = use every core
  };

  ### SSH
  services.openssh = {
    enable = true;
    extraConfig = ''
      PasswordAuthentication no
      KbdInteractiveAuthentication no
      PermitRootLogin no
      AllowUsers ${user.name}
    '';
  };

  # Public keys allowed to log in. Add one line per machine you connect from.
  users.users.${user.name}.openssh.authorizedKeys.keyFiles = [ ./authorized_keys ];

  environment.systemPackages = [
    pkgs.mosh # survives Wi-Fi drops and laptop sleep on the client side
  ];

  ### Stay awake
  power = {
    sleep = {
      computer = "never";
      display = 5;
      harddisk = "never";
    };
    restartAfterFreeze = true;
  };

  system.activationScripts.postActivation.text = ''
    # Keep running with the lid closed (no external display needed)
    /usr/bin/pmset -a disablesleep 1
    # Wake for network access, and boot back up when power returns
    /usr/bin/pmset -a womp 1
    /usr/bin/pmset -a autorestart 1
  '';

  ### Don't let macOS reboot it behind our back
  system.defaults.SoftwareUpdate.AutomaticallyInstallMacOSUpdates = false;

  ### Apps
  brews.apps.casks = [
    "google-chrome"
  ];

  # Nothing to click on: drop the daily-driver dock apps.
  system.defaults.dock.persistent-apps = lib.mkForce [ ];

  ### Rex
  # The CLI from Rex's flake, not the Mac app: this box has no screen. The
  # server starts on the first `rex` command. The laptop keeps the Rex app,
  # which ships its own CLI, so this stays devbox-only to avoid two versions.
  home-manager.users.${user.name} = {
    imports = [ inputs.rex.homeManagerModules.default ];

    programs.rex.enable = true; # rex + xterm-rex terminfo + ssh guard

    # The ssh guard lives in ~/.ssh/config, which home-manager only writes
    # with this on. Fine here: a fresh box has no hand-written ssh config.
    programs.ssh = {
      enable = true;
      enableDefaultConfig = false;
    };
  };
}
