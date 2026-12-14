#!/usr/bin/env bash
# mini_setup.bash

. lib/os.sh

set -xe

# umask ?
ms_d="$HOME/.mini_setup"
ms_bin="$ms_d"/bin
ms_bashrc_d="$ms_d"/bashrc.d
mkdir -p "$ms_d" "$ms_bin" "$ms_bashrc_d"
mkdir -p tmp

tar -C dot.mini_setup -cf - . | tar -C "$ms_d" -xvf -

cd ~

if ! grep -q 'mini_setup : BEGIN' ~/.bashrc
then
  cat "$ms_bin"/ms-bashrc-reload >> ~/.bashrc
fi

exec bash -i
