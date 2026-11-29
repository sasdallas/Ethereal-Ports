#!/usr/bin/env bash

NAME="patch"
VERSION="2.5.9"
TARBALL_URL="https://ftpmirror.gnu.org/gnu/patch/patch-$VERSION.tar.gz"

configure() {
    ./configure --host=$TRIPLET --prefix=$PREFIX --with-sysroot=$SYSROOT ac_cv_have_decl_mktemp=n ac_cv_have_mktemp=n
    sed -i "s/HAVE_MKTEMP/HAVENT_MKTEMP/g" config.h
}

install() {
    make prefix=$SYSROOT/$PREFIX/ install
}
