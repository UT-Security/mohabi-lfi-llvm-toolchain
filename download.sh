#!/bin/sh

if [ ! -d lfi-runtime ]; then
    git clone https://github.com/lfi-project/lfi-runtime -b master && \
    cd lfi-runtime && \
    git apply ../patches/lfi-runtime-getpid.patch && \
    cd ../
fi

if [ ! -d llvm-project ]; then
    git clone https://github.com/lfi-project/llvm-project --depth 1 -b lfi/aarch64-large && \
    cd llvm-project && \
    git apply ../patches/llvm-project-lfi-vendor-triple.patch && \
    git apply ../patches/llvm-project-sandbox-bits-default.patch && \
    cd ../
fi

if [ ! -d musl ]; then
    git clone https://github.com/zyedidia/musl -b lfi-1.2.5 && \
    cd musl && \
    git apply ../patches/musl-longjmp-x24.patch && \
    cd ../
fi

if [ ! -d linux ]; then
    git clone https://github.com/torvalds/linux --depth 1 -b v6.12
fi

#if [ ! -d mimalloc ]; then
#    git clone https://github.com/microsoft/mimalloc -b v3.0.1
#fi

if [ ! -d rust ]; then
    git clone -b 1.85.0 https://github.com/rust-lang/rust.git && \
    cd rust && \
    git apply ../patches/rust-lfi-targets.patch && \
    git apply ../patches/rust-musl-targets.patch && \
    git apply ../patches/rust-cc-version.patch && \
    cd ../
fi
