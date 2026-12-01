FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

# Engicam i.Core: provide /etc/fw_env.config for the eMMC (mmcblk1) in
# addition to the ST fw_env.config.{mmc,nand,nor} examples.
SRC_URI += "file://fw_env.config"

do_install:append () {
    install -m 0644 ${UNPACKDIR}/fw_env.config ${D}${sysconfdir}/fw_env.config
}
