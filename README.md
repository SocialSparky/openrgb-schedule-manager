# OpenRGB Schedule Manager

A lightweight, reboot-proof time-of-day and weekly profile scheduler for OpenRGB on Linux with a simple GTK window.

![The schedule window, with the week overview above the list of time slots](screenshot.png)

## Features

* **Week at a Glance (New in v1.2):** One window shows the active profile, the next change, a color-coded view of the whole week, and every time slot.
* **OpenRGB 1.0 Support (New in v1.2):** Finds the JSON profiles used by OpenRGB 1.0 as well as older .orp profiles.
* **Sleep Resilient (New in v1.2):** Re-applies the scheduled profile after the PC wakes from sleep or hibernation.
* **Predictable Overlaps (New in v1.2):** When slots start at the same time, a single day beats Weekdays/Weekends, which beats Everyday.
* **Weekly Scheduling:** Assign OpenRGB profiles to run Everyday, Weekdays, Weekends, or specific days of the week.
* **Reboot Resilient:** Automatically applies the correct schedule profile on system boot or user login.
* **Zero Overhead:** Uses a systemd user timer and state tracking so OpenRGB only executes when the profile changes or the PC wakes up, rather than running constantly in the background.
* **Simple GUI:** Add, edit, or delete time slots and pick your saved profiles from a dropdown menu. Changes save right away, and deletes can be undone.
* **Native & Flatpak Support:** Automatically detects profiles from both standard and Flatpak OpenRGB installations.

## Requirements

* OpenRGB (native or Flatpak) with at least one saved profile
* Python 3 with GTK 3, usually preinstalled on Ubuntu and Linux Mint:
  `sudo apt install python3-gi python3-gi-cairo gir1.2-gtk-3.0`

## Installation

To upgrade from an earlier version, follow the same steps. Your existing schedule is kept.

1. Open a terminal in this folder and make the scripts executable:
   `chmod +x install.sh uninstall.sh openrgb-scheduler openrgb-schedule-gui`

2. Run the installer:
   `./install.sh`

3. Open your Linux application menu and launch OpenRGB Schedule Manager.

## Command Line

* `openrgb-scheduler --apply` re-applies the scheduled profile now.
* `openrgb-scheduler --profiles` lists the profiles it can find.
* `openrgb-scheduler --version` prints the installed version, which is also shown in the window's title bar.

If the lights are not changing, check `journalctl --user -u openrgb-schedule.service`.

## Uninstall

Run the uninstall script from this directory:
`./uninstall.sh`

## License

[MIT](LICENSE)
