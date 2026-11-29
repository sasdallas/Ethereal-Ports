#!/usr/bin/env bash

NAME="apr"
VERSION="1.7.6"
TARBALL_URL=""

configure() {
    ./configure --host=$TRIPLET --prefix=$PREFIX --with-installbuilddir=/usr/share/apr-1/build --disable-static
}
