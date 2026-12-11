{
    dots.desktop.provides.spectra.homeManager = {
        config,
        lib,
        osConfig,
        ...
    }: let
        inherit (config.lib.hyprland) hl;
        locked = name: {
            dispatch = hl.global "spectra:${name}";
            opts.locked = true;
        };
    in
        lib.mkIf osConfig.programs.spectra.laptop.enable {
            programs.spectra.shell.settings.look.density = "auto";
            my.hyprland.binds = {
                "SUPER + W" = hl.global "spectra:dock";
                "XF86KbdBrightnessUp" = locked "kbd_brightness_up";
                "XF86KbdBrightnessDown" = locked "kbd_brightness_down";
                "XF86AudioPlay" = locked "media_toggle";
                "XF86AudioNext" = locked "media_next";
                "XF86AudioPrev" = locked "media_prev";
            };
        };
}
