#!/bin/bash
SOURCE_DIR="$HOME/Downloads"

#Define destination folders
declare -A DEST_DIRS=(
	["pdf"]="$HOME/Documents"
	["jpg"]="$HOME/Pictures"
        ["jpeg"]="$HOME/Pictures"
        ["png"]="$HOME/Pictures"
	["mp3"]="$HOME/Music"
	["mp4"]="$HOME/Videos"
	["txt"]="$HOME/Documents"
)

for file in "$SOURCE_DIR"/*; do
	if [ -f "$file" ]; then
		ext="${file##*.}" # Make lowercase
		ext="${ext,,}"
		dest="${DEST_DIRS[$ext]}"
		if [ -n "$dest" ]; then
			mv "$file" "$dest"/
			echo "Moved $file to $dest"
		fi
	fi
done
