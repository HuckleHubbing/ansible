More details are in the Technical/Backup folder.

# Installation

**OpenSUSE:** Download the RPM from their site
**Fedora:** Default repos

# Configuration of a Backup

1. Add the prefix, K2 in the general duplicati settings.
2. Import the configuration. Turn off scheduled running.
3. Move the database file to /home/kevin/.config/Duplicati/
   + The file is probably *AltHDtoBackBlaze.sqlite*.
4. In the backup job's settings, go to the database section, and change whatever it's pointing to to the correct sqlite file. Hit **Save**.
5. Stay on the same screen and hit **Save & Repair** (otherwise it will not save without the repair option too)
6. Verify files. Should be all good.
7. Run a backup.

# TrayIcon / GUI

[Duplicati with Linux](https://docs.duplicati.com/platform-specific-guides/using-duplicati-with-linux)

1. Configure a backup.
2. When running Duplicati, the tray icon will show up.
3. Open Duplicati from the tray icon, or run the application from the app menu, same thing.
4. Add Duplicati to the startup apps.

# For the Server - Do Not Use

Do not enable the duplicati server. Ignore the duplicati-server, too. Run duplicati, by itself (there will be an app/.desktop file) added. Use that. Then set it to run on startup.

```
sudo systemctl enable duplicati
sudo systemctl start duplicati
ausearch -c 'duplicati-serve' --raw | audit2allow -M my-duplicatiserve
semodule -X 300 -i my-duplicatiserve.pp
sudo systemctl start duplicati
```
