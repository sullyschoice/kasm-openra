#!/usr/bin/env bash
# Installs the official OpenRA release AppImages (Red Alert, Tiberian Dawn, Dune 2000)
# from https://github.com/OpenRA/OpenRA
set -ex

OPENRA_VERSION=${OPENRA_VERSION:-latest}
SCRIPT_PATH="$( cd "$(dirname "$0")" ; pwd -P )"

apt-get update
apt-get install -y --no-install-recommends \
        ca-certificates \
        curl \
        libgl1 \
        libopenal1 \
        libx11-6 \
        libxcursor1 \
        libxi6 \
        libxrandr2 \
        libxss1 \
        zenity

if [ "$OPENRA_VERSION" = "latest" ]; then
    URL="https://github.com/OpenRA/OpenRA/releases/latest/download"
else
    URL="https://github.com/OpenRA/OpenRA/releases/download/${OPENRA_VERSION}"
fi

mkdir -p /opt/openra $HOME/Desktop

install_mod() {
    local id=$1 name=$2 asset=$3 tmp
    tmp=$(mktemp -d)
    curl -fsSL --retry 5 --connect-timeout 20 --speed-limit 10000 --speed-time 30 --retry-all-errors -o "$tmp/$asset" "$URL/$asset"
    chmod +x "$tmp/$asset"
    # FUSE isn't available in Kasm sessions, so run from the extracted copy
    (cd "$tmp" && "./$asset" --appimage-extract > /dev/null)
    mv "$tmp/squashfs-root" "/opt/openra/$id"
    rm -rf "$tmp"
    # Fails the build if the release layout changes
    test -x "/opt/openra/$id/AppRun"
    test -x "/opt/openra/$id/usr/lib/openra/OpenRA"

    cat > "/usr/share/applications/openra-$id.desktop" <<DESKTOP
[Desktop Entry]
Type=Application
Name=OpenRA - $name
Comment=Real-time strategy
Exec=/opt/openra/launcher.sh $id
Icon=/opt/openra/$id/usr/share/icons/hicolor/256x256/apps/openra-$id.png
Terminal=false
Categories=Game;StrategyGame;
DESKTOP
    install -m 755 "/usr/share/applications/openra-$id.desktop" "$HOME/Desktop/openra-$id.desktop"
}

install_mod ra "Red Alert" OpenRA-Red-Alert-x86_64.AppImage
install_mod cnc "Tiberian Dawn" OpenRA-Tiberian-Dawn-x86_64.AppImage
install_mod d2k "Dune 2000" OpenRA-Dune-2000-x86_64.AppImage

install -m 755 "$SCRIPT_PATH/launcher.sh" /opt/openra/launcher.sh
chmod -R a+rX /opt/openra

apt-get clean
rm -rf /var/lib/apt/lists/*
