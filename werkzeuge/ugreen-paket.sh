#!/usr/bin/env bash
# Baut die Pakete (.upk) für das UGREEN App Center aus ugreen/ (motom001/dms#181). Braucht Docker auf amd64.
#
#   werkzeuge/ugreen-paket.sh <version> [build-nummer] [zielordner]
#
# Die Build-Nummer muss bei jedem weiteren Paket derselben Version steigen, sonst nimmt UGREEN es nicht an.
#
# UGREEN erlaubt im mittleren Teil der Version höchstens 99. Aus Ablago 0.355.1, Build 1 wird darum 0.3.55.0101:
# Die Nebenversion verteilt sich auf zwei Stellen, der Patch steht in den Hundertern der Build-Nummer.
# So steigt die Nummer mit jeder Version von Ablago weiter, auch über 1.0 hinaus.
set -euo pipefail
V="${1:?Version, z. B. 0.355.1}"
BUILD="${2:-1}"
cd "$(dirname "$0")/.."
ZIEL="${3:-ugreen-pakete}"
[[ "$V" =~ ^(0|[1-9][0-9]?)\.(0|[1-9][0-9]{0,3})\.(0|[1-9][0-9]?)$ ]] || { echo "Version $V ist keine Release-Nummer"; exit 2; }
APPV="${BASH_REMATCH[1]}.$((BASH_REMATCH[2] / 100)).$((BASH_REMATCH[2] % 100))"
PATCH="${BASH_REMATCH[3]}"
[[ "$BUILD" =~ ^[1-9][0-9]?$ ]] || { echo "Build-Nummer $BUILD: erwartet 1 bis 99"; exit 2; }
APPBUILD=$((PATCH * 100 + BUILD))

# Werkzeug von UGREEN, https://developer.ugnas.com/de/doc/tools/ugcli – mit fester Prüfsumme.
UGCLI=1.1.0.31
UGCLI_SHA=1156e7d5a980cfad4bd6f3bc08f09fd14918f2ae8a7e6632e8e052d24a87b3b6
DEBIAN=debian:12@sha256:1d04200c2ece1d4d75a2a6f8e11ebce7d86a2ae28b34bb2c9cbb3ee9f4953e75

arbeit=$(mktemp -d)
trap 'rm -rf "$arbeit"' EXIT
curl -fsSL --retry 5 --retry-all-errors --connect-timeout 30 -o "$arbeit/ugcli" \
  "https://osswaf.ugnas.com/pro/ugcli/download/ugcli-v$UGCLI-linux-amd64"
echo "$UGCLI_SHA  $arbeit/ugcli" | sha256sum -c -
chmod 0755 "$arbeit/ugcli"

app="$arbeit/app"
mkdir -p "$app/rootfs_common"
sed "s/{{APPVERSION}}/$APPV/g; s/{{VERSION}}/$V/g" ugreen/project.yaml > "$app/project.yaml"
sed "s/{{VERSION}}/$V/g" ugreen/rootfs_common/docker-compose.yaml > "$app/rootfs_common/docker-compose.yaml"
cp ugreen/rootfs_common/icon.png "$app/rootfs_common/icon.png"

bild="ghcr.io/motom001/dms-komplett:$V"
# amd64 zuletzt: Danach zeigt das Tag hier auf das Image, das zu diesem Rechner passt (für probe.sh).
for arch in arm64 amd64; do
  mkdir -p "$app/rootfs_$arch/images"
  tar="$app/rootfs_$arch/images/dms-komplett.tar"
  docker pull -q --platform "linux/$arch" "$bild"
  docker save --platform "linux/$arch" -o "$tar" "$bild"
  # UGREEN verlangt genau ein Tag je tar, und die Architektur muss stimmen.
  tar -xOf "$tar" manifest.json | jq -e --arg b "$bild" 'length == 1 and .[0].RepoTags == [$b]' >/dev/null \
    || { echo "::error::$arch: tar enthält nicht genau das Tag $bild"; exit 1; }
  ist=$(tar -xOf "$tar" "$(tar -xOf "$tar" manifest.json | jq -r '.[0].Config')" | jq -r .architecture)
  [ "$ist" = "$arch" ] || { echo "::error::tar für $arch enthält $ist"; exit 1; }
done
find "$app" -type d -exec chmod 0755 {} +
find "$app" -type f -exec chmod 0644 {} +

# Ohne Netz und nur mit dem Paketordner: ugcli ist ein fertiges Programm von UGREEN.
docker run --rm --network none --user "$(id -u):$(id -g)" -e HOME=/tmp \
  -v "$app:/w" -v "$arbeit/ugcli:/usr/local/bin/ugcli:ro" -w /w "$DEBIAN" \
  sh -c "ugcli check && ugcli pack --build $APPBUILD --arch all"

mkdir -p "$ZIEL"
cp "$app"/build_dir/pkgs/upk/*.upk "$ZIEL/"
[ "$(find "$ZIEL" -name '*.upk' | wc -l)" -ge 2 ] || { echo "::error::Es fehlt ein Paket (amd64 und arm64 erwartet)"; exit 1; }
(cd "$ZIEL" && sha256sum ./*.upk > SHA256SUMS && ls -lh)
