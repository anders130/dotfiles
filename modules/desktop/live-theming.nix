{
    dots.desktop.provides.live-theming.homeManager = {lib, ...}: let
        inherit (lib) mkEnableOption mkOption types;
    in {
        options.my.desktop.liveTheming = {
            enable = mkEnableOption "a desktop that recolours apps at runtime; static app themes step back";
            apps = mkOption {
                type = types.listOf types.str;
                default = [];
                description = "Apps that can follow the live colours, each added by the app's own module.";
            };
            wrap = mkOption {
                type = types.functionTo (types.functionTo types.package);
                default = _: pkg: pkg;
                description = "`wrap <app> <package>`: the package with the desktop's live-colour loader, if it has one for that app.";
            };
            includeLine = mkOption {
                type = types.functionTo (types.nullOr types.str);
                default = _: null;
                description = "`includeLine <app>`: the line that loads the app's live theme in its own config language, or null.";
            };
            themeName = mkOption {
                type = types.nullOr types.str;
                default = null;
                description = "Name of the live theme, for apps that pick a theme by name.";
            };
        };
    };
}
