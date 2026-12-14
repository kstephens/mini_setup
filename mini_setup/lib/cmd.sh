#!/bin/sh

ms_as_root() {
  test "$(id -u)" = 0 || exit 9
}

ms() {
  local ms_cmd="$1"; shift
  ms_"$ms_cmd" "$@"
}

ms_bootstrap() {
  "ms_bootstrap_$ms_distro" "$@"
}

ms_pkg() {
  ms_cmd="$1"; shift
  ms_pkg_"$ms_cmd" "$@"
}

ms_pkg_update() {
  ms_pkg_update_"$ms_distro" "$@"
}

ms_pkg_install() {
  ms_pkg_install_"$ms_distro" "$@"
}

ms_pkg_names() {
  ms_pkg_names_"$ms_distro" "$@"
}

#############################################
# placeholders

ms_bootstrap_debian() {
  :
}
ms_pkg_update_debian() {
  :
}
ms_pkg_install_debian() {
  :
}
ms_pkg_names_debian() {
  :
}

ms_bootstrap_alpine() {
  :
}
ms_pkg_update_alpine() {
  :
}
ms_pkg_install_alpine() {
  :
}
ms_pkg_names_alpine() {
  :
}
