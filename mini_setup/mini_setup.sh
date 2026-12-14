#!/bin/sh
set -xe

. lib/os.sh
. lib/bootstrap.sh
[[ -z "$ms_bash_exists" ]] && ms_bootstrap bash
exec bash ./mini_setup.bash "$@"
