#!/bin/sh -eux

cd ~/patches
DCS_DIR=~/.wine/drive_c/DCS_server

for file in [0-9][0-9]_* ; do
	[ "$file" = "${0##*/}" ] && continue
	case "$file" in
		*.patch) patch -d "$DCS_DIR" -i "$PWD/$file" -p0 --forward --batch --no-backup-if-mismatch -r - || true ;;
		*.py) python3 "$file" ;;
		*.sh) sh "$file" ;;
	esac
done
