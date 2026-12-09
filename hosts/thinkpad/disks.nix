{den, ...}: {
    den.aspects.thinkpad = {
        includes = [den.aspects.disko];
        nixos = {
            fileSystems."/home".neededForBoot = true; # needed for sops secrets getting created on boot
            boot = {
                initrd.availableKernelModules = ["tpm_crb"];
                resumeDevice = "/dev/mapper/encrypted-root";
                kernelParams = ["resume_offset=533760"]; # btrfs inspect-internal map-swapfile -r /.swaptfile
            };
            disko.devices.disk.nixos = {
                type = "disk";
                device = "/dev/nvme0n1";
                content = {
                    type = "gpt";
                    partitions = {
                        # EFI System Partition
                        ESP = {
                            type = "EF00";
                            size = "512M";
                            content = {
                                type = "filesystem";
                                format = "vfat";
                                mountpoint = "/boot";
                            };
                        };
                        luks = {
                            size = "100%";
                            content = {
                                type = "luks";
                                name = "encrypted-root";
                                passwordFile = "/tmp/secret.key";
                                settings = {
                                    allowDiscards = true; # recommended for SSDs
                                    crypttabExtraOpts = ["tpm2-device=auto"];
                                };
                                content = {
                                    type = "btrfs";
                                    extraArgs = ["-f"]; # force overwrite of existing key
                                    subvolumes = {
                                        "/main" = {
                                            mountpoint = "/";
                                            swap.".swaptfile".size = "16G";
                                        };
                                        "/home" = {
                                            mountpoint = "/home";
                                        };
                                        "/nix" = {
                                            mountpoint = "/nix";
                                            mountOptions = ["noatime"]; # don't save latest access time
                                        };
                                    };
                                };
                            };
                        };
                    };
                };
            };
        };
    };
}
