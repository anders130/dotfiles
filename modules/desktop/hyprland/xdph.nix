{
    dots.desktop.provides.hyprland.homeManager = {
        config,
        lib,
        ...
    }: {
        options.my.desktop.sharePicker = lib.mkOption {
            type = lib.types.nullOr lib.types.str;
            default = null;
            description = "Program that picks what a screen share shows.";
        };
        # xdph reads this only at its start: systemctl --user restart xdg-desktop-portal-hyprland
        config.xdg.configFile."hypr/xdph.conf".text = ''
            screencopy {
                allow_token_by_default = true
                ${lib.optionalString (config.my.desktop.sharePicker != null) "custom_picker_binary = ${config.my.desktop.sharePicker}"}
            }
        '';
    };
}
