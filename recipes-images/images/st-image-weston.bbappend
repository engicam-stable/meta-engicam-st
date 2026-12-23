CORE_IMAGE_EXTRA_INSTALL += " \
    brcm-patchram-plus \
    can-utils \
    devmem2 \
    eng-emmc-tools \
    iperf3 \
    libsocketcan  \
    minicom \
    mmc-utils \
    mtd-utils-ubifs \
    serialtools \
    u-boot-stm32mp-splash \
    u-boot-fw-utils \
    u-boot-fw-config-stm32mp \
    eng-thermal-test \
    "

IMAGE_INSTALL:remove = " packagegroup-st-demo"

require engicam-bootfs-partition.inc
