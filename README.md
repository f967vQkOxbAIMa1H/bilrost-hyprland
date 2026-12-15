# Bilröst - hyprland

A colour-shifting Hyprland + Quickshell desktop for Arch Linux. Every wallpaper repaints the whole system with a Material palette that fades in live: shell, apps, terminal, lock screen, login screen. This is my own build, based on [Lucid](https://github.com/Sn3akyy1/lucid) by Sn3akyy1.

> **Status: Work in progress - not yet tested on hardware.** Built for Arch with an AMD RX 9070 XT; first boot on real hardware is still to come. Expect breakage.

## Screenshots (planned)

- [ ] Hero GIF: a wallpaper change and the colour ripple across the desktop
- [ ] 2x2: the same desktop under four different wallpapers
- [ ] 8-shot grid: bar, dock + launcher, control centre, overview, lock screen, Lumen, Lens, settings

## Features

**Look**
- Wallpaper-driven Material palette (matugen), with a live palette fade
- Live wallpaper support and wallpaper transitions
- App themes (kitty, starship, fastfetch, VSCode, GTK, Spotify, Zen)
- Google Sans Flex, Lucid's icon set (own icon set planned, see `ICONS_TODO.md`), UI sounds

**Shell**
- Bar (islands, notches or one strip), dock that grows into the launcher
- Notifications, OSD, control centre
- Overview, window switcher, session menu, emoji picker
- Polkit agent, lock screen, always-on display, SDDM login theme

**Apps & tools**
- Lumen (files and file dialogs), Lens (pictures and video), LucidShot (screenshots and recording)
- Clock and alarms app, KDE Connect, printing, news, on-screen keyboard
- Settings app and a GUI installer

**System**
- Arch + Hyprland (Lua config), idempotent installer with backups and an uninstaller

## What changed from Lucid

| | |
|---|---|
| Kept | colour engine, palette fade, fonts, icons, sounds, live wallpaper, app themes, bar, dock, launcher, notifications, OSD, control centre, overview, lock screen, AOD, SDDM, Lumen, Lens, LucidShot, clock, settings, installer GUI |
| Changed | user-facing names to Bilröst; no bundled wallpapers; GitHub release polling and update UI removed (the install engine stays for the installer); file-icon helper moved to `lucidlumen/fileicons.py` |
| Dropped | hypr-dynamic-cursors plugin, Lucid wallpaper pack, desktop widgets, desktop icons, self-updater UI, "what's new" sheet |

Internal names such as `lucid*` module folders, `~/.config/lucid`, `Lucid*` QML types and the `lucid` SDDM theme are unchanged on purpose, so imports keep working.

## Install

```sh
git clone https://github.com/f967vQkOxbAIMa1H/bilrost-hyprland
cd bilrost-hyprland
./install.sh --help          # read the options first (Lucid has no true dry-run; --skip-deps only checks packages)
./install.sh --terminal      # interactive; asks before anything big
```

Existing config is backed up, never overwritten in place. `./uninstall.sh` restores it. Add `--skip-deps` to only check for packages.

## Credits

Based on Lucid by Sn3akyy1 (MIT). See [NOTICE.md](NOTICE.md) and [LICENSE](LICENSE).
