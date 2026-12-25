#!/data/data/com.termux/files/usr/bin/bash
set -e
pkg install -y python git
DIR="$(dirname "$(realpath "$0")")"
# remove any old symlink first, so the launcher is never written through it onto ocl.py
rm -f "$PREFIX/bin/ocl"
printf '#!%s/bin/sh\nexec python "%s/ocl.py" "$@"\n' "$PREFIX" "$DIR" > "$PREFIX/bin/ocl"
chmod +x "$PREFIX/bin/ocl"
echo "Done. Run: ocl"
