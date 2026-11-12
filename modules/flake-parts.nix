{ inputs, self, ... }:
{
  imports = [
    # currently unused
    inputs.flake-parts.flakeModules.modules
  ];

  options = {
    flake = inputs.flake-parts.lib.mkSubmoduleOptions {
      wrapperModules = inputs.nixpkgs.lib.mkOption {
        default = { };
      };
    };
  };

  config = {
    systems = [
      "aarch64-darwin"
      "aarch64-linux"
      "x86_64-darwin"
      "x86_64-linux"
    ];

    flake = {
      # Define your nix-darwin system configurations here
      darwinConfigurations."ryou" = inputs.nix-darwin.lib.darwinSystem {
        system = "aarch64-darwin"; # Use "x86_64-darwin" for Intel Macs
        modules = [ self.darwinModules."hostRyou" ];
      };
    };

  };
}
