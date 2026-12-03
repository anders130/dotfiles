{
    dots.desktop.provides.spectra.homeManager = let
        mkLayerRule = namespace: effects: {match.namespace = namespace;} // effects;
        mkWindowRule = match: effects: {inherit match;} // effects;
    in {
        wayland.windowManager.hyprland.settings = {
            layer_rule = [
                (mkLayerRule "hyprpicker" {animation = "fade";})
                (mkLayerRule "selection" {animation = "fade";}) # slurp
                (mkLayerRule "wayfreeze" {animation = "fade";})
                # Fuzzel
                (mkLayerRule "launcher" {animation = "popin 80%";})
                (mkLayerRule "launcher" {blur = true;})
                # Shell (they move by themselves)
                (mkLayerRule "spectra-(launcher|area-picker)" {no_anim = true;})
            ];
            window_rule = [
                (mkWindowRule {class = "swappy|org.quickshell";} {opaque = true;})
                (mkWindowRule {
                    float = true;
                    xwayland = false;
                } {center = true;})
                (mkWindowRule {class = "org.quickshell|org.pulseaudio";} {float = true;})
            ];
        };
    };
}
