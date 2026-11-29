#!/usr/bin/env bash

NAME="dosfstools"
VERSION="4.2" # dont actually know if this is 4.2
GIT_URL="https://github.com/dosfstools/dosfstools"
GIT_COMMIT="289a48b9cb5b3c589391d28aa2515c325c932c7a"

pre_configure() {
    ./autogen.sh || exit 1
}
