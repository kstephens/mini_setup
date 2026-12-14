# mini_setup

## Setup

Make a minor change to `~/.bashrc`.
Installs into `~/.mini_setup`


```bash
# May require sudo
git clone https://github.com/kstephens/mini_setup.git .mini_setup
cd .mini_setup
./mini_setup.sh
bash -
```

## Testing

```bash
bin/ms distro_test debian
bin/ms distro_test alpine
```
