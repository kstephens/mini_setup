#!/bin/sh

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
  apk update
  apk add ca-certificates curl git etckeeper
  apk upgrade=
  apk add "$@"
  set +e
}
