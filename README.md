# meta-engicam-st

Engicam BSP meta-layer for STMicroelectronics STM32MP platforms, based on the
STM32MPU OpenSTLinux Distribution Package
`openstlinux-6.18-yocto-wrynose-mpu-v26.11.06` (Yocto 6.0 "Wrynose").

| Component | Version |
|---|---|
| Linux kernel | v6.18.37-stm32mp-r1 |
| U-Boot | v2026.04-stm32mp-r1 |
| TF-A | v2.14.8-stm32mp-r1 |
| OP-TEE | 4.8.0-stm32mp-r1 |

---

## Supported hardware

> Requires `ACCEPT_EULA_<machine> = "1"` in `local.conf` to enable GPU features.

| Machine | SoC | Module | Supported boards |
|---|---|---|---|
| `stm32mp25d-icore` | STM32MP257D | iCore STM32MP2 | EDIMM 2.0, C.Touch 2 (Ampire 10"), C.Touch 2 (Yes 7"), C.Touch (Ampire 7"), C.Touch 3 (Yes 7") |
| `stm32mp25f-icore` | STM32MP257F | iCore STM32MP2 | EDIMM 2.0, C.Touch 3 (Yes 7") |
| `stm32mp25d-ugea` | STM32MP257D | uGEA STM32MP2 | Micro5, MicroTouch, uGEA evaluation board, MicroDev3 |
| `stm32mp25f-ugea` | STM32MP257F | uGEA STM32MP2 | Micro5, MicroTouch, uGEA evaluation board |
| `stm32mp23d-ugea` | STM32MP235D | uGEA STM32MP2 | Micro5, MicroTouch, uGEA evaluation board, MicroDev3 |
| `stm32mp25d-smarcore` | STM32MP257D | SmarCore STM32MP2 | X.Touch 2.0 (10") |


---

## Available images

| Image | Description |
|---|---|
| `st-image-weston` | ST BSP image with Wayland/Weston backend |
| `st-image-core` | Minimal BSP image |

---

## Retrieve the BSP sources

```bash
mkdir openstlinux-6.18-yocto-wrynose-mpu-v26.11.06
cd openstlinux-6.18-yocto-wrynose-mpu-v26.11.06
repo init -u https://github.com/STMicroelectronics/oe-manifest.git \
  -b refs/tags/openstlinux-6.18-yocto-wrynose-mpu-v26.11.06
repo sync
```

Additional layers (clone them in `layers/`):

| Layer | Branch / revision |
|---|---|
| [meta-st-stm32mp-tsn-swch](https://github.com/STMicroelectronics/meta-st-stm32mp-tsn-swch) | `wrynose` (TSN/ethernet switch 1.6.10) |
| [meta-summit-radio](https://github.com/Ezurio/meta-summit-radio) | `lrd-14.56.0.x` (use the `meta-summit-radio` sub-layer) |

```bash
cd layers/meta-st
git clone https://github.com/STMicroelectronics/meta-st-stm32mp-tsn-swch.git -b wrynose
cd ..
git clone https://github.com/Ezurio/meta-summit-radio.git -b lrd-14.56.0.x
```

meta-st-stm32mp-tsn-swch must always be listed in `bblayers.conf`: its
recipes are parsed only for machines setting `ENGICAM_TSN_SWCH = "1"` (see
`conf/layer.conf`).

---

## Set up the build environment

Run the commands from the BSP root directory (the one containing `layers/`).

### New build directory

```bash
DISTRO=openstlinux-weston MACHINE=<machine> source layers/meta-engicam-st/scripts/envsetup.sh build-<name>
```

Example:

```bash
DISTRO=openstlinux-weston MACHINE=stm32mp25d-icore source layers/meta-engicam-st/scripts/envsetup.sh build-icore
```

The build directory name must start with `build`. The ST EULA is shown for
acceptance. To accept it without prompt, also set `EULA_<machine>=1`, where
`<machine>` is the machine name without `-` and `.` (e.g.
`EULA_stm32mp25dicore=1` for `stm32mp25d-icore`).

If the EULA was not accepted during the setup, accept it later by setting at
the end of `conf/local.conf` of the build directory:

```bash
ACCEPT_EULA_<machine> = "1"
```

e.g. `ACCEPT_EULA_stm32mp25d-icore = "1"` (here the full machine name is used).
GPU features (`gpu`, `openvx`, `opencl`, `vulkan`) are enabled only when the
EULA is accepted.

### Existing build directory

```bash
source layers/meta-engicam-st/scripts/envsetup.sh build-<name>
```

`MACHINE` and `DISTRO` are read from the build directory configuration.

### What the script does

`scripts/envsetup.sh` calls the ST `layers/meta-st/scripts/envsetup.sh` with
`META_LAYER_ROOT=layers`, so that the machines of `layers/meta-engicam-st`
are found, then adds `meta-st-stm32mp-tsn-swch` and
`meta-summit-radio` to `conf/bblayers.conf` (or tells how to clone them if
they are missing). ST options (`--reset`, `--no-ui`, `--quiet`, `--help`) are
passed through.

---

## Build

```bash
bitbake st-image-weston
```

---

## Flash to SD card

Images are in `<build-dir>/tmp/deploy/images/<machine>/`. From the
`scripts/` subdirectory (example for `stm32mp25d-icore`, for
`stm32mp25f-icore` use `stm32mp257f-icore-edimm2-mx`):

```bash
./create_sdcard_from_flashlayout.sh ../flashlayout_st-image-weston/optee/FlashLayout_sdcard_stm32mp257d-icored-edimm2-mx-optee.tsv
sudo dd if=../FlashLayout_sdcard_stm32mp257d-icored-edimm2-mx-optee.raw of=/dev/sdX bs=8M conv=fdatasync status=progress
```

### Device trees

`stm32mp25d-icore`:

| Boot stage | Device tree |
|---|---|
| TF-A / OP-TEE / U-Boot | `stm32mp257d-icored-edimm2-mx` (default), `stm32mp257d-icored-ctouch-ampire7` |
| Linux (extlinux label) | `stm32mp257d-icored-edimm2-mx` (`icore-edimm2`, default), `stm32mp257d-icored-ctouch2-amp10` (`icore-ctouch2`), `stm32mp257d-icored-ctouch2-yes7` (`icore-itouch2`), `stm32mp257d-icored-ctouch-ampire7` (`icore-ctouch7`), `stm32mp257d-icored-ctouch3-yes7` (`icore-ctouch3-7inch`) |

`stm32mp25f-icore`:

| Boot stage | Device tree |
|---|---|
| TF-A / OP-TEE / U-Boot | `stm32mp257f-icore-edimm2-mx` |
| Linux (extlinux label) | `stm32mp257f-icore-edimm2-mx` (`icore-edimm2`, default), `stm32mp257f-icore-ctouch3-yes7` (`icore-ctouch3-7inch`) |

`stm32mp25d-ugea`:

| Boot stage | Device tree |
|---|---|
| TF-A / OP-TEE / U-Boot | `stm32mp257d-ugea-micro5-mx` |
| Linux (extlinux label) | `stm32mp257d-ugea-micro5-mx` (`ugea-micro5`, default), `stm32mp257d-ugea-microdev3` (`microdev3`), `stm32mp257d-ugea-microtouch` (`ugea-microtouch`), `stm32mp257d-ugea-evb` (`evaluation-board`) |

The Summit LWB5+ Wi-Fi/BT module of the MicroDev3 carrier is not supported
by the image (no Summit firmware, upstream `wpa-supplicant`).

`stm32mp23d-ugea`:

| Boot stage | Device tree |
|---|---|
| TF-A / OP-TEE / U-Boot | `stm32mp235d-ugead-micro5-mx` |
| Linux (extlinux label) | `stm32mp235d-ugead-micro5-mx` (`ugea-micro5`, default), `stm32mp235d-ugead-microdev3` (`microdev3`), `stm32mp235d-ugea-microtouch` (`ugea-microtouch`), `stm32mp235d-ugea-evb` (`evaluation-board`) |

`stm32mp25d-smarcore`:

| Boot stage | Device tree |
|---|---|
| TF-A / OP-TEE / U-Boot | `stm32mp257d-smarcored-xtouch10-mx` |
| Linux (extlinux label) | `stm32mp257d-smarcored-xtouch10-mx` (`smarcore-xtouch10`, default) |

`stm32mp25f-ugea`:

| Boot stage | Device tree |
|---|---|
| TF-A / OP-TEE / U-Boot | `stm32mp257f-ugea-micro5-mx` |
| Linux (extlinux label) | `stm32mp257f-ugea-micro5-mx` (`ugea-micro5`, default), `stm32mp257f-ugea-microtouch` (`ugea-microtouch`), `stm32mp257f-ugea-evb` (`evaluation-board`) |

The TI CC33xx Wi-Fi/BT module of the MicroTouch carrier is not supported by
the image (no driver in Linux 6.18, no firmware).

The STM32MP257F board support (i.Core and uGEA) is derived from the
STM32MP257D one (same SoM and carriers); only the STM32MP25xF crypto
settings differ: SAES/PKA assigned to OP-TEE, CRYP1 to Linux, CRYP2 to the
Cortex-M33, and DDR encryption (RISAF4) of the secure regions (TF-M, BL31,
OP-TEE).

On `stm32mp25d-ugea` and `stm32mp25f-ugea`, TF-A reads PA14 at DDR init:
high (default, internal pull-up) selects the 16bit LPDDR4 configuration of
the device tree, low selects the 32bit one.

---

## Porting notes (Scarthgap 6.6 -> Wrynose 6.18)

The board support was re-ported on top of the Wrynose `stm32mp25-eval`
machine and of the `stm32mp257f-ev1` device trees, not copied:

- **TF-A**: device trees unchanged except for the PMIC node name; LPDDR4 type
  is detected from `st,mem-name`.
- **U-Boot**: U-Boot v2026.04 uses `OF_UPSTREAM`; the board DTS is now in
  `dts/upstream/src/arm64/st/`, `-u-boot.dtsi` uses `bootph-*` properties and
  declares the `fwu-mdata` node (`fw-update` is enabled by default in Wrynose).
- **OP-TEE 4.8**: SCMI server configuration moved to
  `stm32mp25-st-scmi-cfg.dtsi` (SCMI CID2 shared memory carved out of
  `cm33_sram1`), PMIC interrupt through EXTI1 line 52, RIF headers moved to
  `dt-bindings/firewall/`, `hpdma1`/`hsem`/`ipcc2` explicitly enabled, GPU OPP.
- **Linux 6.18**: `ethernet1/2` labels, PCIe PERST# in `pcie@0,0`, NSVTOR
  offset `0x20a8`, `dai-format`, combophy bindings; edt-ft5x26 driver ported
  (`strscpy`). The mmc backport from 6.6.78 and the MaxLinear 8611x PHY driver
  are not needed for i.Core and were dropped.
- **NXP Wi-Fi (PAN9028)**: driver and firmware moved to the NXP
  `lf-6.18.37_2.1.0` branches (matching kernel 6.18.37).
- **TSN switch**: the 1.6.10 deip driver natively enables the RMII reference
  clock, the Engicam driver patch was dropped; init scripts rebased on 1.6.10.
- **psplash-drm**: ST now selects the first KMS-capable DRM card, the Engicam
  change is no longer needed.
- **fw_env.config**: now points to the `u-boot-env` eMMC partition
  (`/dev/mmcblk1p5`, offsets from the partition end) where U-Boot stores its
  environment.
