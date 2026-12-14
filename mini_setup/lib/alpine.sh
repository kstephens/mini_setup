#!/bin/bash

ms_pkg_update_alpine() {
  apk update "$@"
}

ms_pkg_install_alpine() {
  apk add "$@"
}

ms_pkg_names_alpine() {
  apk list "$@" | sed -Ee 's/\d.+//' | sort
}

ms_bootstrap_alpine() {
  set -e
  apk update
  apk add ca-certificates curl git etckeeper
  apk upgrade
  apk add "$@"
  set +e
}
