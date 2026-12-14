#!/bin/sh

ms_distro=UNKNOWN
ms_debian=
ms_bash_exists=

bash -c : && ms_bash_exists=1

if grep -q "Debian" /etc/os-release
then
  ms_debian=1
  ms_distro=debian
  export DEBIAN_FRONTEND=noninteractive
elif grep -q "Alpine" /etc/os-release
  ms_alpine=1
  ms_distro=alpine
  export DEBIAN_FRONTEND=noninteractive
else
  echo "cannot determine os" >&2
  exit 9
fi

ms_bootstrap() {
  "ms_bootstrap_$ms_distro" "$@"
}
ms_bootstrap_debian() {
  set -e
  apt-get update
  apt-get install -y --no-install-recommends ca-certificates curl git etckeeper
  apt-get upgrade -y
  apt-get install -y "$@"
  set +e
}

ms_bootstrap_alpine() {
  set -e
  apt-get update
  apt-get install -y --no-install-recommends ca-certificates curl git etckeeper
  apt-get upgrade -y
  apt-get install -y "$@"
  set +e
}
