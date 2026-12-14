#!/bin/bash

#####################################
# debian

ms_pkg_update_debian() {
  apt-get update "$@"
}

ms_pkg_install_debian() {
  apt-get install -y --no-install-recommends "$@"
}

ms_pkg_names_debian() {
  apt list --installed 2>/dev/null | cut -d/ -f1 | sort
}

#####################################
# alpine

ms_pkg_update_alpine() {
  apk update "$@"
}

ms_pkg_install_alpine() {
  apk add "$@"
}

ms_pkg_names_alpine() {
  apk list "$@" | sed -Ee 's/\d.+//' | sort
}
