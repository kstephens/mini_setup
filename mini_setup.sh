#!/bin/sh
set -xe

. lib/vars.sh
. lib/all/cmd.sh
. lib/"$ms_distro"/cmd.sh
test -z "$ms_bash_exists" && ms_bootstrap bash
bin/ms setup
exec "$@"
