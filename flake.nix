{
  description = "Home-manager darwin config";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";
    
    nix-darwin.url = "github:LnL7/nix-darwin/master";
    nix-darwin.inputs.nixpkgs.follows = "nixpkgs";
    
    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";

    devenv.url = "github:cachix/devenv/v1.8";
    devenv.inputs.nixpkgs.follows = "nixpkgs";

    # Pinned to a tagged release; deliberately does NOT follow nixpkgs so we
    # build exactly what upstream tested (and can hit their binary cache).
    herdr.url = "github:herdrdev/herdr/v0.8.0";

    # Rex CLI + server, prebuilt. Preview channel, same as the Rex app on the
    # laptop. flake.lock pins the exact release; `nix flake update rex` moves it.
    rex.url = "https://pkgs.superlogical.com/rex/nix/preview.tar.gz";
    rex.inputs.nixpkgs.follows = "nixpkgs";
  };

  outputs = inputs@{ self, nix-darwin, home-manager, nixpkgs, devenv, ... }:
  let
    # Import modules lib for overlay discovery
    modules = import ./lib/modules.nix { lib = nixpkgs.lib; };

    # Create a special overlay that adds flake inputs to pkgs
    inputsOverlay = final: prev: {
      inputs = inputs;
    };
    
    # Auto-discover all overlays from the overlays directory
    overlays = [ inputsOverlay ] ++ (modules.discoverOverlays ./overlays);
    
    # User configuration - define your user details here
    user = {
      name        = "ersinbuckley";
      fullName    = "Ersin Buckley";
      email       = "ersin@madecurious";  # Replace with your actual email
      home        = "/Users/ersinbuckley";
      shell       = "zsh";
      
      # Git-specific configurations
      githubUser  = "ebuckley";
      gitWorkspaces = {
        "src/mws" = {
          user = {
            email = "ersin@madecurious.com";
            name = "Ersin Buckley";
          };
          core = { autocrlf = "input"; excludesFile = "~/.config/git/ignore-mws"; };
        };
        # Add more workspaces here as needed
        # "src/personal" = {
        #   user = {
        #     email = "alexey.raga@gmail.com";
        #     name = "Alexey Raga";
        #   };
        # };
      };
    };

    # One entry per machine. The name must match the machine's hostname for a
    # plain `darwin-rebuild switch --flake .`; otherwise pass `--flake .#<name>`.
    hosts = {
      # Daily driver
      "Ersins-MacBook-Pro" = { module = ./hosts/macbook-pro.nix; };

      # Spare MacBook, headless, used over SSH
      "ersins-devbox" = { module = ./hosts/devbox; };
    };

    mkHost = hostname: { module, system ? "aarch64-darwin" }:
      nix-darwin.lib.darwinSystem {
        pkgs = import nixpkgs {
          inherit system overlays;
          config.allowUnfree = true;
        };
        specialArgs = { inherit inputs user hostname; };

        modules = [
          ./darwin-configuration.nix
          module
          home-manager.darwinModules.home-manager
          {
            home-manager.useGlobalPkgs = true;
            home-manager.useUserPackages = true;
            home-manager.backupFileExtension = "backup";
            home-manager.users.${user.name} = ./home;
            home-manager.extraSpecialArgs = { inherit inputs user hostname; };
          }
        ];
      };
  in
  {
    darwinConfigurations = nixpkgs.lib.mapAttrs mkHost hosts;
  };
}
