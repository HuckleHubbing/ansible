# Misc

[MEGA](https://mega.io)

20GB free storage.

# Installation

## MegaCMD

[mega.io/cmd](https://mega.io/cmd#download)

```sh
wget https://mega.nz/linux/repo/openSUSE_Tumbleweed/x86_64/megacmd-openSUSE_Tumbleweed.x86_64.rpm && sudo zypper install "$PWD/megacmd-openSUSE_Tumbleweed.x86_64.rpm"
```

This adds a repo for automatic updates. Yay.

## Desktop

Caused crashes in 2026-11-23. Couldn't login. Bad. It was because there were issues with XWayland vs Wayland and certain commands not being correctly understood. The desktop version is more than what I need anyway. I just need synchronization. Hence MegaCMD.

[MEGA Desktop App: Windows, Mac and Linux](https://mega.io/desktop#download)

```
wget https://mega.nz/linux/repo/openSUSE_Tumbleweed/x86_64/megasync-openSUSE_Tumbleweed.x86_64.rpm && sudo zypper in "$PWD/megasync-openSUSE_Tumbleweed.x86_64.rpm"
```

## File Manager Integration

[Thunar integration](https://mega.nz/linux/repo/openSUSE_Tumbleweed/x86_64/thunar-megasync-openSUSE_Tumbleweed.x86_64.rpm)

Seems pretty pointless. Just adds an option to right-click then upload to Mega.

# CMD Usage

Can run it with `mega-cmd-server` in the foreground. Which is fine. Not needed, tho, since any mega command will automatically start it.

### Login

```sh
mega-login klk@usa.com
```

### Setup Sync

```sh
mega-sync ~/storage-mega /sync
mega-sync
```

# Autostart

## ~/.config/autostart

Create `~/.config/autostart/megacmd.desktop`:

```ini
[Desktop Entry]
Type=Application
Name=MEGAcmd server
Exec=mega-cmd-server --do-not-log-to-stdout
NoDisplay=true
Terminal=false
```

Differences from the systemd service:

- **Starts only at graphical login.** A TTY-only or SSH login won't start it. That's fine for a desktop.
- **No restart if it crashes.** The service I gave earlier had `Restart=on-failure`. With autostart, the next `mega-*` command or your next login starts it again.

COSMIC already runs autostart entries as systemd units behind the scenes. Earlier, MEGAsync showed up as `app-megasync@autostart.service`. So you get logging in `journalctl --user` either way.

## systemd

You don't really need to start the server by hand. Any `mega-*` command starts it automatically if it isn't running. For a dependable start at login, run it as a systemd user service instead.

**User service:**

Stop the foreground server first (Ctrl+C) so two copies don't fight over the socket. Then create `~/.config/systemd/user/megacmd.service`:

```ini
[Unit]Description=MEGAcmd serverAfter=network-online.target[Service]ExecStart=/usr/bin/mega-cmd-serverRestart=on-failureRestartSec=10[Install]WantedBy=default.target
```

Enable it:

```sh
command -v mega-cmd-serversystemctl --user daemon-reloadsystemctl --user enable --now megacmdsystemctl --user status megacmd
```

If `command -v` prints a path other than `/usr/bin/mega-cmd-server`, put that path in `ExecStart`.

The login is saved in `~/.megaCmd/session`, so the service picks it up after a reboot without asking again. Once the sync shows up in `mega-sync`, send me the cloud path for the backup and I'll write the status-check script and the timer.
