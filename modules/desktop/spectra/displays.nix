{
    dots.desktop.provides.spectra.homeManager = {
        # extraConfig is rendered after the hl.monitor rules (extraLuaFiles requires come before them),
        # so the layout saved by spectra's display settings wins
        wayland.windowManager.hyprland.extraConfig = ''
            pcall(dofile, (os.getenv("XDG_STATE_HOME") or (os.getenv("HOME") .. "/.local/state")) .. "/spectra/displays.lua")
        '';
    };
}
