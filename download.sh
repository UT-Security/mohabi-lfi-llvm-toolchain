#!/bin/sh

if [ ! -d lfi-runtime ]; then
    git clone https://github.com/lfi-project/lfi-runtime -b lfi-scs && \
    cd lfi-runtime && \
    git apply ../patches/lfi-runtime-getpid.patch && \
    cd ../
fi

if [ ! -d lfi-rewriter ]; then
    git clone https://github.com/lfi-project/lfi-rewriter
fi

if [ ! -d lfi-verifier ]; then
    git clone https://github.com/lfi-project/lfi-verifier
fi

if [ ! -d lfi-bind ]; then
    git clone https://github.com/lfi-project/lfi-bind
fi

if [ ! -d llvm-project ]; then
    git clone https://github.com/lfi-project/llvm-project --depth 1 -b x86_64-lfi-cfi && \
    cd llvm-project && \
    git apply ../patches/llvm-project-lfi-vendor-triple.patch && \
    git apply ../patches/llvm-project-lfi-tls-model.patch && \
    cd ../
fi

if [ ! -d musl ]; then
    git clone https://github.com/zyedidia/musl -b lfi-1.2.5
fi

if [ ! -d linux ]; then
    git clone https://github.com/torvalds/linux --depth 1 -b v6.12
fi

if [ ! -d mimalloc ]; then
    git clone https://github.com/microsoft/mimalloc -b v3.0.1
fi

if [ ! -d rust ]; then
    git clone https://github.com/zyedidia/rust.git --depth 1 -b lfi
fi
