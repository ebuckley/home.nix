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
    
    # Apply overlays to create a customized pkgs
    pkgs = import nixpkgs {
      system = "aarch64-darwin";
      inherit overlays;
      config.allowUnfree = true;
    };
    
    # User configuration - define your user details here
    user = {
      name        = "ersinbuckley";
      fullName    = "Ersin Buckley";
      email       = "ersin@madecurious";  # Replace with your actual email
      home        = "/Users/ersinbuckley";
      shell       = "zsh";
      hostname    = "Ersins-MacBook-Pro";  # System hostname for nix-darwin
      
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
  in
  {
    darwinConfigurations.${user.hostname} = nix-darwin.lib.darwinSystem {
      inherit pkgs;
      specialArgs = { inherit inputs user; };


      modules = [
        ./darwin-configuration.nix
        home-manager.darwinModules.home-manager
        {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          home-manager.backupFileExtension = "backup";
          home-manager.users.${user.name} = ./home;
          home-manager.extraSpecialArgs = { inherit inputs user; };
        }
      ];
    };
  };
}
