<!-- markdownlint-disable MD013 -->

# MyPod Installers

Flutter supports multiple platform targets. Flutter based apps can run
native on Android, iOS, Linux, MacOS, and Windows, as well as directly
in a browser from the web. Flutter functionality is essentially
identical across all platforms so the experience across different
platforms will be very similar.

Visit the
[CHANGELOG](https://github.com/anusii/mypod/blob/dev/CHANGELOG.md)
for the latest updates.

Run the app online: [**web**](https://mypod.solidcommunity.au).

Download the latest version:

+ **Android**
  [apk](https://solidcommunity.au/installers/mypod.apk);

+ **GNU/Linux**
  [deb](https://solidcommunity.au/installers/mypod_amd64.deb) or
  [snap](https://solidcommunity.au/installers/mypod_amd64.snap) or
  [zip](https://solidcommunity.au/installers/mypod-linux.zip);
+ **macOS**
  [dmg](https://solidcommunity.au/installers/mypod-macos.dmg) or
  [zip](https://solidcommunity.au/installers/mypod-macos.zip);
+ **Windows**
  [exe](https://solidcommunity.au/installers/mypod-windows-inno.exe) or
  [zip](https://solidcommunity.au/installers/mypod-windows.zip).

## Prerequisite

There are no specific prerequisites for installing and running the
app.

## Android

You can side load the latest version of the app by downloading the
[installer](https://solidcommunity.au/installers/mypod.apk)
through your Android device's browser. This will download the app to
your Android device. Then visit the Downloads folder (choosing the
menu option in the browser) where you can click on the
`mypod.apk` file. Your browser will ask if you would like to
installing the app locally.

## Linux

### Deb Install for Debian/Ubuntu

Download
[mypod_amd64.deb](https://solidcommunity.au/installers/mypod_amd64.deb)
and install:

```bash
wget https://solidcommunity.au/installers/mypod_amd64.deb -O mypod_amd64.deb
sudo dpkg --install mypod_amd64.deb
```

### Linux Snap Install

Download
[mypod_amd64.snap](https://solidcommunity.au/installers/mypod_amd64.snap)
and install:

```bash
wget https://solidcommunity.au/installers/mypod_amd64.snap -O mypod_amd64.snap
sudo snap install --dangerous mypod_amd64.snap
```

### Linux Zip Install

Download
[mypod-linux.zip](https://solidcommunity.au/installers/mypod-linux.zip)

To try it out:

```bash
wget https://solidcommunity.au/installers/mypod-linux.zip -O mypod-linux.zip
unzip mypod-linux.zip -d mypod
./mypod/mypod
```

To install for the local user and to make it known to GNOME and KDE
with a desktop icon for their desktop (which is automatically done
using the deb or snap installations), begin by downloading the **zip**
and installing that into a local folder:

```bash
unzip mypod-linux.zip -d ${HOME}/.local/share/mypod
```

Then set up your local installation (only required once):

```bash
ln -s ${HOME}/.local/share/mypod/mypod ${HOME}/.local/bin/
wget https://raw.githubusercontent.com/anusii/mypod/dev/installers/app.desktop -O ${HOME}/.local/share/applications/mypod.desktop
sed -i "s/USER/$(whoami)/g" ${HOME}/.local/share/applications/mypod.desktop
mkdir -p ${HOME}/.local/share/icons/hicolor/512x512/apps/
wget https://github.com/anusii/mypod/raw/dev/assets/images/app_icon_square.png -O ${HOME}/.local/share/icons/hicolor/512x512/apps/mypod.png
```

To install for any user on the computer:

```bash
sudo unzip mypod-linux.zip -d /opt/mypod
sudo ln -s /opt/mypod/mypod /usr/local/bin/
wget https://raw.githubusercontent.com/anusii/mypod/dev/installers/app.desktop -O ${HOME}/usr/local/share/applications/mypod.desktop
wget https://github.com/anusii/mypod/raw/dev/assets/images/app_icon_square.png -O ${HOME}/use/local/share/icons/mypod.png
```

Once installed you can run the app from the GNOME desktop through
Alt-F2 and type `mypod` then Enter.

## macOS

### macOS Zip Install

Download
[mypod-macos.zip](https://solidcommunity.au/installers/mypod-macos.zip).

Open the downloaded file on your Mac. Then, holding the Control key
click on the app icon to display a menu. Choose `Open`. Then accept
the warning (or give permission to install the app) to then run the
app. The app should run without the warning next time.

## Web -- No Installation Required

No installer is required for a browser based experience of
MyPod. Simply visit
[https://mypod.solidcommunity.au](https://mypod.solidcommunity.au).

Also, your Web browser will provide an option in its menus to install
the app locally, which can add an icon to your home screen to start
the web-based app directly.

## Windows

### Windows Self Extracting Archive

Download and run the self extracting archive
[mypod-windows-inno.exe](https://solidcommunity.au/installers/mypod-windows-inno.exe)
to self install the app on Windows.
