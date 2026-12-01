# Copyright 2020-2023 NXP

SUMMARY = "Wi-Fi firmware redistributed by NXP"
DESCRIPTION = "Additional Wi-Fi firmware redistributed by NXP, \
which is not covered by linux-firmware package. Once package becomes \
available as a part of linux-firmware - it can be dropped from this \
recipe in favor of upstream."

SECTION = "kernel"
LICENSE = "Proprietary"
LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=ef4f968b9dae8ba406390cd617c2301d"

# Branch aligned on kernel-module-nxp-wlan (lf-6.18.37_2.1.0).
# NOTE: on this branch the firmware tree has been reorganised
# (FwImage_<chip>_SD/, wifi_mod_para.conf at top level) and the file names
# changed (e.g. sdiouart8987_combo_v0.bin -> sduart8987_combo.bin): they match
# the default names requested by the lf-6.18.37_2.1.0 driver.
SRC_URI = "git://github.com/NXP/imx-firmware.git;protocol=https;branch=${SRCBRANCH}"
SRCBRANCH = "lf-6.18.37_2.1.0"
SRCREV = "07dd4579523496db967107397695958ff80b6c51"

inherit allarch

CLEANBROKEN = "1"
ALLOW_EMPTY:${PN} = "1"

do_compile() {
	:
}

do_install() {
    install -d ${D}${nonarch_base_libdir}/firmware/nxp

    # Install NXP Connectivity common
    install -m 0644 ${S}/wifi_mod_para.conf ${D}${nonarch_base_libdir}/firmware/nxp/wifi_mod_para.conf

    # Install NXP Connectivity SDIO8987 firmware
    for f in ${S}/FwImage_8987_SD/*; do
        install -m 0644 $f ${D}${nonarch_base_libdir}/firmware/nxp/
    done

    # Install NXP Connectivity SDIO9098 / PCIE9098 firmware
    for f in ${S}/FwImage_9098_SD/* ${S}/FwImage_9098_PCIE/*; do
        install -m 0644 $f ${D}${nonarch_base_libdir}/firmware/nxp/
    done

    # Install NXP Connectivity IW416 firmware
    for f in ${S}/FwImage_IW416_SD/*; do
        install -m 0644 $f ${D}${nonarch_base_libdir}/firmware/nxp/
    done

    # Install NXP Connectivity IW612 firmware
    for f in ${S}/FwImage_IW612_SD/*; do
        install -m 0644 $f ${D}${nonarch_base_libdir}/firmware/nxp/
    done
}

PACKAGES =+ " \
    ${PN}-nxp-common \
    ${PN}-nxp8987-sdio \
    ${PN}-nxp9098-common \
    ${PN}-nxp9098-pcie \
    ${PN}-nxp9098-sdio \
    ${PN}-nxpiw416-sdio \
    ${PN}-nxpiw612-sdio \
"

FILES:${PN}-nxp-common = " \
    ${nonarch_base_libdir}/firmware/nxp/wifi_mod_para.conf \
"

FILES:${PN}-nxp8987-sdio = " \
    ${nonarch_base_libdir}/firmware/nxp/*8987* \
"
RDEPENDS:${PN}-nxp8987-sdio += "${PN}-nxp-common"

FILES:${PN}-nxp9098-common = " \
    ${nonarch_base_libdir}/firmware/nxp/ed_mac_ctrl_V3_909x.conf \
    ${nonarch_base_libdir}/firmware/nxp/txpwrlimit_cfg_9098.conf \
    ${nonarch_base_libdir}/firmware/nxp/uart9098_bt_v1.bin \
"
RDEPENDS:${PN}-nxp9098-common += "${PN}-nxp-common"

FILES:${PN}-nxp9098-pcie = " \
    ${nonarch_base_libdir}/firmware/nxp/pcie*9098* \
"
RDEPENDS:${PN}-nxp9098-pcie += "${PN}-nxp9098-common"

FILES:${PN}-nxp9098-sdio = " \
    ${nonarch_base_libdir}/firmware/nxp/sd*9098* \
"
RDEPENDS:${PN}-nxp9098-sdio += "${PN}-nxp9098-common"

FILES:${PN}-nxpiw416-sdio = " \
    ${nonarch_base_libdir}/firmware/nxp/*iw416* \
"
RDEPENDS:${PN}-nxpiw416-sdio += "${PN}-nxp-common"

FILES:${PN}-nxpiw612-sdio = " \
    ${nonarch_base_libdir}/firmware/nxp/*61x* \
"
RDEPENDS:${PN}-nxpiw612-sdio += "${PN}-nxp-common"
