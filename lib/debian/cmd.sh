#!/bin/bash

ms_pkg_update_debian() {
  sudo apt-get update "$@"
}

ms_pkg_install_debian() {
  sudo apt-get install -y --no-install-recommends "$@"
}

ms_pkg_names_debian() {
  sudo apt list --installed 2>/dev/null | cut -d/ -f1 | sort
}

ms_bootstrap_debian() {
  set -e
  sudo apt-get update
  sudo apt-get install -y --no-install-recommends ca-certificates curl git etckeeper
  sudo apt-get upgrade -y
  sudo apt-get install -y "$@"
  set +e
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
