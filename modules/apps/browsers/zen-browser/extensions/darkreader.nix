{
    dots.apps.provides.zen-browser.homeManager = {
        config,
        lib,
        pkgs,
        ...
    }: {
        my.programs.zen-browser.extensions.darkreader = {
            inherit (pkgs.firefox-addons.darkreader.passthru) addonId;
            default = {};
            settings =
                {
                    theme = with config.lib.stylix.colors; {
                        darkSchemeBackgroundColor = "#${base00}";
                        darkSchemeTextColor = "#${base05}";
                        selectionColor = "#${base04}";
                    };
                }
                // lib.optionalAttrs config.my.desktop.liveTheming.enable {
                    automation = {
                        enabled = true;
                        mode = "system";
                        behavior = "OnOff";
                    };
                };
        };
    };
}
