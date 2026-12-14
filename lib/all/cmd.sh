#!/bin/sh

ms_as_root() {
  test "$(id -u)" = 0 || exit 9
}

ms() {
  _ms_cmd="$1"; shift
  ms_"$_ms_cmd" "$@"
}

ms_load() {
  for _ms_f in "$@"
  do
    . "$_ms_f" || :
  done
}

ms_setup() {
  mkdir -p ~/tmp tmp

  cd ~

  ls -la "$ms_d/"

  touch -f ~/.bashrc
  if ! grep -q 'mini_setup : BEGIN' ~/.bashrc
  then
    cat "$ms_bin"/ms-bashrc-reload >> ~/.bashrc
  fi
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

ms_pkg_update_debian() {
  :
}
ms_pkg_install_debian() {
  :
}
ms_pkg_names_debian() {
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

######################

ms_pkg_install_other() {
  curl -LsSf https://astral.sh/uv/install.sh | sh
  curl -LsSf https://rv.dev/install | sh
  # curl -sSL https://get.rvm.io | bash
}

######################

ms_distro_test() {
  distro="$1"; shift
  set -xe
  image="mini_setup-$distro"
  docker build -t "$image" -f docker/Dockerfile-$distro .
  docker run -it "$image" "$@"
}
