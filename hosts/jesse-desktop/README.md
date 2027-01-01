# jesse-desktop

This is the configuration of my main computer.

## Installation

Boot a NixOS live USB and clone this repo:

```bash
git clone https://github.com/anders130/dotfiles
cd dotfiles
```

Partition (**erases the disks below**) and install:

| Disk  | Size | Format | Mount     |
| ----- | ---- | ------ | --------- |
| data  | 100% | ext4   | /mnt/data |
| nixos | 2G   | vfat   | /boot     |
| nixos | 100% | ext4   | /         |
| nixos | 64G  | -      | -         |

```bash
sudo nix run github:nix-community/disko -- --mode disko --flake .#jesse-desktop
nixos-install --flake .#jesse-desktop
```
