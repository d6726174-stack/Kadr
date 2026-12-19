#!/bin/bash
set -euo pipefail
if [[ $1 == deb ]]; then
  apt-get update -qq
  DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends /dist/*.deb xvfb xauth xdotool mesa-vulkan-drivers libgl1-mesa-dri fonts-dejavu-core
else
  pacman -Syu --noconfirm --needed xorg-server-xvfb xorg-xauth xdotool vulkan-swrast mesa ttf-dejavu
  useradd -m builder
  cp /scripts/PKGBUILD /dist/tree.tar /home/builder/
  cd /home/builder
  runuser -u builder -- makepkg --nodeps
  pacman -U --noconfirm ./*.pkg.tar.zst
  cp ./*.pkg.tar.zst /dist/
fi
kadr --version
export XDG_RUNTIME_DIR=$(mktemp -d)
export DISPLAY=:98
Xvfb :98 -screen 0 1600x1000x24 -nolisten tcp &
sleep 2
kadr &
pid=$!
trap 'kill "$pid" 2>/dev/null || true' EXIT
timeout 90 xdotool search --sync --onlyvisible --pid "$pid" getwindowname
sleep 5
kill -0 "$pid"

