#!/bin/bash


ms_setup_boot_git() {
  ms_as_root
  (
    set -xe
    cd /boot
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
