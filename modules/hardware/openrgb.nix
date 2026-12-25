{
    den.aspects.openrgb.nixos = {
        config,
        lib,
        pkgs,
        ...
    }: {
        services.hardware.openrgb = {
            enable = true;
            motherboard = "amd";
            package = pkgs.openrgb-with-all-plugins;
        };
        systemd.user.services.openrgb = {
            description = "OpenRGB";
            wantedBy = ["graphical-session.target"];
            serviceConfig.ExecStart = "${lib.getExe' config.services.hardware.openrgb.package "openrgb"} --startminimized";
        };
    };
}
