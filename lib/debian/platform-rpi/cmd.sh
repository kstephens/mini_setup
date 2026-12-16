#!/bin/bash

# Set up Waydroid:
# https://pimylifeup.com/raspberry-pi-waydroid/

ms_setup__waydroid__kernel() { #:
  ms_running_as_root

  cat <<'EOF' >> /boot/firmware/config.txt

# mini_setup : BEGIN
# 4k pages for Waydroid:
kernel=kernel8.img
# mini_setup : END

EOF

  echo -n ' psi=1' >> /boot/firmware/cmdline.txt

  echo "RUN: reboot"
}

ms_setup__waydroid__install() { #:
  sudo curl -Sf https://repo.waydro.id/waydroid.gpg --output /usr/share/keyrings/waydroid.gpg
  echo "deb [signed-by=/usr/share/keyrings/waydroid.gpg] https://repo.waydro.id/ $(lsb_release -cs) main" | sudo tee /etc/apt/sources.list.d/waydroid.list
  sudo apt update
  sudo apt install waydroid
  sudo waydroid init -s GAPPS
  waydroid prop set persist.waydroid.multi_windows true
}

#: INCOMPLETE
ms_setup__waydroid__setup_user() { #:
  sudo waydroid shell
  cat <<"EOF"
In waydroid shell:

ANDROID_RUNTIME_ROOT=/apex/com.android.runtime ANDROID_DATA=/data ANDROID_TZDATA_ROOT=/apex/com.android.tzdata ANDROID_I18N_ROOT=/apex/com.android.i18n sqlite3 /data/data/com.google.android.gsf/databases/gservices.db "select * from main where name = \"android_id\";"

EOF
}

#: Fix Chromium DRM: https://github.com/xesco/pivine
ms_install__chromium__install() { #:
  (
    set -xe
    cd ~/tmp
    git clone https://github.com/xesco/pivine.git
    cd pivine
    sudo apt-get remove -y chromium chromium-common
    sudo apt-get install -y libwidevinecdm0
    sudo ./install.sh -v
  )
  return $?
}
