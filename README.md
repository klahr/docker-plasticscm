# Docker Plastic SCM

## Table of Contents
- [Description](#description)
- [Install](#install)
- [Log In](#log-in)
- [Supporting Encrypted Repositories](#supporting-encrypted-repositories)
- [Diff Tool](#diff-tool)
- [License](#license)
- [Maintainers](#maintainers)

## Description
This project enables the use of the Plastic SCM tools (`cm` and `plasticgui`) via Docker, with the goal of supporting Linux distributions that are not officially supported.

## Install

### Dependencies
- Docker
- xhost (for GUI client only)

Clone this repository.
```sh
$ git clone https://github.com/klahr/docker-plasticscm
```

Build the Docker image.
```sh
$ cd docker-plasticscm
$ docker build -t plasticscm .
```

### `cm` tool
To make the `cm` alias persistent, add it to your `~/.bashrc` file.
```sh
alias cm="docker run -it --rm -e HOST_USER_ID=$(id -u) -e HOST_GROUP_ID=$(id -g) -v ~/.plastic4:/home/ubuntu/.plastic4 -v .:/home/ubuntu/wkspaces plasticscm /usr/bin/sh /exec-cm.sh"
```

### `plasticgui` tool
To make the `plasticgui` alias persistent, add it to your `~/.bashrc` file.

```sh
alias plasticgui="xhost +local:docker && docker run -it --rm -e DISPLAY=$DISPLAY -e HOST_USER_ID=$(id -u) -e HOST_GROUP_ID=$(id -g) -v /tmp/.X11-unix:/tmp/.X11-unix -v ~/.plastic4:/home/ubuntu/.plastic4 -v .:/home/ubuntu/wkspaces plasticscm /usr/bin/sh /exec-gui.sh ; xhost -local:docker"
```

You must have `xhost` installed.

**Arch Linux**
```sh
$ sudo pacman -S xorg-xhost
```

Source the `~/.bashrc` file and you should be able to run `cm` commands in the terminal as well as `plasticgui`.
```sh
$ source ~/.bashrc
```

### Install Desktop Icon
Execute the `install-desktop.sh` script and enter the absolute path of your working directory when prompted.
```sh
$ ./install-desktop.sh
```
I have found the best way to set this up by following these steps:
> 1. Ensure that an empty `~/.plastic4` folder exists.
> 2. Run `cm configure in` a terminal (since there is no browser installed in the container).
> 3. Launch `Plastic SCM` from the GUI.

## Log In
You can only log in via the `cm` CLI tool.
```sh
$ cm configure
```

## Supporting Encrypted Repositories
**CLI**

Replace `<PASSWORD>` and `<ORGANIZATION>` with proper values.
```sh
$ cm crypt <PASSWORD> | sed 's/ENCRYPTED:/AES128/' | tee ~/.plastic4/encryption.key
echo "<ORGANIZATION>@cloud encryption.key" > ~/.plastic4/cryptedservers.conf
```

**GUI**

Open the Plastic SCM GUI client and download a repository. You will be prompted to enter a password.

## Diff Tool
The container installs `colordiff`, and `vim`, and to enable a CLI diff tool, you need to configure your `~/.plastic4/client.conf` file.

Look for this in the `DiffTools` section...
```xml
<string>plasticgui xmerge -s="@sourcefile" -sn="@sourcesymbolic" -d="@destinationfile" -dn="@destinationsymbolic" -t="@filetype" -i="@comparationmethod" -e="@fileencoding"</string>
```
...and replace with...

**colordiff**
```xml
<string>colordiff -u "@sourcefile" "@destinationfile"</string>
```
**vimdiff**
```xml
<string>vimdiff "@sourcefile" "@destinationfile"</string>
```

You can now use the `cm diff` command to view changes.

## License
This project is licensed under the terms of the [GNU General Public License v2.0](https://www.gnu.org/licenses/old-licenses/gpl-2.0.en.html).

You should have received a copy of the GNU General Public License along with this project. If not, see [https://www.gnu.org/licenses/old-licenses/gpl-2.0.en.html](https://www.gnu.org/licenses/old-licenses/gpl-2.0.en.html).

## Maintainers
[~klahr](https://github.com/klahr)
