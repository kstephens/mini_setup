#!/bin/bash

ms_subcommand() { #: prefix
  eval "
ms_${1} () {
  subcommand=\"\${1:-$2}\"; shift
  ms_${1}__\"\${subcommand:?}\" \"\$@\"
}
  "
}

#: Main entry.
ms_subcommand "" _

ms____() { ms_help "$@"; }

ms_subcommand setup init

#: Initial setup.
ms_setup__init() { #:
  mkdir -p ~/tmp tmp

  ms_bootstrap

  cd ~

  ls -la "$ms_d/"

  touch -f ~/.bashrc
  if ! grep -q 'mini_setup : BEGIN' ~/.bashrc
  then
    cat "$ms_bin"/ms-bashrc-reload >> ~/.bashrc
  fi
}

#: Install a bootstrap package.
ms_bootstrap() { #: PACKAGE ...
  ms_or_die "ms_bootstrap__${ms_distro}" "$@"
}

ms_subcommand "pkg"

#: Install a package.
ms_pkg__install() { #: PACKAGE ...
  set -xe
  ms_pkg__install__"$ms_distro" "$@"
  set +xe
}

#: Update package list.
ms_pkg__update() { #:
  set -xe
  ms_pkg__install__"$ms_distro" "$@"
  set +xe
}

#: Print list of installed package names.
ms_pkg__names() { #:
  ms_pkg__names__"$ms_distro" "$@"
}

#############################################
# placeholders

ms_pkg__update__debian() {
  :
}
ms_pkg__install__debian() {
  :
}
ms_pkg__names__debian() {
  :
}

ms_pkg__update__alpine() {
  :
}
ms_pkg__install__alpine() {
  :
}
ms_pkg__names__alpine() {
  :
}

######################

ms_subcommand pkg

#: Install other tools:
ms_pkg__install__other() { #:
  curl -LsSf https://astral.sh/uv/install.sh | sh
  curl -LsSf https://rv.dev/install | sh
  # curl -sSL https://get.rvm.io | bash
}

ms_subcommand pkg__set

#: List contents of package sets.
ms_pkg__set__list() { #: SET ...
  for c in "$@"
  do
    cat \
      $ms_root/lib/${ms_distro}/$c.pkgs \
      $ms_root/lib/${ms_distro}/platform-${ms_platform}/$c.pkgs \
      2>/dev/null
  done | sed -E -e 's/^\s+|\s+$//g' -e 's/#.*//' -e '/^$/d' | sort -u
}

#: Install a package set.
ms_pkg__set__install() { #: SET ...
  ms_pkg__set__list "$@" |
  xargs echo |
  while read -r pkgs
  do
    ms_pkg__install $pkgs
  done
}

######################

ms_subcommand distro

#: Test a distro.
ms_distro__test() { #: DISTRO-NAME COMMAND ...
  distro="$1"; shift
  image="mini_setup-$distro"
  set -xe
  docker build -t "$image" -f docker/Dockerfile-$distro .
  docker run --rm -it --mount type=bind,src=.,dst=/root/.mini_setup "$image" "$@"
}

######################


#: Print help.
ms_help() { #:
  # set -x
  if [ -z "$1" ]
  then
    ms_func_location $(compgen -A function ms_)
  else
    ms_func_location "ms_${*/ /__}"
  fi |
  sort -nk 3,2 |
  # tee /dev/tty |
  while read -r name line file
  do
    (( l_1 = line - 1 ))
    (( l1 = line + 1 ))
    args="$(sed -nE -e "${line}"'s~^.* #: (.+)$~\1~p' "$file")"
    synopsis="$(sed -nE -e "${l_1}"'s~^\s*#: +(.+)$~\1~p' "$file")"
    cmd="${name/#ms_/ms }"
    cmd="${cmd//__/ }"
    [ -z "$synopsis" ] && continue
    cat "$file" | head -$l_1 | tac | sed -nE -e '/^$/q' -e 's~^ *#: (.*)~\1~p' | tac | (
      if [ -z "$1" ]
      then
        read synopsis
        printf $'%-40s | %s\n' "$cmd ${args^^}" "$synopsis"
      else
        cat
      fi
    )
  done
}

# : Error if current user is not root.
ms_running_as_root() {
  test "$(id -u)" = 0 || msg_error "not running as root"
}

#: Load scripts.
ms_load() { #: file ...
  for _ms_f in "$@"
  do
    . "$_ms_f" || :
  done
}

# Echo and run a command:
ms_run() { # CMD ...
  msg_log "RUN : $*"
  "$@"
}

ms_or_die() { #: CMD ...
  "$@" || ms_error "$*"
}

msg_error() { #: msg
  msg_log "ERROR : $*" >&2
  exit 9
}

msg_log() { #: msg
  echo "  ### ms : $*" >&2
}

# Find the file and line of a function.
ms_func_location() { # names ...
  (
    shopt -s extdebug
    declare -F "$@"
    shopt -u extdebug
  )
}
