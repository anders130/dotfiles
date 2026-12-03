{dots, ...}: {
    dots.gaming.provides.minecraft.includes = [dots.desktop.provides.live-theming];
    dots.gaming.provides.minecraft.homeManager = {
        config,
        lib,
        pkgs,
        ...
    }: let
        catpuccin-theme = pkgs.fetchzip {
            url = "https://github.com/PrismLauncher/Themes/releases/download/2025-03-04_1741083069/Catppuccin-Macchiato-theme.zip";
            sha256 = "sha256-8czrw6IuKh+Q6uUzNN4Gu3AaxaHsW2lHn3Vkt6B2eoo=";
        };
        live = config.my.desktop.liveTheming;
        theme =
            if live.enable && live.themeName != null
            then live.themeName
            else "Catppuccin-Macchiato";
    in {
        my.desktop.liveTheming.apps = ["prism"];
        home = {
            packages = [(live.wrap "prism" pkgs.prismlauncher)];

            file.".local/share/PrismLauncher/themes/Catppuccin-Macchiato".source = "${catpuccin-theme}/Catppuccin-Macchiato";
            activation.setPrismLauncherTheme =
                lib.hm.dag.entryAfter ["writeBoundary"]
                # bash
                ''
                    config_file="$HOME/.local/share/PrismLauncher/prismlauncher.cfg"

                    # Ensure the config file exists
                    mkdir -p "$(dirname "$config_file")"
                    touch "$config_file"

                    # Define key-value pairs to update
                    declare -A settings=(
                        ["ApplicationTheme"]="${theme}"
                        ["BackgroundCat"]="teawie"
                        ["IconTheme"]="pe_light"
                    )

                    # Loop through settings and update them
                    for key in "''${!settings[@]}"; do
                        value="''${settings[$key]}"
                        if grep -q "^$key=" "$config_file"; then
                            sed -i "s|^$key=.*|$key=$value|" "$config_file"
                        else
                            echo "$key=$value" >> "$config_file"
                        fi
                    done
                '';
        };
    };
}
