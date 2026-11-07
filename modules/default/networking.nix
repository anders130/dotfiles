{
    den.default.nixos = {
        config,
        lib,
        ...
    }: {
        networking.networkmanager.enable = true;
        users.groups.networkmanager.members = config.users.normalUsers;
        services.avahi = {
            enable = lib.mkDefault true;
            nssmdns4 = true;
            openFirewall = true;
            settings.publish = {
                "disable-publishing" = false;
                "publish-addresses" = true;
                "publish-workstation" = true;
            };
        };
    };
}
