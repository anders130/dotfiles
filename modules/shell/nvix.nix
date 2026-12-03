{dots, ...}: {
    flake-file.inputs.nvix.url = "github:anders130/nvix";
    flake-follows.exclude = ["nvix.nixpkgs"];
    dots.shell.provides.nvix = {
        includes = [dots.desktop.provides.live-theming];
        nixos = {
            config,
            lib,
            pkgs,
            inputs',
            ...
        }: let
            cfg = config.my.nvix;
        in {
            options.my.nvix = {
                type = lib.mkOption {
                    type = lib.types.enum ["base" "full"];
                    default = "base";
                };
                package = lib.mkOption {
                    type = lib.types.functionTo lib.types.package;
                    readOnly = true;
                    description = "nvix of the given type, loading ~/.config/nvim/live.lua when it exists.";
                };
            };
            config = {
                nixpkgs.overlays = [
                    (_: _: {nvix = inputs'.nvix.packages;})
                ];
                my.nvix.package = type:
                    pkgs.nvix.${type}.extend {
                        extraConfigLuaPost = ''pcall(dofile, vim.fn.stdpath("config") .. "/live.lua")'';
                    };
                environment = {
                    systemPackages = [(cfg.package "base")];
                    shellAliases = {
                        nvix = "nvim";
                        vim = "nvim";
                        vi = "nvim";
                        v = "nvim";
                    };
                    sessionVariables.EDITOR = "nvim";
                };
            };
        };
        homeManager = {
            config,
            lib,
            osConfig,
            ...
        }: let
            line = config.my.desktop.liveTheming.includeLine "nvim";
        in {
            home.packages = [(osConfig.my.nvix.package osConfig.my.nvix.type)];
            my.desktop.liveTheming.apps = ["nvim"];
            xdg.configFile."nvim/live.lua" = lib.mkIf (line != null) {text = line;};
        };
    };
}
