#!/bin/sh
# The files that make the system use slate-files-portal have to agree with each
# other and with the binary: a wrong name here means the desktop's own dialog,
# with no error anywhere.
set -eu
src="${SLATE_FILES_SOURCE_DIR:?}"
data="$src/data/portal"
main="$src/src/slate/portal/main.cpp"
fail=0
check() {
    if ! grep -qF -- "$2" "$1"; then
        echo "$1 lacks: $2"
        fail=1
    fi
}

name=org.freedesktop.impl.portal.desktop.slatefiles

# The name on the bus is the same everywhere.
check "$main" "\"$name\""
check "$data/slate-files.portal" "DBusName=$name"
check "$data/$name.service.in" "Name=$name"
check "$data/slate-files-portal.service.in" "BusName=$name"
check "$data/$name.service.in" "SystemdService=slate-files-portal.service"

# Both portals are offered, and the preference names this backend first with
# the desktop's after it: a broken Slate dialog must fall back, never fail.
check "$data/slate-files.portal" "org.freedesktop.impl.portal.FileChooser"
check "$data/slate-files.portal" "org.freedesktop.impl.portal.AppChooser"
check "$data/portals.conf" "org.freedesktop.impl.portal.FileChooser=slate-files;kde"
check "$data/portals.conf" "org.freedesktop.impl.portal.AppChooser=slate-files;kde"
# The stock list's lines are kept: this file replaces it.
check "$data/portals.conf" "org.freedesktop.impl.portal.Secret=kwallet"
check "$data/portals.conf" "org.freedesktop.impl.portal.Settings=kde;gtk"

# Apps go to the portal, and the backend never to itself.
check "$data/60-slate-file-dialogs.conf" "PLASMA_INTEGRATION_USE_PORTAL=1"
check "$data/slate-files-portal.service.in" "Environment=PLASMA_INTEGRATION_USE_PORTAL=0"
check "$main" 'qputenv("PLASMA_INTEGRATION_USE_PORTAL", "0")'

# A file no app opens goes to the Slate dialog, and that app stays out of menus.
open="$data/org.slate.files.openwith.desktop.in"
check "$open" "MimeType=application/octet-stream;"
check "$open" "NoDisplay=true"
check "$open" "--open-with %U"
check "$src/src/slate/menu/menuactions.cpp" "org.slate.files.openwith"

# The package takes every one of them: dh_missing fails on the rest.
rules="$src/debian/rules"
check "$rules" "usr/lib/environment.d"
check "$rules" "usr/libexec"
check "$rules" "usr/share/xdg-desktop-portal"
check "$rules" "etc/xdg"

# The test that drives the portal over a bus has to be able to run.
check "$src/debian/control" "dbus-daemon"

if [ "$fail" != 0 ]; then
    exit 1
fi
echo ok
