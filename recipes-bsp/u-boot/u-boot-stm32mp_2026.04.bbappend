FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

SRC_URI += " \
    file://0001-arm-dts-stm32mp257d-icore-add-Engicam-i.Core-STM32MP.patch \
    file://0002-arm-dts-stm32mp257f-icore-add-Engicam-i.Core-STM32MP.patch \
    file://0003-arm-dts-stm32mp257d-ugea-add-Engicam-uGEA-STM32MP257.patch \
    file://0004-arm-dts-stm32mp235d-ugead-add-Engicam-uGEA-STM32MP23.patch \
    file://0005-arm-dts-add-Engicam-SmarCore-STM32MP257D-XTouch10-bo.patch \
    file://0006-arm-dts-stm32mp257f-ugea-add-Engicam-uGEA-STM32MP257.patch \
    "
