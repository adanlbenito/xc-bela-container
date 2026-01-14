#!/bin/bash -e

apt-get update
apt-get install -y wget gpg apt-utils #apt-transport-https ca-certificates

echo "deb http://apt.llvm.org/bookworm/ llvm-toolchain-bookworm main" >> /etc/apt/sources.list.d/llvm.list
echo "deb http://http.us.debian.org/debian/ bookworm main contrib non-free" >> /etc/apt/sources.list.d/bookworm.list

wget -O - https://apt.llvm.org/llvm-snapshot.gpg.key | apt-key add -
apt-get update

apt-get install --no-install-recommends -y \
	clang-15_0_6 \
	clangd-15_0_6 \
	ninja-build \
	coreutils \
	linux-libc-dev-arm64-cross \
	g++-12-aarch64-linux-gnu \
	gcc-12-aarch64-linux-gnu \
	gcc-12-aarch64-linux-gnu \
	g++-12-aarch64-linux-gnu \
	binutils-aarch64-linux-gnu \
	build-essential \
	rsync \
	ssh \
	cmake \
	git \
	gdb
rm -rf /var/lib/apt/lists/*

echo "Finishing up..."
