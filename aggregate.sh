#!/bin/bash
set -e

# Output file
OUTPUT="master.m3u"
echo "#EXTM3U" > "$OUTPUT"

# URLs
URLS=(
  "https://iptv-org.github.io/iptv/index.m3u"
  "https://raw.githubusercontent.com/Free-TV/IPTV/master/playlist.m3u8"
  "https://i.mjh.nz/PlutoTV/all.m3u8"
  "https://i.mjh.nz/SamsungTVPlus/all.m3u8"
  "https://i.mjh.nz/Plex/all.m3u8"
)

# Download and append
for url in "${URLS[@]}"; do
  echo "Downloading $url..."
  # Fetch, remove any lines that exactly match #EXTM3U, and append
  curl -s "$url" | grep -v "^#EXTM3U" >> "$OUTPUT"
  echo "" >> "$OUTPUT" # Ensure there is a newline between files
done

echo "Aggregation complete."
