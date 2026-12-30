#!/bin/sh
set -eu
: "${WATCOM:?Set WATCOM to your OpenWatcom installation}"
export WATCOM
export PATH="$WATCOM/binl64:$PATH"
export INCLUDE="$WATCOM/h"
cd "$(dirname "$0")"
mkdir -p build bin
cp src/room.c src/game.c src/GAME.H build/
(
    cd build
    wcl -bt=dos -0 -mt -l=com -os -s -k8192 -fe=ROOM.COM -fm=room.map room.c game.c
)
cp build/ROOM.COM bin/ROOM.COM
