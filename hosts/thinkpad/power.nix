{
    den.aspects.thinkpad = {
        nixos = {pkgs, ...}: let
            bat = "/sys/class/power_supply/BAT0";
        in {
            services = {
                logind.settings.Login.HandleLidSwitch = "suspend-then-hibernate";
                fwupd.enable = true;
                udev.extraRules = ''
                    SUBSYSTEM=="power_supply", KERNEL=="BAT0", ATTR{charge_control_start_threshold}="75", ATTR{charge_control_end_threshold}="80"
                '';
            };
            systemd.sleep.settings.Sleep.HibernateDelaySec = "2h";
            # intel_vpu (the NPU) can fail to freeze with EBUSY and abort hibernation
            powerManagement = {
                powerDownCommands = "${pkgs.kmod}/bin/modprobe -r intel_vpu || true";
                resumeCommands = "${pkgs.kmod}/bin/modprobe intel_vpu || true";
            };

            # charge to 100% until the next boot
            environment.systemPackages = [
                (pkgs.writeShellScriptBin "battery-full" ''
                    echo 100 | sudo tee ${bat}/charge_control_end_threshold >/dev/null
                    echo 95 | sudo tee ${bat}/charge_control_start_threshold >/dev/null
                '')
            ];
        };

        homeManager.programs.spectra.shell.settings.idle = {
            mode = "context";
            lock_after_min = 5;
            screens_off_after_min = 7;
        };
    };
}
