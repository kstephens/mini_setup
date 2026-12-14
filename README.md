# mini_setup

## Setup

Make a minor change to `~/.bashrc`.
Installs into `~/.mini_setup`


```bash
mkdir -p ~/.local
cd ~/.local
git clone https://github.com/kstephens/mini_setup.git
cd mini_setup/mini_setup
# May require sudo
./mini_setup.sh # copy_dot_dir=1
bash -
```

## Testing

```bash
bin/mini_setup test debian
bin/mini_setup test alpine
```
