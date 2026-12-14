#!/bin/sh

ms_distro=UNKNOWN
ms_debian=
ms_bash_exists=

bash -c : && ms_bash_exists=1

if grep -qi "Debian" /etc/os-release
then
  ms_debian=1
  ms_distro=debian
  export DEBIAN_FRONTEND=noninteractive
elif grep -q "Alpine" /etc/os-release
then
  ms_alpine=1
  ms_distro=alpine
else
  echo "cannot determine os" >&2
  exit 9
fi
