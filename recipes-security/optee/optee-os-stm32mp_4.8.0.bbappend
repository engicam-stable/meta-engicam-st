FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

SRC_URI += " \
    file://0001-plat-stm32mp2-add-Engicam-i.Core-STM32MP257D-boards.patch \
    file://0002-plat-stm32mp2-stm32mp257d-icored-edimm2-mx-add-CSI-and-DCMIPP-support.patch \
    file://0003-plat-stm32mp2-add-Engicam-i.Core-STM32MP257F-boards.patch \
    file://0004-plat-stm32mp2-add-Engicam-uGEA-STM32MP257D-boards.patch \
    file://0005-plat-stm32mp2-add-Engicam-uGEA-STM32MP235D-boards.patch \
    file://0006-plat-stm32mp2-add-Engicam-SmarCore-STM32MP257D-XTouc.patch \
    file://0007-plat-stm32mp2-add-Engicam-uGEA-STM32MP257F-boards.patch \
    "

#ST_OPTEE_CORE_DEBUG:stm32mp2common = "y"
#ST_OPTEE_DEBUG_LOG_LEVEL = "4"
#EXTRA_OEMAKE += " CFG_STM32_PANIC_ON_IAC_EVENT=n "
