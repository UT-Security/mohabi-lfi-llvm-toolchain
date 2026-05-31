#!/bin/sh

set -ex

MARCH=$1

./build-native.sh $PWD/$1-native-clang $1

./build-rust.sh $PWD/$1-native-clang $1
