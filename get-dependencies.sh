#!/bin/sh

set -eu

# upstream release to build; change both lines together to update
TAG=v0.2.0
COMMIT=5559cee99e904d5713ca65185b6ea43f34a34033

APPID=io.github.pkolaczk.Fclones

echo "Installing package dependencies..."
echo "---------------------------------------------------------------"
pacman -Syu --noconfirm --needed \
	adwaita-icon-theme \
	gtk4               \
	libadwaita         \
	librsvg            \
	rust

echo "Installing debloated packages..."
echo "---------------------------------------------------------------"
get-debloated-pkgs --add-common --prefer-nano

echo "Building fclones-gui $TAG..."
echo "---------------------------------------------------------------"
rm -rf ./fclones-gui
git clone --depth 1 --branch "$TAG" https://github.com/pkolaczk/fclones-gui ./fclones-gui
cd ./fclones-gui
if [ "$(git rev-parse HEAD)" != "$COMMIT" ]; then
	>&2 echo "ERROR: tag $TAG no longer points to $COMMIT"
	exit 1
fi
cargo build --release --locked -p fclones-gui

install -Dm755 ./target/release/fclones-gui /usr/bin/fclones-gui
install -Dm644 ./snap/gui/fclones-gui.png /usr/share/icons/hicolor/256x256/apps/$APPID.png
install -Dm644 ../$APPID.desktop /usr/share/applications/$APPID.desktop

echo "${TAG#v}" > "$HOME"/version
