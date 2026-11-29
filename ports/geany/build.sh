#!/usr/bin/env bash

NAME="geany"
VERSION="2.1"
TARBALL_URL="https://download.geany.org/geany-$VERSION.tar.gz"
DEPENDS=("gtk3" "glib")

configure() {
    ./configure --host=$TRIPLET --prefix=$PREFIX --with-sysroot=$SYSROOT --disable-python --disable-rpath --enable-static --enable-shared
}
