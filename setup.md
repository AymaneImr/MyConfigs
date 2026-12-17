# Hyprland Setup:

Only the commands that are **not** already captured in the files in this repo. Run top to bottom on a fresh install, then the configs in this repo drop into place.

Stack: Arch (btrfs) · Hyprland · fish · kitty · Catppuccin Mocha `Themes`

---

## 1. Base system

```fish
sudo pacman -Syu
sudo pacman -S hyprpolkitagent xdg-user-dirs openssh git base-devel
xdg-user-dirs-update
sudo systemctl enable sddm
sudo systemctl enable --now power-profiles-daemon
```

### Network
connect to wifi

```fish
nmtui
```

### Snapshots (snapper + grub-btrfs)
post installation snapshot

```fish
sudo snapper -c root create-config /
sudo snapper -c root create --description "Minimal arch installation"
sudo systemctl enable --now grub-btrfsd.service
sudo systemctl enable --now snapper-cleanup.timer
sudo systemctl disbale --now snapper-timeline.timer
```

- edit 
```fish
sudo nvim /etc/snapper/configs/root
```
```
TIMELINE_CREATE="no"
NUMBER_LIMIT="15"
NUMBER_LIMIT_IMPORTANT="10"
```

- uncomment and edit
```fish
sudo nvim /etc/default/grub-btrfs/config
```
```
GRUB_BTRFS_SUBMENUNAME="Snapshots"
GRUB_BTRFS_LIMIT="15"
```
- regenerate 
```fish
sudo grub-mkconfig -o /boot/grub/grub.cfg
```

Verify with `sudo snapper -c root list`.

### Rollback between Snapshots

> [!WARNING]
> This guide is specific to my btrfs subvolume layout, so make sure ur btrfs subvolume layout matches mine.

- by default snapper creates read-only snapshots,
so system updates or modification cant be done in the snapshot.
- to rollback ur system to a specific snapshot, follow these steps:
**be careful when u fully rollback to snapshot all system packages
are lost and must be installed again,
@ subvolume is replaced by the @ snapshot subvolume,
but @home subvolume is untouched**

- add this script to

```fish
sudo nano /usr/local/bin/btrfs-rollback
```
```
set -euo pipefail

DEV=/dev/nvme0n1p2
N=${1:?usage: btrfs-rollback <snapshot number>}
[ "$EUID" -eq 0 ] || exec sudo "$0" "$@"

TOP=$(mktemp -d)
mount -o subvolid=5 "$DEV" "$TOP"
trap 'umount "$TOP"; rmdir "$TOP"' EXIT

SNAP="$TOP/@/.snapshots/$N/snapshot"
[ -d "$SNAP" ] || { echo "snapshot $N not found"; exit 1; }

read -rp "Make snapshot $N your system and reboot into it? [y/N] " a
[ "$a" = y ] || exit 0

OLD="@.before-rollback-$(date +%Y%m%d-%H%M%S)"

btrfs subvolume snapshot "$SNAP" "$TOP/@new"
sed -i -E '/btrfs/ { /subvol=/ { s/subvolid=[0-9]+,//; s/,subvolid=[0-9]+// } }' "$TOP/@new/etc/fstab"

rmdir "$TOP/@new/.snapshots"
mv "$TOP/@" "$TOP/$OLD"
mv "$TOP/$OLD/.snapshots" "$TOP/@new/.snapshots"
mv "$TOP/@new" "$TOP/@"

echo "Done. Old system kept as $OLD. Reboot now."
```

```fish
sudo chmod +x /usr/local/bin/btrfs-rollback
```

- create snapshot and remember the **number printed**
```fish
sudo snapper -c root create --description "rollback test" --print-number
```
- stop these services temporary 
```fish
sudo systemctl stop snapper-cleanup.timer
sudo systemctl stop grub-btrfsd 
```

- rollback
```fish
sudo btrfs-rollback <number printed>
```

- **check**
proceed `only` if the previous command returned this line from the script at the end: 
```
Done. Old system kept as $OLD. Reboot now.
```

- reboot
```fish
reboot
```
- grub
pick ur `arch linux entry` not the snapshot menu.

- enable services back
```fish
sudo systemctl enable snapper-cleanup.timer
sudo systemctl enable grub-btrfsd 
```

- **Optional** `delete` old root 
```fish
sudo mount -o subvolid=5 /dev/nvme0n1p2 /mnt
sudo ls /mnt
```
copy from `@.`
example
```fish
sudo btrfs subvolume delete -R /mnt/@.before-rollback-20261209-213045
```

- check its gone then unmount
```fish
sudo ls /mnt
sudo umount /mnt
```

- **Optional** if you `didnt delete` the old root and want to rollback to it again,
follow steps:

- make sure u have the script 
```fish
cat /usr/local/bin/btrfs-rollback
```

- swap back to old root
```fish
sudo mount -o subvolid=5 /dev/nvme0n1p2 /mnt
sudo mv /mnt/@ /mnt/@.rolled-back
```

- again copy from `@.`
```fish
sudo ls /mnt
sudo mv /mnt/@.before-rollback-<correct_date_from_ls> /mnt/@
sudo mv /mnt/@.rolled-back/.snapshots /mnt/@/.snapshots
```

- unmount then reboot to ur old root.
```fish
sudo umount /mnt
reboot
```


### AUR helper (paru)
add the best AUR helper (written in rust>>>>>> ) 

```fish
git clone https://aur.archlinux.org/paru.git
cd paru
makepkg -si
```

---

## 2. Git and SSH 

```fish
git config --global user.name "YOUR_NAME"
git config --global user.email "YOUR_EMAIL"

ssh-keygen -t ed25519 -C "YOUR_EMAIL"
eval (ssh-agent -c)
ssh-add ~/.ssh/id_ed25519
cat ~/.ssh/id_ed25519.pub        
```

paste `id_ed25519.pub` to GitHub > Settings > SSH keys

```fish
ssh -T git@github.com            # test
```

---

## 3. Clone the configs

```fish
git clone git@github.com:AymaneImr/MyConfigs.git ~/MyConfigs
```

---

## 4. Install packages (before copying any config)

### Font

```fish
sudo pacman -S ttf-jetbrains-mono-nerd noto-fonts-emoji noto-fonts ttf-nerd-fonts-symbols ttf-font-awesome
fc-cache -fv
```

### Shell and terminal

```fish
sudo pacman -S fish kitty starship
```

### CLI tools

```fish
sudo pacman -S fzf fd bat eza ripgrep zoxide yazi ffmpeg 7zip jq poppler imagemagick chafa lazygit brightnessctl playerctl hypridle hyprlock hyprsunset swaync libnotify waybar power-profiles-daemon pavucontrol inotify-tools opencode
```

### Clipboard

```fish
sudo pacman -S wl-clipboard cliphist rofi papirus-icon-theme
```

### Editor and languages

```fish
sudo pacman -S neovim go python lua rustup luarocks
sudo pacman -S python-pip python-virtualenv rust-analyzer
rustup default stable
```

### Apps (AUR)

```fish
paru -S brave-bin discord xdg-desktop-portal-hyprland zellij fastfetch glow duf rsync
```
`glow` is a command-line tool that renders Markdown files.
`xdg-desktop-portal-hyprland` for discord screen sharing

---

## 5. Copy the configs into place

- Copy all configs to `~/.config`

```fish
cp -r ~/MyConfigs/{eza,fish,hypr,kitty,lazygit,nvim,rofi,starship,yazi,swaync,waybar,opencode,zellij} ~/.config/
```

Open a new terminal so fish and starship load.

---

## 6. Install the plugins the configs depend on

### fish: fisher and fzf.fish

```fish
curl -sL https://raw.githubusercontent.com/jorgebucaran/fisher/main/functions/fisher.fish | source && fisher install jorgebucaran/fisher
fisher install PatrickF1/fzf.fish
```

### yazi: Catppuccin flavor

```fish
ya pkg install
```

If that fails, add it directly:

```fish
ya pkg add yazi-rs/flavors:catppuccin-mocha
```

### neovim

Open `nvim` once and let the plugin manager install everything.

### Discord: Vencord

Run `vencord` installer (requires discord to be installed):

```fish
sh -c "$(curl -sS https://vencord.dev/install.sh)"
```

Launch Discord so Vencord creates its folders, quit it again, then restore the saved settings:

```fish
pkill -i discord
mkdir -p ~/.config/Vencord/settings
cp ~/MyConfigs/vencord/settings.json ~/.config/Vencord/settings/
```

### rofi: app launcher and clipboard history

- Check if `rofi` is installed

```
rofi -version
```

Copy `rofi` folder to *~/.config*

### Dark theme for gtk apps

- Install dep

```fish
sudo pacman -S xdg-desktop-portal-gtk gnome-themes-extra
```

```fish
mkdir -p ~/.config/xdg-desktop-portal
nvim ~/.config/xdg-desktop-portal/hyprland-portals.conf
```
- add these lines

```
[preferred]
default=hyprland;gtk
org.freedesktop.impl.portal.Settings=gtk
```

### Twilight cursor

- download: `https://www.gnome-look.org/p/1607387`
```fish
sudo pacman -S xcur2png
cd ~/Downloads/
unzip Twilight-cursors.zip
sudo cp -r ~/Downloads/Twilight-cursors /usr/share/icons/
hyprctl setcursor Twilight-cursors 24
sudo nvim /etc/environment
```
- add these lines

```
XCURSOR_THEME=Twilight-cursors 
XCURSOR_SIZE=24
```

***maybe reboot***

```fish
mkdir -p ~/cursor-work && cd ~/cursor-work
cp -r /usr/share/icons/Twilight-cursors .
hyprcursor-util --extract ./Twilight-cursors
hyprcursor-util --create ./extracted_Twilight-cursors
mv "theme_Extracted Theme" Twilight-hypr
cp -r Twilight-hypr ~/.local/share/icons/
sudo nvim /etc/environment
```

- add these lines

```
HYPRCURSOR_THEME=Twilight-hypr
XCURSOR_SIZE=24
```

### ScreenShots

```fish
sudo pacman -S grim slurp
```

### Wallpaper engine 

```fish
paru -S skwd-wall-v2-bin skwd-lens-bin
systemctl --user enable --now skwd-walld.service
systemctl --user daemon-reload
```

### Zellij

- install plugins
```fish
mkdir -p ~/.config/zellij/plugins/
cd ~/.config/zellij/plugins/
rustup target add wasm32-wasip1
curl -fLO https://github.com/dj95/zjstatus/releases/latest/download/zjstatus.wasm
curl -fLO https://github.com/rvcas/room/releases/latest/download/room.wasm
curl -fLO https://github.com/fresh2dev/zellij-autolock/releases/latest/download/zellij-autolock.wasm
curl -fLO https://github.com/karimould/zellij-forgot/releases/latest/download/zellij_forgot.wasm

git clone git@github.com:Nacho114/harpoon.git
cd harpoon
cargo build --release
mv target/wasm32-wasip1/release/harpoon.wasm ~/.config/zellij/plugins/
cd .. && rm -rf harpoon


chmod +x ~/.config/zellij/bin/zj-stat
fish_add_path ~/.config/zellij/bin
```

---

## 7. Systemd services 

### Rsync

- add this script to automatically `one-way sync` from `~/.config` specified folders to `~/MyConfigs`
```fish
nvim ~/.local/bin/sync.sh
```
- paste
```
#!/usr/bin/env bash

FOLDERS=(
  eza fish hypr kitty lazygit nvim
  rofi starship yazi swaync waybar zellij
)

SOURCE="$HOME/.config"
DEST="$HOME/MyConfigs"
EXCLUDE_FILE="$DEST/.sync_exclude"

INCLUDES=()
for folder in "${FOLDERS[@]}"; do
  INCLUDES+=(--include="/$folder/***")
done

sync_configs() {
  rsync -a --delete \
    --exclude-from="$EXCLUDE_FILE" \
    "${INCLUDES[@]}" \
    --exclude='*' \
    "$SOURCE/" "$DEST/"
}

WATCH_PATHS=()
for folder in "${FOLDERS[@]}"; do
  WATCH_PATHS+=("$SOURCE/$folder")
done

# Initial sync on startup
sync_configs

# Re-sync whenever something changes
inotifywait -m -r \
  -e close_write,create,delete,move,attrib \
  --format '%w' \
  "${WATCH_PATHS[@]}" |
  while read -r event; do
    sleep 1
    sync_configs
  done
```

```fish
chmod +x ~/.local/bin/sync.sh
```

- create systemd service 
```fish
nvim ~/.config/systemd/user/sync.service
```

- paste
```
[Unit]
Description=Automatically sync MyConfigs

[Service]
ExecStart=%h/.local/bin/sync.sh
Restart=always
RestartSec=3

[Install]
WantedBy=default.target
```

- enable service

```fish
systemctl --user daemon-reload
systemctl --user enable --now sync.service
systemctl --user status sync.service
```

---
