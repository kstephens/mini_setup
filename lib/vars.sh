#!/bin/sh

ms_distro=UNKNOWN
ms_debian=
ms_alpine=
ms_bash_exists=
ms_platform=UNKNOWN

bash -c : && ms_bash_exists=1

if grep -qi "Debian" /etc/os-release 2>/dev/null
then
  ms_debian=1
  ms_distro=debian
  export DEBIAN_FRONTEND=noninteractive
elif grep -q "Alpine" /etc/os-release 2>/dev/null
then
  ms_alpine=1
  ms_distro=alpine
fi

if grep -q -i "raspberry pi" /proc/device-tree/model 2>/dev/null
then
  ms_platform=rpi
fi
