#!/bin/bash
set -e -o pipefail -u

tar xJf "$ARCHIVE" --no-same-owner
cd "vte-$VERSION"
# The host python (gdbus-codegen, meson) must not load the registry expat, but
# the registry's own tools still need the other libraries.
LD_LIBRARY_PATH=$(printf '%s' "${LD_LIBRARY_PATH:-}" | tr ':' '\n' | grep -v '/expat/' | paste -sd: - || true)
export LD_LIBRARY_PATH
meson setup build --prefix="$PREFIX" --libdir=lib --buildtype=release --wrap-mode=nodownload \
    -Dgtk3=true -Dgtk4=false -Dgir=false -Dvapi=false -Ddocs=false \
    -Dgnutls=false -Dicu=false -D_systemd=false
meson compile -C build
meson install -C build
