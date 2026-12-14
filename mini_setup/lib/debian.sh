#!/bin/bash

ms_pkg_update_debian() {
  apt-get update "$@"
}

ms_pkg_install_debian() {
  apt-get install -y --no-install-recommends "$@"
}

ms_pkg_names_debian() {
  apt list --installed 2>/dev/null | cut -d/ -f1 | sort
}

ms_bootstrap_debian() {
  set -e
  apt-get update
  apt-get install -y --no-install-recommends ca-certificates curl git etckeeper
  apt-get upgrade -y
  apt-get install -y "$@"
  set +e
}
