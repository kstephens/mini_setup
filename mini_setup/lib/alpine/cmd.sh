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
  set -e
  sudo apk update
  sudo apk add ca-certificates curl git etckeeper
  sudo apk upgrade
  sudo apk add "$@"
  set +e
}
