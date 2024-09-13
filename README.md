# Docker Plastic SCM

## Table of Contents
- [Description](#description)
- [Install](#install)
- [Supporting Encrypted Repositories](#supporting-encrypted-repositories)
- [Diff Tool](#diff-tool)
- [License](#license)
- [Maintainers](#maintainers)

## Description
This project enables the use of the Plastic SCM cm tool via Docker, with the goal of supporting Linux distributions that are not officially supported.

## Install
Clone this repository.
```sh
$ git clone https://git.sr.ht/~klahr/docker-plasticscm
```

Build the Docker image.
```sh
$ docker build -t plasticscm-cli .
```

Add `cm` as an `alias` by placing this in your `~/.bashrc` file to make it persistent.
```sh
alias cm="docker run -it --rm -e HOST_USER_ID=$(id -u) -e HOST_GROUP_ID=$(id -g) -v ~/.plastic4:/root/.plastic4 -v .:/workspace plasticscm-cli"
```

You should now be able to run `cm` commands in the terminal.

## Supporting Encrypted Repositories
Replace <PASSWORD> and <ORGANIZATION> with proper values.
```sh
cm crypt <PASSWORD> | sed 's/ENCRYPTED: //' | sudo tee ~/.plastic4/encryption.key
echo "<ORGANIZATION>@cloud encryption.key" > ~/.plastic4/cryptedservers.conf
```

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

You can now use the `cm diff` command to view the changes.

## License
This project is licensed under the terms of the [GNU General Public License v2.0](https://www.gnu.org/licenses/old-licenses/gpl-2.0.en.html).

You should have received a copy of the GNU General Public License along with this project. If not, see [https://www.gnu.org/licenses/old-licenses/gpl-2.0.en.html](https://www.gnu.org/licenses/old-licenses/gpl-2.0.en.html).

## Maintainers
[~klahr](https://sr.ht/~klahr)
