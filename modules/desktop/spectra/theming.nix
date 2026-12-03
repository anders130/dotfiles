{config, ...}: let
    inherit (config.flake.lib) style;
in {
    dots.desktop.provides.spectra = {
        nixos = {
            programs.spectra.theming.portal.enable = true;
            programs.dconf.enable = true;
            # light/dark is decided at runtime
            stylix.polarity = "either";
        };

        homeManager = {
            config,
            lib,
            pkgs,
            ...
        }: let
            th = config.programs.spectra.theming;
        in {
            my.desktop.liveTheming = {
                enable = true;
                inherit (th) wrap;
                includeLine = name:
                    if lib.elem name th.apps
                    then th.files.${name}.includeLine or null
                    else null;
                themeName = "Spectra";
            };
            programs.spectra = {
                shell.settings.theme.source = "wallpaper";
                # until the first wallpaper is read
                shell.settings.theme.scheme = "${pkgs.base16-schemes}/share/themes/${style.scheme}.yaml";
                theming = {
                    enable = true;
                    apps = config.my.desktop.liveTheming.apps ++ ["hyprland" "gtk" "icons" "palette" "dconf" "kvantum"];
                    stylixTargetsOff = ["all"];
                    portal.activation = true;
                    settings.web.styles = config.my.browser.themedSites;
                };
            };
        };
    };
}
