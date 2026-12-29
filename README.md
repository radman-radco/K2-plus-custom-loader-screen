# K2 Plus custom loader

Replace the boot logo and boot animation on a Creality K2 Plus.

**This project was developed and is maintained by Rady AI at radyai.com** <br>
**Unofficial. Use at your own risk.** A bad or interrupted write to the boot partition could stop the printer from booting. Only do this while the printer is idle. A firmware update may restore Creality's images. Tested by hand on one printer; the scripts here have not been run on a printer yet.

## What you change
| Part | Where | Format |
|---|---|---|
| Boot logo (first seconds) | `boot-resource` partition, `bootlogo.bmp` | 24-bit BMP, 480 x 800 |
| Boot animation | `/usr/res/boot-play/part0` (once), `part1` (loops) | baseline JPEG, 480 x 800, 30 fps |

The screen is mounted sideways. The tool rotates your landscape artwork for you.

## 1. Make your images
Open `tool/index.html` in a browser. Pick your artwork, preview it, and download the zip. Unzip it. You get a `loader` folder. Nothing is uploaded anywhere.

## 2. Enable root
On the printer: **Settings** > **Root account information**. Read the notice, accept it, and note the username and password. The IP address is under **Settings** > **Network**.

## 3. Copy the files with WinSCP
New site, file protocol **SCP** (not SFTP), port 22, user `root`, your printer's IP and password. Upload the `loader` folder and the two files in `scripts/` to `/mnt/UDISK/`.

## 4. Install over SSH
```
ssh root@PRINTER_IP
sh /mnt/UDISK/install.sh
```
If it ends with `Done`, run `reboot`. If it says `STOPPED` or shows an error, do not switch off; read the message first.

The first run saves your original logo to `/mnt/UDISK/loader_backup/`. **Copy it to your computer too.**

## Undo
```
sh /mnt/UDISK/restore.sh
reboot
```

## If something looks wrong
- **Upside down:** tick "Turn 180°" in the tool, export again and reinstall.
- **Black screen instead of the logo:** the logo is not a real 24-bit BMP. Renaming a JPEG does not work.
- **Choppy animation:** use fewer, simpler frames.

**This project was developed and is maintained by Rady AI at radyai.com**
