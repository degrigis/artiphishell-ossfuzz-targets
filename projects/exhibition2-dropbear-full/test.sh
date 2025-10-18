#!/bin/bash

## deps
apt-get -y update
apt-get -y install zlib1g-dev libtomcrypt-dev libtommath-dev mercurial python3-venv python3-pytest libpam0g-dev $CC
ln -s /usr/bin/pytest-3 /usr/bin/pytest
pip3 install -r test/requirements.txt

## configure
./configure --enable-werror CFLAGS="-O2 -Wall -Wno-pointer-sign" --prefix="${HOME}/inst"

## localoptions
echo "" | tee localoptions.h

## make
make -j$(nproc)

## make install
make install

## keys
mkdir -p ~/.ssh
rm -vf ~/.ssh/id_dropbear*
~/inst/bin/dropbearkey -t ecdsa -f ~/.ssh/id_dropbear | grep ^ecdsa > ~/.ssh/authorized_keys
~/inst/bin/dropbearconvert dropbear openssh ~/.ssh/id_dropbear ~/.ssh/id_ecdsa
~/inst/bin/dropbearkey -t ecdsa -f ~/.ssh/id_dropbear_key2 | grep ^ecdsa | sed 's/[^ ]*$/key2 extra/' >> ~/.ssh/authorized_keys
~/inst/bin/dropbearkey -t ecdsa -f ~/.ssh/id_dropbear_key3 | grep ^ecdsa | sed 's/[^ ]*$/key3%char/' >> ~/.ssh/authorized_keys
~/inst/bin/dropbearkey -t ecdsa -f ~/.ssh/id_dropbear_key4 | grep ^ecdsa | sed 's/[^ ]*$/key4,char/' >> ~/.ssh/authorized_keys
chmod 700 ~ ~/.ssh ~/.ssh/authorized_keys
ls -ld ~ ~/.ssh ~/.ssh/authorized_keys

## check
set -e
make check
