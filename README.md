# Synthetiq Global IPTV Master

This repository automatically aggregates the largest open-source and community IPTV playlists in the world into a single `master.m3u` file.

## Features
- **Auto-Updating**: A GitHub Action runs every single day at midnight to fetch the latest channels and update `master.m3u`.
- **Massive Scale**: Combines `iptv-org`, `Free-TV`, and massive FAST community scrapes (PlutoTV, SamsungTVPlus, Plex) into one unified list.
- **Zero Maintenance**: Once you link the raw URL of `master.m3u` in your application, you will never have to update the link again.

## Usage
Simply point your IPTV player or `Synthetiq Live` app to the raw URL of `master.m3u` in this repository!
