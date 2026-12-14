#!/bin/bash

# Set up Waydroid:
# https://pimylifeup.com/raspberry-pi-waydroid/

ms_setup_waydroid() {
  ms_as_root

  cat <<'EOF' >> /boot/firmware/config.txt

# mini_setup : BEGIN
# 4k pages for Waydroid:
kernel=kernel8.img
# mini_setup : END

EOF

  echo -n ' psi=1' >> /boot/firmware/cmdline.txt
}

ms_pkg_install_waydroid() {
  sudo curl -Sf https://repo.waydro.id/waydroid.gpg --output /usr/share/keyrings/waydroid.gpg
  echo "deb [signed-by=/usr/share/keyrings/waydroid.gpg] https://repo.waydro.id/ $(lsb_release -cs) main" | sudo tee /etc/apt/sources.list.d/waydroid.list
  sudo apt update
  sudo apt install waydroid
  sudo waydroid init -s GAPPS
  waydroid prop set persist.waydroid.multi_windows true
}
