/* Daily-driver MacBook Pro: settings that only make sense on this machine. */
{ ... }:
{
  nix.settings = {
    max-jobs = 12;
    # $ sysctl -n hw.ncpu
    cores = 12;
  };
}
