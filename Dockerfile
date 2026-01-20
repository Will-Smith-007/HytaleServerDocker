FROM alpine:3.23.2 AS download
LABEL authors="Will_Smith_007"

RUN apk add --no-cache wget unzip

WORKDIR /hytale_server

RUN wget -O hytale.zip "https://downloader.hytale.com/hytale-downloader.zip" && \
    unzip hytale.zip -d /hytale_server && \
    rm hytale.zip && \
    rm hytale-downloader-windows-amd64.exe && \
    rm QUICKSTART.md

FROM eclipse-temurin:25-noble
LABEL authors="Will_Smith_007"
COPY --from=download /hytale_server /hytale_server

RUN apt-get update && apt-get install -y unzip

WORKDIR /hytale_server
COPY start.sh /hytale_server/start.sh
RUN chmod +x /hytale_server/start.sh && mkdir -p /hytale_server/Server/Backup

# Hytale requires UDP communication on port 5520.
EXPOSE 5520/udp
ENTRYPOINT ["/hytale_server/start.sh"]