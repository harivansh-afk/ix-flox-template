{
  description = "ix template: NixOS with flox preinstalled";

  nixConfig.extra-substituters = [ "https://cache.flox.dev" ];
  nixConfig.extra-trusted-public-keys = [
    "flox-cache-public-1:7F4OyH7ZCnFhcze3fJdfyXYLQw/aV7GEed86nQ7IsOs="
  ];

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-25.05";
    flox.url = "github:flox/flox/v1.14.1";
  };

  outputs = { self, nixpkgs, flox }: {
    nixosConfigurations.default = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux";
      modules = [
        ({ pkgs, ... }: {
          environment.systemPackages = [
            flox.packages.x86_64-linux.flox
          ];
          nix.settings = {
            extra-substituters = [ "https://cache.flox.dev" ];
            extra-trusted-public-keys = [
              "flox-cache-public-1:7F4OyH7ZCnFhcze3fJdfyXYLQw/aV7GEed86nQ7IsOs="
            ];
          };
          system.stateVersion = "25.05";
        })
      ];
    };
  };
}
