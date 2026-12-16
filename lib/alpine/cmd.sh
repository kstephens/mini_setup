#!/bin/bash

ms_pkg__update__alpine() {
  sudo apk update "$@"
}

ms_pkg__install__alpine() {
  sudo apk add "$@"
}

ms_pkg__names__alpine() {
 sudo apk list "$@" | sed -Ee 's/\d.+//' | sort
}

ms_bootstrap__alpine() {
  ms_running_as_root
  set -ex
  apk update
  apk upgrade
  apk add ca-certificates curl sudo git etckeeper "$@"
  set +ex
}
