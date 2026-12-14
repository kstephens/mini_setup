#!/bin/bash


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
