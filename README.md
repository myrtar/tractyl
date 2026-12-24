# Tractyl Manuform QMK

Firmware for a handwired 5x6 Tractyl Manuform: Elite-C (ATmega32U4) halves over I2C, with a PMW3360 trackball on the right (chip select on B6). The base layer is Dvorak, with a QWERTY layer on `TG(3)`.

## Layout

- `keyboards/handwired/tractyl_manuform/`: the keyboard code and the `myrtar` keymap. QMK builds straight from here through a symlink.
- `qmk_firmware/`: QMK 0.23.9, fetched by the script and not tracked.
- `firmware/`: earlier builds. `handwired_tractyl_manuform_5x6_right_elite_c_myrtar.hex` (March 2024) is the last Windows build.
- `archive/`: QMK Configurator exports and keymaps no longer in use.

## Commands

```bash
./qmk.sh build      # compile
./qmk.sh flash      # compile, wait for the bootloader, then flash
./qmk.sh compiledb  # refresh code navigation for the editor
```

The script expects QMK's Linux toolchain and flash tools in `~/.local/share/qmk-tools/toolchain` and `~/.local/share/qmk-tools/flashutils`, from the `qmk_toolchains` (15.2.0) and `qmk_flashutils` (20260711) releases, plus the `qmk` command-line tool.

Flashing without root needs QMK's udev rules:

```bash
sudo cp qmk_firmware/util/udev/50-qmk.rules /etc/udev/rules.d/
sudo udevadm control --reload && sudo udevadm trigger
```
