#!/bin/bash

ms_pkg_update_debian() {
  export DEBIAN_FRONTEND=noninteractive
  sudo apt-get update "$@"
}

ms_pkg_install_debian() {
  export DEBIAN_FRONTEND=noninteractive
  sudo apt-get install -y --no-install-recommends "$@"
}

ms_pkg_names_debian() {
  sudo apt list --installed 2>/dev/null | cut -d/ -f1 | sort
}

ms_bootstrap_debian() {
  ms_as_root
  export DEBIAN_FRONTEND=noninteractive
  set -ex
  apt-get update
  apt-get upgrade -y
  apt-get install -y --no-install-recommends ca-certificates curl sudo git etckeeper "$@"
  set +ex
}

ms_setup_boot_git() {
  ms_as_root
  (
    set -xe
    cd /boot
    [[ ! -d .git ]] || exit 0
    git init .
    touch .gitignore
    git add .gitignore
cat <<'EOF' > .gitignore
*
!*/
~*.txt
EOF
    git add .
    git commit -m 'Initial.'
  ); return $?
}
