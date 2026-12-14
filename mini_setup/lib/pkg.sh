#!/bin/bash

ms_pkg() {
  ms_cmd="$1"; shift
  ms_pkg_"$ms_cmd" "$@"
}

ms_pkg_install() {
  ms_pkg_install_"$ms_distro" "$@"
}

ms_pkg_install_debian() {
  apt-get install -y --no-install-recommends "$@"
}

ms_pkg_install_alpine() {
  apk add "$@"
}
