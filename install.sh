#!/usr/bin/env bash
set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
VERSION="$("$SCRIPT_DIR/openrgb-scheduler" --version)"

echo "🔧 Installing OpenRGB Schedule Manager $VERSION..."

if ! /usr/bin/python3 -c 'import cairo, gi; gi.require_version("Gtk", "3.0"); gi.require_foreign("cairo")' 2>/dev/null; then
    echo "❌ Error: Python GTK 3 bindings are required for the GUI. Install them with:"
    echo "   sudo apt install python3-gi python3-gi-cairo gir1.2-gtk-3.0"
    exit 1
fi

mkdir -p "$HOME/.local/bin" "$HOME/.config/systemd/user" "$HOME/.local/share/applications"

cp "$SCRIPT_DIR/openrgb-scheduler" "$HOME/.local/bin/openrgb-scheduler"
cp "$SCRIPT_DIR/openrgb-schedule-gui" "$HOME/.local/bin/openrgb-schedule-gui"
chmod +x "$HOME/.local/bin/openrgb-scheduler" "$HOME/.local/bin/openrgb-schedule-gui"

cat << 'SERVICE' > "$HOME/.config/systemd/user/openrgb-schedule.service"
[Unit]
Description=Evaluate and apply OpenRGB time-of-day profile

[Service]
Type=oneshot
ExecStart=%h/.local/bin/openrgb-scheduler
SERVICE

cat << 'TIMER' > "$HOME/.config/systemd/user/openrgb-schedule.timer"
[Unit]
Description=Run OpenRGB scheduler on boot and every minute

[Timer]
OnStartupSec=5s
OnCalendar=*:0/1
AccuracySec=1s

[Install]
WantedBy=timers.target
TIMER

systemctl --user daemon-reload
systemctl --user enable --now openrgb-schedule.timer

cat << DESKTOP > "$HOME/.local/share/applications/openrgb-scheduler.desktop"
[Desktop Entry]
Type=Application
Name=OpenRGB Schedule Manager
Comment=Manage time-of-day lighting profiles for OpenRGB
Exec=$HOME/.local/bin/openrgb-scheduler --gui
Icon=openrgb
Terminal=false
Categories=Utility;Settings;HardwareSettings;
Keywords=rgb;led;lighting;schedule;openrgb;color;
StartupNotify=true
DESKTOP

chmod +x "$HOME/.local/share/applications/openrgb-scheduler.desktop"
update-desktop-database "$HOME/.local/share/applications" 2>/dev/null || true

echo "✅ Version $VERSION installed! Launch 'OpenRGB Schedule Manager' from your app menu."
if pgrep -u "$(id -u)" -f openrgb-schedule-gui >/dev/null; then
    echo "⚠️  The window is still open with the previous version. Close it and open it again."
fi
