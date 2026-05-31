#!/bin/sh

set -ex

PREFIX=$1

cp rust-bootstrap.toml rust/config.toml
sed -i "s|__PREFIX__|$PREFIX|" rust/config.toml

cd rust
./x build --target aarch64-unknown-linux-gnu
./x build --stage 1 --target aarch64-unknown-linux-gnu,aarch64-lfi-linux-musl,aarch64-unknown-linux-musl library
mv build/host/stage1 $PREFIX/lfi-rust
