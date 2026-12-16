FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

SRC_URI += "file://0001-fdts-stm32mp157a-ugea-microdev-mx-initial-commit.patch \
            file://0002-fdts-stm32mp135d-ugea-microdev-mx-port-stm32mp135-mi.patch \
            file://0003-fdts-stm32mp157a-ugea-microdev-mx-switch-all-plls-to.patch \
            file://0004-stm32mp25D-Initial-EDIMM-dtb-commit.patch \
            file://0005-stm32mp257f-iCore-porting-on-EDIMM2.patch \
            file://0006-stm32mp257f-uGEA-initial-commit-for-micro5-proting.patch \
            file://0007-stm32mp235d-uGEA-porting-on-micro5.patch \
            file://0008-stm32mp235d-uGEA-changed-vdd2_ddr-power-and-DDR-freq.patch \
            file://0009-stm32mp257d-uGea-porting-on-micro5.patch \
            file://0006-stm32mp257d-uGea-fixed-RAM-size.patch \
            file://0007-stm32mp257F-uGea-set-DDR-speed-to-1066MHz.patch \
            file://0008-stm32mp257D-Smarcore-XTouch2-Porting.patch \
            file://0009-stm32mp257d-f-uGea-set-DDR-speed-to-1200-MHz-and-cor.patch \
            file://0010-fdts-stm32mp157a-icore-starterkit2-mx-add-support.patch \
            file://0011-stm32mp235d-iCore-Porting-on-edimm2.patch \
            file://0012-stm32mp257D-iCore-Added-support-for-CTouch-Ampire7.patch \
            "

SRC_URI:append:stm32mp25d-ugea = " file://0001-check-for-ugea-DDR-32bit-config.patch"
SRC_URI:append:stm32mp25f-ugea = " file://0001-check-for-ugea-DDR-32bit-config.patch"

DYN_DISABLE_AUTH="1"
