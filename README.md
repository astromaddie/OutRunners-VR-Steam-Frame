# OutRunners VR for Steam Frame

I put OutRunners on a curved screen with stereo depth during solo races. It spans 146° around you. The borders stay put when you turn your head, and the menus use the original wide picture.

## What you’ll need

Bring your own World arcade ROM set as `orunners.zip`, or use an `outrunners.assets` pack you made with the upstream port. The first start with a ZIP prepares the assets locally. Leave the archive in place.

Download [`OutRunners-VR-Steam-Frame-v0.1.0-installer.zip`](https://github.com/astromaddie/OutRunners-VR-Steam-Frame/releases) and `SHA256SUMS`. It includes the ARM64 program. I haven’t included any game data. In the download folder, run `sha256sum --ignore-missing -c SHA256SUMS` and check that the installer says `OK`. Extract the ZIP.

## Install on the Frame

Keep the game files outside `~/Games/FramePorts`. The installer links to them in place. In Desktop Mode, exit Steam completely. Open a terminal in the extracted folder, adjust the path below and run

```sh
bash install.sh --check
bash install.sh --rom "$HOME/Games/Arcade/orunners.zip"
```

The first command checks the download. The second installs to `~/Games/FramePorts/OutRunnersVR` and adds VR shortcuts to each signed-in Steam profile. Restart Steam and look in your library. To leave Steam’s files alone, add `--no-shortcut` and use the printed paths to add the scripts as non-Steam VR games. Choose Steam Linux Runtime 4 ARM64.

## Playing

Steer with the left stick. The right trigger accelerates and the left brakes. Use the bumpers to shift, Y for the radio and Menu to start or pause. Hold View for a second to recentre.

Your saves and settings live in `~/.local/share/OutRunnersVR`.

## Updates and removal

Close the game and Steam. Rerun the installer from a new download. It remembers your game paths. The previous program stays in a timestamped `.previous-*` folder. To roll back, move the new folder aside and rename that backup to `OutRunnersVR`. The installer also backs up any Steam files it changes.

To uninstall, remove the non-Steam shortcuts and the `OutRunnersVR` folder under `~/Games/FramePorts`. Keep your original game files and saves.

## Source

I based this on [cheviman/outrunners-port](https://github.com/cheviman/outrunners-port/tree/51dcffad09220c4c75a1fcac187355c7c2492b9f). See [the release source](https://github.com/astromaddie/OutRunners-VR-Steam-Frame/tree/release) for the build notes, patch and licences. The game and its assets belong to their respective owners.
