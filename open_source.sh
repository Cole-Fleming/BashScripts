#!/bin/bash

SOURCE_DIR="$HOME/Documents"
DEST_DIR="$HOME/Documents/OpenSourceProjects"
KEYWORD="open-source"

mkdir -p "$DEST_DIR"

# Search and move
# loop through all folders in Source_dir
for dir in "$SOURCE_DIR"/*/; do
    folder_name=$(basename "$dir")

    #check if folder name contains the keyword
    if [[ "$folder_name" == *"$KEYWORD"* ]]; then
        mv "$dir" "$DEST_DIR"
        echo "Moved: $folder_name -> $DEST_DIR"
    fi
done
