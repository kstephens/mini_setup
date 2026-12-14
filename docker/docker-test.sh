#!/bin/sh

set -xe
cd ~
git clone https://github.com/kstephens/mini_setup.git .mini_setup ;\
cd .mini_setup
./mini_setup.sh
cd ~
bash -
