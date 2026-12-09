# thinkpad

This is the configuration of my personal laptop, a Lenovo ThinkPad E14 Gen 7 (Intel).

## Installation

Boot a NixOS live USB and clone this repo:

```bash
git clone https://github.com/anders130/dotfiles
cd dotfiles
```

Partition (**erases the disks below**) and install:

| Disk  | Size | Format | Mount |
| ----- | ---- | ------ | ----- |
| nixos | 512M | vfat   | /boot |
| nixos | 100% | -      | -     |

```bash
sudo nix run github:nix-community/disko -- --mode disko --flake .#thinkpad
nixos-install --flake .#thinkpad
```

## Setup Secure-Boot

Set a **BIOS password** and disable **key protection** in the BIOS (usually `F2` during boot).

1. **Create secure boot keys**

   ```bash
   sudo nix run nixpkgs#sbctl create-keys
   sudo nix run nixpkgs#sbctl verify
   ```

2. **Enable Secure-Boot in the BIOS** — enable **Secure-Boot** and check **clear keys on next boot**, then restart.

3. **Enroll Secure-Boot keys**

   ```bash
   sudo nix run nixpkgs#sbctl enroll-keys -- --microsoft
   ```

4. **Verify** after a reboot

   ```bash
   bootctl status
   ```

## Setup Fingerprint Reader

Check the reader is detected, then enroll and verify:

```bash
fprintd-list <username>
fprintd-enroll
fprintd-verify
```
