{
    den.aspects.wake-on-lan.nixos = {
        networking.networkmanager.settings.connection."ethernet.wake-on-lan" = 64;
    };
}
