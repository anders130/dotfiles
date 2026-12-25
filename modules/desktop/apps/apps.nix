{dots, ...}: {
    den.aspects.desktop = {
        includes = [dots.desktop.provides.live-theming];
        nixos = {pkgs, ...}: {
            services.xserver.excludePackages = [pkgs.xterm];
            programs.noisetorch.enable = true;
            services.gnome.gnome-keyring.enable = true;
        };
        homeManager = {
            config,
            pkgs,
            ...
        }: {
            my.desktop.liveTheming.apps = ["obsidian"];
            home.packages = with pkgs; [
                obsidian
                insomnia # postman-alternative
                godot_4

                pavucontrol # sound control

                snapshot # camera
                gnome-calculator
            ];
            xdg.userDirs = {
                enable = true;
                setSessionVariables = false;
                desktop = config.home.homeDirectory; # stop making a Desktop directory
            };
        };
    };
}
