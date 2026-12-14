#!/usr/bin/env bash

copy_dot_dir= command=

ms_root="$(realpath "$(dirname "$0")")"
declare _ms_ignore_=1 "$@"
. "$ms_root"/lib/os.sh
. "$ms_root"/lib/cmd.sh
. "$ms_root/lib/$ms_distro/cmd.sh"

set -xe

# umask ?
ms_d="$HOME/.mini_setup"
ms_bin="$ms_d"/bin
ms_bashrc_d="$ms_d"/bashrc.d

[[ -z "$command" ]] || exec $command
