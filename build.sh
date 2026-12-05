#!/usr/bin/env bash
# Shortcut: ./build.sh [debug|release] is feuilletool build.
# Every other step: ./build/feuilletool <command> (help lists them).
cd "$(dirname "$0")" && mkdir -p build && formula build --emit-obj --collection trame=ext/gui_toolkit/src --collection vendor=ext/gui_toolkit/vendor tools/feuilletool -o build/feuilletool.o && cc -no-pie build/feuilletool.o -lm -ldl -lpthread -o build/feuilletool && rm -f build/feuilletool.o && exec ./build/feuilletool build "$@"
