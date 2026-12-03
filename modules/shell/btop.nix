{dots, ...}: {
    den.aspects.btop.includes = [dots.desktop.provides.live-theming];
    den.aspects.btop.homeManager = {
        config,
        lib,
        pkgs,
        ...
    }: {
        options.my.btop.rocmSupport = lib.mkEnableOption "ROCm support for btop";
        config.my.desktop.liveTheming.apps = ["btop"];
        config.programs.btop = {
            enable = true;
            package = pkgs.btop.override {rocmSupport = config.my.btop.rocmSupport;};
            settings = {
                theme_background = false;
                vim_keys = true;
                shown_boxes = "cpu mem net proc gpu0";
                background_update = false;
                update_ms = 1000;
                proc_tree = true;
            };
        };
    };
}
