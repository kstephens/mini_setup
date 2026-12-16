#!/bin/sh

set -xe

. lib/vars.sh
if test -z "$ms_bash_exists"
then
  . lib/all/cmd.sh
  . lib/"$ms_distro"/cmd.sh
  ms_bootstrap bash
fi
bin/ms setup
exec "$@"
