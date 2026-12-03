{
    dots.desktop.provides.spectra.homeManager = {config, ...}: let
        inherit (config.lib.hyprland) hl;
        global = name: hl.global "spectra:${name}";
        spectra = args: hl.exec_cmd "spectra ${args}";
    in {
        my.hyprland.binds = {
            "SUPER + SPACE" = global "launcher";
            # SUPER alone toggles the launcher; the press isn't consumed, so combos still work
            "SUPER_L" = [
                {
                    dispatch = global "launcher_tap_down";
                    opts = {
                        non_consuming = true;
                        description = "spectra:launcher_tap_down";
                    };
                }
                {
                    dispatch = global "launcher_tap";
                    opts = {
                        release = true;
                        description = "spectra:launcher_tap";
                    };
                }
            ];
            "SUPER + BACKSPACE" = global "lock";
            "SUPER + SHIFT + S" = global "screenshot";
            "CTRL + SUPER + R" = spectra "record";
            "ALT + SUPER + R" = spectra "record --region";
            "SUPER + N" = global "history";
            # on release, so the modifiers are up when it types
            "SUPER + SHIFT + P" = {
                dispatch = global "passwords_fill";
                opts.release = true;
                opts.description = "spectra:passwords_fill"; # the vault's bubble reads its key hint from this
            };

            # bindr (release-triggered)
            "CTRL + SUPER + SHIFT + R" = {
                dispatch = hl.exec_cmd "systemctl --user restart spectra.service";
                opts.release = true;
            };

            # bindl (works while locked)
            "XF86MonBrightnessUp" = {
                dispatch = global "brightness_up";
                opts.locked = true;
            };
            "XF86MonBrightnessDown" = {
                dispatch = global "brightness_down";
                opts.locked = true;
            };
            # restore lock
            "CTRL + SUPER + BACKSPACE" = [
                {
                    dispatch = hl.exec_cmd "systemctl --user start spectra.service";
                    opts.locked = true;
                }
                {
                    dispatch = spectra "lock --wait";
                    opts.locked = true;
                }
            ];

            # bindle (locked + repeats while held)
            "XF86AudioMute" = {
                dispatch = global "volume_mute";
                opts = {
                    locked = true;
                    repeating = true;
                };
            };
            "XF86AudioRaiseVolume" = {
                dispatch = global "volume_up";
                opts = {
                    locked = true;
                    repeating = true;
                };
            };
            "XF86AudioLowerVolume" = {
                dispatch = global "volume_down";
                opts = {
                    locked = true;
                    repeating = true;
                };
            };
        };
    };
}
