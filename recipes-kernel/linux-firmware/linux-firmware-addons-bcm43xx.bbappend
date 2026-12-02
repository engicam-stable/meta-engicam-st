# Murata 1DX (BCM43430) Wi-Fi/Bluetooth firmware: ST installs it only for
# stm32mp1common, install it for stm32mp2common too
do_install:append:stm32mp2common() {
    install -d ${D}${nonarch_base_libdir}/firmware/brcm/

    # ---- 43430 Wi-Fi ----
    # Install calibration file (NVRAM), without Wakeup on WLAN
    install -m 0644 ${UNPACKDIR}/nvram-murata/cyfmac43430-sdio.1DX.txt ${D}${nonarch_base_libdir}/firmware/brcm/brcmfmac43430-sdio.txt
    sed -i "s/muxenab=\(.*\)$/#muxenab=\1/g" ${D}${nonarch_base_libdir}/firmware/brcm/brcmfmac43430-sdio.txt
    # Take newest murata firmware
    install -m 0644 ${UNPACKDIR}/murata/cyfmac43430-sdio.bin ${D}${nonarch_base_libdir}/firmware/brcm/brcmfmac43430-sdio.bin
    install -m 0644 ${UNPACKDIR}/murata/cyfmac43430-sdio.1DX.clm_blob ${D}${nonarch_base_libdir}/firmware/brcm/brcmfmac43430-sdio.clm_blob

    # ---- 43430 Bluetooth ----
    install -m 644 ${S}/BCM43430A1_001.002.009.0159.0528.1DX.hcd ${D}${nonarch_base_libdir}/firmware/brcm/BCM43430A1.hcd
    cd ${D}${nonarch_base_libdir}/firmware/brcm/
    ln -sf BCM43430A1.hcd BCM.st,stm32mp257d-icored-edimm2-mx.hcd
    ln -sf BCM43430A1.hcd BCM.st,stm32mp257f-icore-edimm2-mx.hcd
}
