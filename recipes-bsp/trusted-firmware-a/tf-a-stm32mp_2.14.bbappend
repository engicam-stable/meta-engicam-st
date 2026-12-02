FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

SRC_URI += " \
    file://0001-fdts-stm32mp257d-icore-add-Engicam-i.Core-STM32MP257.patch \
    file://0002-fdts-stm32mp257f-icore-add-Engicam-i.Core-STM32MP257.patch \
    "
