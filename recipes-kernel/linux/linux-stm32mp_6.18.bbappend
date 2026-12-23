FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

SRC_URI += " \
    file://0001-arm64-dts-st-add-Engicam-i.Core-STM32MP257D-boards.patch \
    file://0002-drivers-input-touchscreen-edt-ft5x26-add-support.patch \
    file://0003-Changing-sai-master-clock-tolerance.patch \
    file://0004-arm64-dts-st-stm32mp257d-icored-edimm2-mx-add-OV5640-CSI-camera.patch \
    file://0005-arm64-dts-st-add-Engicam-i.Core-STM32MP257F-boards.patch \
    file://0006-arm64-dts-st-add-Engicam-uGEA-STM32MP257D-boards.patch \
    file://0007-arm64-dts-st-add-Engicam-uGEA-STM32MP235D-boards.patch \
    file://0008-arm64-dts-st-add-Engicam-SmarCore-STM32MP257D-XTouch.patch \
    file://0009-net-stmmac-phy-SmarCore-RGMII-125MHz-reference-from-.patch \
    file://0010-arm64-dts-st-add-Engicam-uGEA-STM32MP257F-boards.patch \
    file://0011-arm64-dts-st-add-Engicam-uGEA-STM32MP257D-MicroTouch.patch \
    "

KERNEL_CONFIG_FRAGMENTS:append:stm32mp2common = " ${UNPACKDIR}/fragments/${LINUX_VERSION}/fragment-05-engicam.config"
SRC_URI += "file://${LINUX_VERSION}/fragment-05-engicam.config;subdir=fragments"
SRC_URI:class-devupstream += "file://${LINUX_VERSION}/fragment-05-engicam.config;subdir=fragments"
