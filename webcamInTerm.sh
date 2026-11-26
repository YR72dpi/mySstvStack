#!/bin/bash

if [ -z "$1" ]; then
    echo "Usage: $0 <fichier.jpg>"
    exit 1
fi

FILE="./images/$1"

trap 'echo; echo "Capture done"; exit 0'

while true; do
    ffmpeg -loglevel error \
        -f v4l2 \
        -input_format mjpeg \
        -video_size 320x240 \
        -i /dev/video0 \
        -frames:v 1 \
        -update 1 \
        -y "$FILE"

    clear
    jp2a --width=100 --colors --border "$FILE"

    sleep 3
# Appuie sur q pour valider l'image
    read -rsn1 -t 0.1 key

    if [ "$key" = "q" ]; then
        clear
        echo "Image capturée : $FILE"
        exit 0
    fi
done
