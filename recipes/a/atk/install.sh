#!/bin/bash
set -e -o pipefail -u

tar xJf "$ARCHIVE" --no-same-owner
# Since 2.46 ATK ships inside at-spi2-core, together with the atk-bridge that
# GTK links against. Building the whole module keeps the two in step.
cd "at-spi2-core-$VERSION"
# The host python runs build generators and must not load the registry expat.
unset LD_LIBRARY_PATH
meson setup build --wrap-mode=nodownload --prefix="$PREFIX" --libdir=lib --buildtype=release \
    -Dintrospection=disabled -Ddocs=false -Dx11=disabled
meson compile -C build
meson install -C build
