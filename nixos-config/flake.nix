{
  description = "cybergaz unified nixos + home-manager config (laptop + workstation)";

  inputs = {
    # nixpkgs unstable
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";

    # home-manager, pinned to the same nixpkgs
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # niri window manager (wip branch) — used by both hosts
    niri = {
      url = "github:niri-wm/niri";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    rust-overlay = {
      url = "github:oxalica/rust-overlay";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    hyprland = {
      type = "git";
      url = "https://github.com/hyprwm/Hyprland";
      # Pin to a release tag, NOT main. The Hyprspace plugin (its newest commit
      # is 2026-05-28) is written against the v0.55 release; Hyprland main has
      # since moved internal headers (e.g. AnimationManager.hpp), which breaks
      # the plugin build. Keep this in lockstep with what Hyprspace supports.
      ref = "refs/tags/v0.55.4";
      submodules = true;
      inputs.nixpkgs.follows = "nixpkgs";
    };

    Hyprspace = {
      url = "github:KZDKM/Hyprspace";
      # Hyprspace uses latest Hyprland. We declare this to keep them in sync.
      inputs.hyprland.follows = "hyprland";
    };

    hyprtasking = {
      url = "github:raybbian/hyprtasking";
      inputs.hyprland.follows = "hyprland";
    };

    # fff-nvim = {
    #   url = "github:dmtrKovalenko/fff.nvim";
    #   inputs.nixpkgs.follows = "nixpkgs";
    # };
  };

  outputs =
    {
      nixpkgs,
      home-manager,
      hyprland,
      ...
    }@inputs:
    let
      system = "x86_64-linux";

      # Build a host from a single machine-specific module. Everything that is
      # common to every machine lives in ./modules; the per-machine bits live in
      # ./hosts/<name>. Add a new machine by dropping a folder in ./hosts and
      # adding one line to nixosConfigurations below.
      mkHost =
        hostModule:
        nixpkgs.lib.nixosSystem {
          specialArgs = { inherit inputs; };
          modules = [
            { nixpkgs.hostPlatform = system; }

            # shared configuration (./modules/default.nix)
            ./modules

            # home-manager wired in as a NixOS module
            home-manager.nixosModules.home-manager
            {
              home-manager.useGlobalPkgs = true;
              home-manager.useUserPackages = true;
              home-manager.backupFileExtension = "HMBackup";
              home-manager.extraSpecialArgs = { inherit inputs; };
              home-manager.users.gaz.imports = [ ./home/home.nix ];
            }

            # the machine-specific module (./hosts/<name>/default.nix)
            hostModule
          ];
        };
    in
    {
      nixosConfigurations = {
        # nixos-rebuild switch --flake ~/nixos-config#cybergaz-laptop
        cybergaz-laptop = mkHost ./hosts/laptop;

        # nixos-rebuild switch --flake ~/nixos-config#cybergaz-workstation
        cybergaz-workstation = mkHost ./hosts/workstation;
      };
    };
}
