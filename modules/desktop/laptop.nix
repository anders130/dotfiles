{den, ...}: {
    den.aspects.laptop = {
        includes = [den.aspects.spectra];
        nixos = {
            programs.spectra.laptop.enable = true;
            hardware.bluetooth.enable = true;
            services = {
                power-profiles-daemon.enable = true;
                upower.enable = true;
            };
        };
        # battery over looks
        homeManager.my.hyprland = {
            animations.enable = false;
            transparency.enable = false;
        };
    };
}
