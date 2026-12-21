#!/bin/bash
set -e -o pipefail -u

tar xJf "$ARCHIVE" --no-same-owner
cd "gtk-$VERSION"
# X11 only: the Wayland backend requires xkbcommon, which cannot be built here.
# The cups print backend and colord would link host libraries with no recipe.
# The host python (gdbus-codegen, meson) must not load the registry expat, but
# the registry's own tools still need the other libraries.
LD_LIBRARY_PATH=$(printf '%s' "${LD_LIBRARY_PATH:-}" | tr ':' '\n' | grep -v '/expat/' | paste -sd: - || true)
export LD_LIBRARY_PATH
meson setup build --prefix="$PREFIX" --libdir=lib --buildtype=release --wrap-mode=nodownload \
    -Dx11_backend=true -Dwayland_backend=false -Dbroadway_backend=false \
    -Dxinerama=yes -Dprint_backends=file,lpr -Dcolord=no -Dcloudproviders=false \
    -Dtracker3=false -Dprofiler=false \
    -Dintrospection=false -Ddemos=false -Dexamples=false -Dtests=false \
    -Dinstalled_tests=false -Dgtk_doc=false -Dman=false
meson compile -C build
meson install -C build
