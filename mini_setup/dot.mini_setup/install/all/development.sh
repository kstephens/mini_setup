#!/bin/bash

ms_pkg_install_other() {
  curl -LsSf https://astral.sh/uv/install.sh | sh
  curl -LsSf https://rv.dev/install | sh
  # curl -sSL https://get.rvm.io | bash
}
