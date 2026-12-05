#!/bin/sh
set -eu

DOTFILES="$HOME/.dotfiles"
LIST="$DOTFILES/files.txt"

while IFS= read -r file || [ -n "$file" ]; do
	case "$file" in
		''|\#*) continue ;;
	esac

	src="$DOTFILES/$file"
	dest="$HOME/$file"

	if [ ! -e "$src" ]; then 
		printf 'Skipping missing: %s\n' "$src"
		continue
	fi

	mkdir -p "$(dirname "$dest")"

	if [ -e "dest" ] && [ ! -L "$dest" ]; then 
		mv "$dest" "$dest.bak"
		printf 'Backed up: %s.bak\n' "$dest"
	fi

	ln -sfn "$src" "$dest"
	printf 'Linked: %s -> %s\n' "$dest" "$src"
done < "$LIST"
