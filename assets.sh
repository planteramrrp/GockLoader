#!/bin/bash

while IFS= read -r line; do magick assets/logo.png -filter point -resize $(identify -format "%wx%h\n" $line) $line; done < <(find . | grep "app_icon.*\.png")
while IFS= read -r line; do magick assets/logo.png -filter point -resize $(identify -format "%wx%h\n" $line) $line; done < <(find . | grep "/ic_.*\.png")
