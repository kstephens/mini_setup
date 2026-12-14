#!/usr/bin/env bash
# mini_setup.bash

copy_dot_dir=

ms_root="$(realpath "$(dirname "$0")")"
declare _ms_ignore= "$@"
. "$ms_root"/lib/os.sh
declare _ms_ignore= "$@"
. "$ms_root"/lib/cmd.sh
declare _ms_ignore= "$@"
. "$ms_root/lib/$ms_distro.sh"
declare _ms_ignore= "$@"

set -xe

# umask ?
ms_d="$HOME/.mini_setup"
ms_bin="$ms_d"/bin
ms_bashrc_d="$ms_d"/bashrc.d

mkdir -p tmp

if [[ -n "$copy_dot_dir" ]]
then
  mkdir -p "$ms_d" "$ms_bin" "$ms_bashrc_d"
  tar -C "$ms_root"/dot.mini_setup -cf - . | tar -C "$ms_d" -xvf -
else
  ln -s "$ms_root"/dot.mini_setup ~/.mini_setup
fi

cd ~

if ! grep -q 'mini_setup : BEGIN' ~/.bashrc
then
  cat "$ms_bin"/ms-bashrc-reload >> ~/.bashrc
fi

[[ -z "$command" ]] || exec $command
