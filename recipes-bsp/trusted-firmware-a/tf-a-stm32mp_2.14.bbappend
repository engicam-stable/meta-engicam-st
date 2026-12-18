FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

SRC_URI += " \
    file://0001-fdts-stm32mp257d-icore-add-Engicam-i.Core-STM32MP257.patch \
    file://0002-fdts-stm32mp257f-icore-add-Engicam-i.Core-STM32MP257.patch \
    file://0003-fdts-stm32mp257d-ugea-add-Engicam-uGEA-STM32MP257D-b.patch \
    file://0004-fdts-stm32mp235d-ugead-add-Engicam-uGEA-STM32MP235D-.patch \
    file://0005-fdts-add-Engicam-SmarCore-STM32MP257D-XTouch10-board.patch \
    file://0006-fdts-stm32mp257f-ugea-add-Engicam-uGEA-STM32MP257F-b.patch \
    "

SRC_URI:append:stm32mp25d-ugea = " file://0007-drivers-st-ddr-uGEA-select-32bit-DDR-config-by-GPIO.patch"
SRC_URI:append:stm32mp25f-ugea = " file://0007-drivers-st-ddr-uGEA-select-32bit-DDR-config-by-GPIO.patch"
