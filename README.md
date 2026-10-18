# touchpad-tray

A small tray app for X11 that turns the laptop touchpad off while an external
mouse is plugged in, and back on when it's removed. It uses an AppIndicator
(StatusNotifierItem) icon, so it shows in Cairo-Dock's Status Notifier applet
and other SNI trays.

## Features
- Watches udev for USB/Bluetooth mice and toggles the touchpad with `xinput`
- Modes: Auto, Always on, Always off (remembered in `~/.config/touchpad-tray/mode`)
- Click the icon for the menu; middle-click flips the touchpad
- Re-enables the touchpad on quit

## Dependencies (Arch)
    sudo pacman -S python-gobject gtk3 libayatana-appindicator python-pyudev xorg-xinput

## Install
    install -m755 touchpad-tray ~/.local/bin/touchpad-tray

Autostart (Openbox): add `~/.local/bin/touchpad-tray &` to
`~/.config/openbox/autostart`, after your dock/tray starts.

## Troubleshooting
    touchpad-tray --list

This shows which devices count as external mice and the touchpad's xinput IDs.
If a built-in device shows up as a mouse, add part of its name to `IGNORE` at
the top of the script.
