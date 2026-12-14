#!/bin/bash

ms-pkg-install() {
  ms-pkg-install-$ms_distro "$@"
}

ms-pkg-install-debian() {
  apk add "$@"
}

ms-pkg-install-alpine() {
  apt-get install -y --no-install-recommends "$@"
}
