SUMMARY = "Serial tools for hardware debug"
DESCRIPTION = "Basic serial port test tools: test_serial (interactive, 9600 8N1) \
and test_serial2 (RS485 packet send/receive loop)"
LICENSE = "MIT"
LIC_FILES_CHKSUM = "file://${UNPACKDIR}/copyright;md5=e96fda27b90c4f4429d691604b6e5932"
SECTION = "console/tools"

SRC_URI = " \
    file://serial_lib.c \
    file://serial_lib.h \
    file://test_serial.c \
    file://test_serial2.c \
    file://copyright \
    file://0001-serialtools-fix-build-with-GCC-15-C23.patch \
    "

S = "${UNPACKDIR}"

do_compile() {
    ${CC} ${CFLAGS} ${LDFLAGS} -I${S} -o ${B}/test_serial ${S}/test_serial.c ${S}/serial_lib.c
    ${CC} ${CFLAGS} ${LDFLAGS} -o ${B}/test_serial2 ${S}/test_serial2.c
}

do_install() {
    install -d ${D}${bindir}
    install -m 0755 ${B}/test_serial ${D}${bindir}/test_serial
    install -m 0755 ${B}/test_serial2 ${D}${bindir}/test_serial2
}
