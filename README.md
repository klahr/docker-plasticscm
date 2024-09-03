# Docker Plastic SCM

## Table of Contents
- [Description](#description)
- [Install](#install)
- [Supporting Encrypted Repositories](#supporting-encrypted-repositories)
- [Maintainers](#maintainers)

## Description
This project enables the use of the Plastic SCM cm tool via Docker, with the goal of supporting Linux distributions that are not officially supported.

## Install
Clone this repository.
```
$ git clone https://git.sr.ht/~klahr/docker-plasticscm
```

Build the Docker image.
```
$ docker build -t plasticscm-cli .
```

Add `cm` as an `alias` by placing this in your `~/.bashrc` file to make it persistent.
```sh
alias cm="docker run -it --rm -e HOST_USER_ID=$(id -u) -e HOST_GROUP_ID=$(id -g) -v ~/.plastic4:/root/.plastic4 -v .:/workspace plasticscm-cli"
```

You should now be able to run `cm` commands in the terminal.

## Supporting Encrypted Repositories
Replace <PASSWORD> and <ORGANIZATION> with proper values.
```
cm crypt <PASSWORD> | sed 's/ENCRYPTED: //' | sudo tee ~/.plastic4/encryption.key
echo "<ORGANIZATION>@cloud encryption.key" > ~/.plastic4/cryptedservers.conf
```

## Maintainers
[~klahr](https://sr.ht/~klahr)
