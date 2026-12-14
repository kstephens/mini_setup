#!/bin/bash

# Set up Waydroid:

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
