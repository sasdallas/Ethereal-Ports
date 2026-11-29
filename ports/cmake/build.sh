#!/usr/bin/env bash

NAME="cmake"
VERSION="3.26.6"
TARBALL_URL="https://github.com/Kitware/CMake/releases/download/v$VERSION/cmake-$VERSION.tar.gz"
DEPENDS=("openssl" "libuv" "make" "bash")

configure() {
    cmake -S . -B build -GNinja --fresh --toolchain $CMAKE_CROSS \
        -DCMAKE_INSTALL_PREFIX=$PREFIX \
        -DCMAKE_USE_OPENSSL=ON \
        -DBUILD_TESTING=OFF \
        -DCMAKE_BUILD_TYPE=SHARED \
        -DCMAKE_USE_SYSTEM_LIBUV=ON \
        -DUNIX=ON \
        -DOPENSSL_ROOT_DIR=/usr \
        -DBUILD_SHARED_LIBS=ON \
        -DBUILD_STATIC_LIBS=OFF
}

build() {
    cmake --build build
}

install() {
    cmake --install build
}
