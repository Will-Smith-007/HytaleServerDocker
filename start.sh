#!/bin/sh
set -e

echo "Starting server setup..."

if [ ! -f "/hytale_server/Server/HytaleServer.jar" ]; then
    echo "No server files found. Starting automatic download with Hytale-Downloader..."
    ./hytale-downloader-linux-amd64
    # There is only a single zip file present, so wildcard is safe to use here.
    # shellcheck disable=SC2035
    unzip -o *.zip
    mv Assets.zip /hytale_server/Server
    echo "OAuth2 authentication and download completed successfully."
else
  echo "Server files already exists. Download was skipped."
fi

echo "Starting Hytale-Server..."

cd /hytale_server/Server
exec java \
    --enable-native-access=ALL-UNNAMED \
    -XX:AOTCache=HytaleServer.aot \
    -jar HytaleServer.jar \
    --assets Assets.zip \
    "$@"