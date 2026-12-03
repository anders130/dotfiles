{
    inputs,
    config,
    dots,
    ...
}: let
    inherit (config.flake.lib) style;
in {
    flake.wrappers.tmux = {
        pkgs,
        lib,
        ...
    }: let
        c = (style.colors pkgs lib).withHashtag;
    in {
        imports = [inputs.wrapper-modules.wrapperModules.tmux];

        # behaviour
        mouse = true;
        escapeTime = 0;
        secureSocket = false;
        allowPassthrough = true;
        updateEnvironment = ["TERM" "TERM_PROGRAM"];

        # ui
        clock24 = true;
        terminal = "tmux-256color";
        baseIndex = 1;

        # keys
        modeKeys = "vi";
        prefix = "C-Space";

        plugins = with pkgs.tmuxPlugins; [
            vim-tmux-navigator
        ];

        configBefore =
            #tmux
            ''
                set-option -g default-shell $SHELL

                # keybindings
                bind C-Space last-window
                bind-key y copy-mode
                bind-key -T copy-mode-vi v send-keys -X begin-selection
                bind-key -T copy-mode-vi C-v send-keys -X rectangle-toggle
                bind-key -T copy-mode-vi C-q send-keys -X rectangle-toggle
                bind-key -T copy-mode-vi y send-keys -X copy-selection-and-cancel
                bind C-l send-keys 'C-l'
                bind c new-window -c "#{pane_current_path}"
                bind '"' split-window -v -c "#{pane_current_path}"
                bind % split-window -h -c "#{pane_current_path}"
                bind S command-prompt -p "New Session:" "new-session -s '%%'"
                bind K confirm-before -p "kill #S? (y/n)" "run-shell 'tmux switch-client -l 2>/dev/null; tmux kill-session -t \"#{session_name}\"'"
            '';
        configAfter = lib.mkMerge [
            #tmux
            ''
                # tmux 3.8's theme auto-detection is flaky; force ANSI colours instead.
                set -g theme terminal

                set -g status-position top
                set -g status-justify left
                set -g status-style "bg=default,fg=${c.base05}"
                set -g status-left ""
                set -g status-left-length 100
                set -g status-right-length 100

                # windows: " <index> " block + " <command> " block; current accented
                set -g window-status-current-style "default" # drop default underline
                set -g window-status-format "#[fg=#{@spectra-base00},bg=#{@spectra-base04}] #I #[fg=#{@spectra-base05},bg=#{@spectra-base01}]#{b:pane_current_command} "
                set -g window-status-current-format "#[fg=#{@spectra-base00},bg=#{@spectra-base0E}] #I #[fg=#{@spectra-base05},bg=#{@spectra-base02}]#{b:pane_current_command} "

                # right: session name; accent turns red while the prefix is held
                set -g status-right "#[fg=#{@spectra-base00},bg=#{?client_prefix,#{@spectra-base08},#{@spectra-base0B}}] #[fg=#{@spectra-base05},bg=#{@spectra-base01}] #S "

                # selection / copy mode
                setw -g mode-style "fg=#{@spectra-base0F},bg=#{@spectra-base02}"
                set -g clock-mode-colour "${c.base0D}"

                # messages + command prompt
                set -g message-style "fg=${c.base0C},bg=${c.base03}"
                set -g message-command-style "fg=${c.base0C},bg=${c.base03}"

                # pane borders
                set -g pane-border-style "fg=${c.base02}"
                set -g pane-active-border-style "fg=${c.base0D}"
                set -g popup-border-style "fg=${c.base0D}"

                # defaults for the formats above; a live theme file sourced later may override them
                set -g @spectra-base00 "${c.base00}"
                set -g @spectra-base01 "${c.base01}"
                set -g @spectra-base02 "${c.base02}"
                set -g @spectra-base04 "${c.base04}"
                set -g @spectra-base05 "${c.base05}"
                set -g @spectra-base08 "${c.base08}"
                set -g @spectra-base0B "${c.base0B}"
                set -g @spectra-base0E "${c.base0E}"
                set -g @spectra-base0F "${c.base0F}"
            ''
            # last, so a live theme wins
            (lib.mkOrder 2000 "source-file -q ~/.config/tmux/live.conf")
        ];
    };

    den.aspects.tmux.includes = [dots.desktop.provides.live-theming];
    den.aspects.tmux.homeManager = {
        config,
        lib,
        self',
        ...
    }: let
        line = config.my.desktop.liveTheming.includeLine "tmux";
    in {
        home.packages = [self'.packages.tmux];
        my.desktop.liveTheming.apps = ["tmux"];
        xdg.configFile."tmux/live.conf" = lib.mkIf (line != null) {text = line;};
    };
}
