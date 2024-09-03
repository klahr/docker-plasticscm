# Docker Plastic SCM

## Table of Contents
- [Description](#description)
- [Install](#install)
- [Supporting Encrypted Repositories](#supporting-encrypted-repositories)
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

## License
This project is licensed under the terms of the [GNU General Public License v2.0](https://www.gnu.org/licenses/old-licenses/gpl-2.0.en.html).

You should have received a copy of the GNU General Public License along with this project. If not, see [https://www.gnu.org/licenses/old-licenses/gpl-2.0.en.html](https://www.gnu.org/licenses/old-licenses/gpl-2.0.en.html).

## Maintainers
[~klahr](https://sr.ht/~klahr)
