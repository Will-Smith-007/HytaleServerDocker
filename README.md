# Hytale Server Docker Container

## Description

[Hytale](https://hytale.com/) is a sandbox and RPG game that looks familiar to Minecraft.
This is an easy way to set up a fully operational Hytale server in a Docker container in under a minute.

## Requirements

- Docker installed
- Licensed Hytale account (To activate the server)
- [The Hytale Server has specific requirements that must be met](https://support.hytale.com/hc/en-us/articles/45326769420827-Hytale-Server-Manual#server-setup)

## Usage

Clone the repository and walk through the steps below.
If you are at the point where you need to authenticate after the server starts for the first time,
you will need to use the OAuth2 device flow.
Otherwise, it is not possible to authenticate.

### Build and Run

You need to build the image first with the following command:

```shell
docker build -t hytale-server .
```

Then run the container with the following command:

```shell
docker run -it -p 5520:5520/udp --name hytale hytale-server
```

Notice that the port `5520` is exposed with the UDP protocol.
It is not possible to use the TCP protocol.

You can also mount a volume to store the server data:

```shell
docker run -it \
  -p 5520:5520/udp \
  --name hytale \
  -v /home/Hytale/server-data:/hytale_server/Server \
  hytale-server
```

The container will save the server data within the path `/hytale_server/Server`.
Do not change this path, otherwise you will lose your data.

Additional Hytale server options can be passed to the container using the `--` separator like this:

```shell
docker run -it \
  -p 5520:5520/udp \
  --name hytale \
  -v /home/Hytale/server-data:/hytale_server/Server \
  hytale-server \
  --backup \
  --backup-dir /hytale_server/Server/Backup
```

Note the `--backup` and `--backup-dir` options, which originate from Hytale.
For more information about Hytale server options, visit the [Hytale Server Manual](https://support.hytale.com/hc/en-us/articles/45326769420827-Hytale-Server-Manual).