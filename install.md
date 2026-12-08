### disk partitioning

```fish
lsblk -f
fdisk /dev/nvme0n1
```

-- check ur partition table
- p

- d 
delete partition p1

- d 
delete partition p2

-- EFI partition
- n 
insert 1 OR press enter if default is 1 
first sector press Enter
second sector insert +1G

- t 
select 1 
insert 1 to select EFI system

-- now btrfs partition 
- n 
insert 2 Or press enter if default is 2 
first sector press enter 
second sector press enter (remaining space)

-- check everything is fine 
- p 

-- *THIS COMMIT ALL CHANGES TO DISK*
- w 
now the selected disk is EMPTY

- format the partitions

```fish 
mkfs.fat -F32 /dev/nvme0n1p1
mkfs.btrfs -f /dev/nvme0n1p2
```

- mount Btrfs filesystem's top-level subvol

```fish
mount -o subvolid=5 /dev/nvme0n1p2 /mnt
```

- create the subvols
```fish
btrfs subvolume create /mnt/@
btrfs subvolume create /mnt/@home
```

- unmount /mnt
```fish 
umount /mnt
```

- mount root subvol
```fish
mount -o noatime,ssd,compress=zstd,space_cache=v2,discard=async,subvol=@ /dev/nvme0n1p2 /mnt
```

- mount home subvol
```fish
mkdir -p /mnt/home
mount -o noatime,ssd,compress=zstd,space_cache=v2,discard=async,subvol=@home /dev/nvme0n1p2 /mnt/home
```

- mount EFI partition 
```fish
mkdir -p /mnt/efi
mount /dev/nvme0n1p1 /mnt/efi
```
### connect to wifi 

```fish
iwctl station wlan0 connect "wifi name"
```
insert wifi password 

check connection 
```fish
ping -c 4 archlinux.org
```

### install base arch system

```fish
genfstab -U /mnt >> /mnt/etc/fstab
```

- install base packages

```fish
pacstrap -K /mnt base linux linux-firmware intel-ucode btrfs-progs networkmanager sudo grub efibootmgr git base-devel neovim fish
```

### config system 

- enter ur system
```fish
arch-chroot /mnt
```

- root password 
```fish
passwd
```

- timezone
```fish
ln -sf /usr/share/zoneinfo/Africa/Casablanca /etc/localtime
hwclock --systohc
```

- locale 
```fish
nvim /etc/locale.gen
```
uncomment
`en_US.UTF-8 UTF-8`

```fish
locale-gen
```

- default language
```fish
echo "LANG=en_US.UTF-8" > /etc/locale.conf
```

- keyboard layout
```fish
echo "KEYMAP=us" > /etc/vconsole.conf
```

- hostname
```fish
echo "arch" > /etc/hostname
```

```fish
nvim /etc/hosts
```
add 
```
127.0.0.1    localhost
::1          localhost
127.0.1.1    arch.localdomain arch
```

- enable networkmanager
```fish
systemctl enable NetworkManager
```

### cpu and gpu drivers 

```fish
pacman -S mesa vulkan-intel intel-media-driver libva-utils vulkan-tools
```

### hyprland essentials 

```fish
pacman -S hyprland xdg-desktop-portal-hyprland kitty pipewire pipewire-alsa pipewire-pulse wireplumber polkit hyprpolkitagent sof-firmware alsa-ucm-conf alsa-utils
```

- enable audio services 
```fish
systemctl --user enable --now pipewire.socket
systemctl --user enable --now pipewire-pulse.socket
systemctl --user enable --now wireplumber.service
```

### grub 

```fish
grub-install --target=x86_64-efi --efi-directory=/boot --bootloader-id=GRUB
```

```fish
nvim /etc/default/grub
```

- edit 
`GRUB_TIMEOUT=5`

- if you want to disable GRUB EFI BootNext entries 
- add 
```
GRUB_DISABLE_BOOTNEXT=true
```

- gen grub config

```fish
grub-mkconfig -o /boot/grub/grub.cfg
```

### snapper 


```fish
pacman -S snapper snap-pac grub-btrfs inotify-tools
```

- refer to [setup.md](https://github.com/AymaneImr/MyConfigs/blob/main/setup.md#snapshots-snapper--grub-btrfs) to configure btrfs snapshots 

### user

```fish
useradd -m -G wheel -s /usr/bin/fish archon 
passwd archon
```

- enable sudo
```fish
EDITOR=nvim visudo
```

uncomment
`%wheel ALL=(ALL:ALL) ALL`

### final touches 

- enable sddm 
```fish
systemctl enable sddm
```

```fish
exit 
umount -R /mnt
reboot
```

### DONE 

- make sure the screen turns fully black then unplug the usb
