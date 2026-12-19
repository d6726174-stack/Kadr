#!/bin/bash
set -euo pipefail
export DEBIAN_FRONTEND=noninteractive
sed -i 's/bookworm/trixie/g' /etc/apt/sources.list.d/debian.sources
apt-get update -qq
apt-get -y --no-install-recommends dist-upgrade
apt-get install -y --no-install-recommends curl ca-certificates
cat /etc/debian_version
grep -q '^13\.' /etc/debian_version
mkdir /dist
cd /dist
curl -fL --retry 3 -O https://github.com/d6726174-stack/Kadr/releases/download/v0.24.6-kadr.1/kadr_0.24.6-1_amd64.deb
echo '491e3e8b59223b6dc5cfe4d75ff68832851f5d3610a0b5181c7bd24fdde555ef  kadr_0.24.6-1_amd64.deb' | sha256sum -c -
bash /src/packaging/kadr/test.sh deb
mkdir /src/dist
cp *.deb /src/dist/
dpkg-deb -x *.deb tree
tar -C tree -cf /src/dist/tree.tar usr
