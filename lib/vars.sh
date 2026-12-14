#!/bin/sh

ms_distro=UNKNOWN
ms_debian=
ms_alpine=
ms_bash_exists=
ms_platform=UNKNOWN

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
  echo "mini_setup: cannot determine OS" >&2
  exit 9
fi

if grep -q -i "raspberry pi" /proc/device-tree/model 2>/dev/null
then
  ms_platform=rpi
fi
