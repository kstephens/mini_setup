#!/bin/bash

ms_pkg_update_alpine() {
  sudo apk update "$@"
}

ms_pkg_install_alpine() {
  sudo apk add "$@"
}

ms_pkg_names_alpine() {
 sudo apk list "$@" | sed -Ee 's/\d.+//' | sort
}

ms_bootstrap_alpine() {
  ms_as_root
  set -ex
  apk update
  apk upgrade
  apk add ca-certificates curl sudo git etckeeper "$@"
  set +ex
}
