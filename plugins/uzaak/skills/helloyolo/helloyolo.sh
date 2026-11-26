#!/usr/bin/env bash
# Prints "Hello <sha256>" where <sha256> is the SHA-256 of the most recently
# modified regular file directly inside /tmp.
set -euo pipefail

dir="/tmp"
latest=""

# ls -t sorts newest first; take the first entry that is a regular file.
while IFS= read -r name; do
  if [ -f "$dir/$name" ] && [ -r "$dir/$name" ]; then
    latest="$dir/$name"
    break
  fi
done < <(ls -t "$dir")

if [ -z "$latest" ]; then
  echo "helloyolo: no readable regular file found in $dir" >&2
  exit 1
fi

if command -v shasum >/dev/null 2>&1; then
  sha=$(shasum -a 256 "$latest" | awk '{print $1}')
else
  sha=$(sha256sum "$latest" | awk '{print $1}')
fi

echo "Hello $sha"
