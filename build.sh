#!/bin/sh
# Build TetherProxy for Windows from Linux.
# Needs mingw-w64 cross toolchains:
#   gcc-mingw-w64-x86-64 binutils-mingw-w64-x86-64
#   gcc-mingw-w64-i686   binutils-mingw-w64-i686
set -e
mkdir -p dist
LIBS="-lwininet -liphlpapi -ladvapi32 -lcomctl32 -lgdi32 -luser32 -lshell32"

if command -v x86_64-w64-mingw32-gcc >/dev/null 2>&1; then
  x86_64-w64-mingw32-windres res.rc -O coff -o res64.o
  x86_64-w64-mingw32-gcc -O2 -s -municode -mwindows tetherproxy.c res64.o \
    -o dist/TetherProxy-x64.exe $LIBS
  echo "built dist/TetherProxy-x64.exe"
else
  echo "skip x64: x86_64-w64-mingw32-gcc not found"
fi

if command -v i686-w64-mingw32-gcc >/dev/null 2>&1; then
  i686-w64-mingw32-windres res.rc -O coff -o res32.o
  i686-w64-mingw32-gcc -O2 -s -municode -mwindows tetherproxy.c res32.o \
    -o dist/TetherProxy-x86.exe $LIBS
  echo "built dist/TetherProxy-x86.exe"
else
  echo "skip x86: i686-w64-mingw32-gcc not found"
fi
