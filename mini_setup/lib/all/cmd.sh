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

  if [[ -n "$copy_dot_dir" ]]
  then
    mkdir -p "$ms_d" "$ms_bin" "$ms_bashrc_d"
    tar -C "$ms_root" -cf - . | tar -C "$ms_d" -xvf -
  else
    rm -f "$ms_d" || :
    ln -s "$ms_root" "$ms_d"
  fi

  cd ~

  ls -la "$ms_d/"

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
