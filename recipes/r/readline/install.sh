#!/bin/bash
set -e -o pipefail -u

tar xzf "$ARCHIVE" --no-same-owner
cd "readline-$VERSION"
./configure --prefix="$PREFIX" --libdir="$PREFIX/lib" --with-curses CFLAGS="-g -O2 -std=gnu17"
make -j"$(nproc)" SHLIB_LIBS=-lncursesw
make install
# ncurses installs only ncursesw.pc, but readline.pc requires "ncurses".
sed -i 's/^Requires.private: ncurses$/Requires.private: ncursesw/' "$PREFIX/lib/pkgconfig/readline.pc"
