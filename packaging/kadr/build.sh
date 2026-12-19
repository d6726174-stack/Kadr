#!/bin/bash
set -euo pipefail
export PATH="/opt/rust/bin:$PATH" DEBIAN_FRONTEND=noninteractive
apt-get update -qq
apt-get install -y --no-install-recommends build-essential pkg-config git curl ca-certificates libxkbcommon-dev libwayland-dev libx11-dev libxrandr-dev libxi-dev libgl1-mesa-dev libgtk-3-dev cmake clang lld
git config --global --add safe.directory /src
export CARGO_PROFILE_RELEASE_LTO=off CARGO_PROFILE_RELEASE_CODEGEN_UNITS=64 CARGO_PROFILE_RELEASE_OPT_LEVEL=1
export RUSTFLAGS="-C link-arg=-fuse-ld=lld"
cargo --version
cargo build --locked --release -j 3 -p photocraft --bin photocraft
mkdir -p dist
install -Dm755 target/release/photocraft stage/usr/bin/kadr
strip stage/usr/bin/kadr
ldd stage/usr/bin/kadr
install -Dm644 assets/app-icon/kadr-256.png stage/usr/share/icons/hicolor/256x256/apps/kadr.png
install -Dm644 packaging/kadr/kadr.desktop stage/usr/share/applications/kadr.desktop
install -Dm644 -t stage/usr/share/licenses/kadr LICENSE-MIT LICENSE-APACHE NOTICE ATTRIBUTION.md assets/fonts/OFL-*.txt
tar -C stage -cf dist/tree.tar usr
install -Dm644 packaging/kadr/control stage/DEBIAN/control
dpkg-deb -Zzstd --build --root-owner-group stage dist/kadr_0.24.6-1_amd64.deb

