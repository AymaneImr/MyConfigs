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
```

Verify with `sudo snapper -c root list`.

### AUR helper (paru)
add the best AUR helper (written in rust>>>>>> ) 

```fish
git clone https://aur.archlinux.org/paru.git
cd paru
makepkg -si
```

---

## 2. Audio
i forgot to install these audio packages
ENABLE THEM

```fish
sudo pacman -S sof-firmware alsa-ucm-conf
sudo pacman -S pipewire pipewire-alsa pipewire-pulse wireplumber alsa-utils

systemctl --user enable --now pipewire.socket
systemctl --user enable --now pipewire-pulse.socket
systemctl --user enable --now wireplumber.service

sudo reboot
```

Check after reboot:

```fish
wpctl status
wpctl set-volume @DEFAULT_AUDIO_SINK@ 0.5
wpctl set-mute @DEFAULT_AUDIO_SINK@ 0
```

`wpctl set-volume` takes a fraction (`0.5` = 50%). If there's still no sound, check `alsamixer` for muted channels and `sudo dmesg | grep -iE 'sof|snd|audio|firmware'`.

---

## 3. Git and SSH 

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

## 4. Clone the configs

```fish
git clone git@github.com:AymaneImr/MyConfigs.git ~/MyConfigs
```

---

## 5. Install packages (before copying any config)

### Font

```fish
sudo pacman -S ttf-jetbrains-mono-nerd
fc-cache -fv
```

### Shell and terminal

```fish
sudo pacman -S fish kitty starship
```

### CLI tools

```fish
sudo pacman -S fzf fd bat eza ripgrep zoxide yazi ffmpeg 7zip jq poppler imagemagick chafa lazygit brightnessctl playerctl
```

### Clipboard

```fish
sudo pacman -S wl-clipboard cliphist rofi papirus-icon-theme
```

### Editor and languages

```fish
sudo pacman -S neovim go python lua rust luarocks
sudo pacman -S python-pip python-virtualenv rust-analyzer
```

### Apps (AUR)

```fish
paru -S brave-bin discord xdg-desktop-portal-hyprland zellij fastfetch glow
```
`glow` is a command-line tool that renders Markdown files.
`xdg-desktop-portal-hyprland` for discord screen sharing

---

## 6. Copy the configs into place

- Copy all configs to `~/.config`

```fish
cp -r ~/MyConfigs/{eza,fish,hypr,kitty,lazygit,nvim,rofi,starship,yazi} ~/.config/
```

Open a new terminal so fish and starship load.

---

## 7. Install the plugins the configs depend on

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

---

