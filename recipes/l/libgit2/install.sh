#!/bin/bash
set -e -o pipefail -u

tar xzf "$ARCHIVE" --no-same-owner
# The host cmake and its libcurl must not load the OpenSSL this recipe links.
unset LD_LIBRARY_PATH
cmake -S "libgit2-$VERSION" -B build -DCMAKE_INSTALL_LIBDIR=lib \
    -DCMAKE_INSTALL_PREFIX="$PREFIX" -DCMAKE_BUILD_TYPE=Release \
    -DBUILD_TESTS=OFF -DBUILD_CLI=OFF -DUSE_HTTPS=OpenSSL
cmake --build build -j"$(nproc)"
cmake --install build
