#!/bin/sh

set -eu

ARCH=$(uname -m)
VERSION=$(cat "$HOME"/version)
APPID=io.github.pkolaczk.Fclones
export ARCH VERSION
export OUTPATH=./dist
export ADD_HOOKS="self-updater.hook"
export UPINFO="gh-releases-zsync|${GITHUB_REPOSITORY%/*}|${GITHUB_REPOSITORY#*/}|latest|*$ARCH.AppImage.zsync"
export ICON=/usr/share/icons/hicolor/256x256/apps/$APPID.png
export DESKTOP=/usr/share/applications/$APPID.desktop
export DEPLOY_OPENGL=1

# Deploy dependencies
quick-sharun /usr/bin/fclones-gui

# the app's buttons use Adwaita symbolic icons, bundle them for non-GNOME hosts
mkdir -p ./AppDir/share/icons/Adwaita
cp -r /usr/share/icons/Adwaita/index.theme \
	/usr/share/icons/Adwaita/symbolic ./AppDir/share/icons/Adwaita
# upstream asks for edit-symbolic, which current Adwaita calls document-edit-symbolic
cp ./AppDir/share/icons/Adwaita/symbolic/actions/document-edit-symbolic.svg \
	./AppDir/share/icons/Adwaita/symbolic/actions/edit-symbolic.svg

# Turn AppDir into AppImage
quick-sharun --make-appimage

# Fail the build if the app does not stay running
quick-sharun --test ./dist/*.AppImage
