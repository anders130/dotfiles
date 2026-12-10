{
    den.aspects.thinkpad.readme = {lib, ...}: {
        install = lib.mkForce ''
            Installed from another machine with [nixos-anywhere](https://github.com/nix-community/nixos-anywhere); this **erases `/dev/nvme0n1`** (layout in `disks.nix`).

            1. **On the laptop**: put the BIOS into Secure-Boot setup mode, boot a NixOS live USB, connect to the network and note the IP (`ip a`).

            2. **From the desktop**, give root SSH access:

               ```bash
               ssh-copy-id nixos@<ip>
               ssh nixos@<ip> sudo cp -r .ssh /root/
               ```

            3. **Prepare the LUKS passphrase and Secure-Boot keys** (the keys go to `/etc/secureboot`, lanzaboote's `pkiBundle`):

               ```bash
               read -rs p && printf %s "$p" > /tmp/thinkpad-luks.key
               d=/tmp/thinkpad-extra/etc/secureboot
               nix run nixpkgs#sbctl -- create-keys -e $d/keys -d $d/GUID --disable-landlock
               ```

            4. **Install**:

               ```bash
               nix run github:nix-community/nixos-anywhere -- --flake .#thinkpad --target-host root@<ip> \
                 --option extra-experimental-features pipe-operators \
                 --disk-encryption-keys /tmp/secret.key /tmp/thinkpad-luks.key \
                 --extra-files /tmp/thinkpad-extra --phases disko,install
               ```

            5. **Set the login password**, clean up, then reboot the laptop:

               ```bash
               ssh -t root@<ip> "nixos-enter --root /mnt -c 'passwd jesse'"
               rm -r /tmp/thinkpad-luks.key /tmp/thinkpad-extra
               ```

            The Secure-Boot keys already exist, so below skip step 1 and 2 and only enroll them.

            Later deploys from the desktop:

            ```bash
            rebuild switch --host thinkpad --target-host jesse@jesse-thinkpad.local --sudo --ask-sudo-password
            ```
        '';
        sections = [
            {
                title = "Unlock with the TPM";
                content = ''
                    After Secure-Boot is enrolled (PCR 7 is the Secure-Boot state, so enrolling earlier breaks the unlock):

                    ```bash
                    sudo systemd-cryptenroll --tpm2-device=auto --tpm2-pcrs=7 /dev/nvme0n1p2
                    ```

                    The passphrase keeps working as a fallback.
                '';
            }
            {
                title = "Hibernation";
                content = ''
                    `resume_offset` in `disks.nix` must match the swapfile. It only changes when the swapfile is recreated:

                    ```bash
                    sudo btrfs inspect-internal map-swapfile -r /.swaptfile
                    ```
                '';
            }
        ];
    };
}
