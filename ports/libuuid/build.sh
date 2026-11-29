#!/usr/bin/env bash
# taken from Astral: https://github.com/Mathewnd/Astral/blob/rewrite/recipes/libuuid

NAME="libuuid"
VERSION="2.41.1"
TARBALL_URL="https://github.com/util-linux/util-linux/archive/refs/tags/v${VERSION}.tar.gz"
BUILD_DIR="util-linux-${VERSION}"

pre_configure() {
    ./autogen.sh

    sed -i "s/irix/ethereal/" config/config.sub
    
    # replace the dgux*)\nversion_type block with ethereal
    # as with the haiku*) block to make lt_cv_deplibs_check_method=pass_all true for ethereal
    sed -i '$!N; s/dgux\*)\(.*\n.*version_type\)/ethereal*)\1/; P; D' configure
    sed -i '$!N; s/haiku\*)\(.*\n.*lt_cv_deplibs_check_method\)/ethereal*)\1/; P; D' configure
}

configure() {
    ./configure --host=$TRIPLET --prefix=$PREFIX --enable-libuuid --disable-all-programs --enable-po --disable-nls --disable-static
}

install() {
    make DESTDIR=$SYSROOT install
    mv -v $SYSROOT/lib/* $SYSROOT/$PREFIX/lib/
    rm -r "$SYSROOT/lib/"
    rm $SYSROOT/$PREFIX/lib/libuuid.so{,.1}
	ln -sv libuuid.so.1.3.0 ${SYSROOT}/${PREFIX}/lib/libuuid.so.1
	ln -sv libuuid.so.1 ${SYSROOT}/${PREFIX}/lib/libuuid.so
}
