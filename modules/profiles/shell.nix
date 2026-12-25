{den, ...}: {
    den.aspects.shell = {
        includes = with den.aspects; [
            starship
            fastfetch
            atuin
            yazi
            fun
            bat
            lsd
        ];
        nixos = {pkgs, ...}: {
            environment.systemPackages = with pkgs; [
                nix-output-monitor
                yt-dlp
                zoxide
                fd
            ];
        };
        homeManager = {pkgs, ...}: {
            home.packages = with pkgs; [
                broot # better tree
                cachix # nix cache manager
                curl
                ffmpeg # video downloader
                librespeed-cli # speedtest-cli
                nmap # network scanner
                unzip
                wget
                zip
            ];
            # key bindings come from the fish plugin
            programs.fzf = {
                enable = true;
                enableFishIntegration = false;
            };
        };
    };
}
