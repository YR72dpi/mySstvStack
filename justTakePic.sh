#!/bin/bash

if [ -z "$1" ]; then
    echo "Usage: $0 <fichier.jpg>"
    exit 1
fi

FILE="./images/$1"

trap 'echo; echo "Capture done"; exit 0'

ffmpeg -loglevel error  \
-f v4l2 \
-input_format mjpeg \
-video_size 320x240 \
-i /dev/video0 \
-ss 1 \
-frames:v 1 \
-update 1 \
-y "$FILE"

