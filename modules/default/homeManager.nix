{den, ...}: {
    flake-file.inputs.home-manager.url = "github:nix-community/home-manager";
    den.aspects.home-manager = {
        nixos.home-manager = {
            useGlobalPkgs = true;
            useUserPackages = true;
            backupFileExtension = "hm-backup";
        };
        homeManager = {
            lib,
            osConfig,
            ...
        }: {
            home.stateVersion = lib.mkDefault osConfig.system.stateVersion;
        };
    };
    den = {
        schema.user.classes = ["homeManager"];
        default.includes = [
            den.aspects.home-manager
            den.batteries.host-aspects
        ];
    };
}
