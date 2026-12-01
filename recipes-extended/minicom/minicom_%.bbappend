FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

# glibc >= 2.42: fix baud rate setting (minicom used 9600 baud whatever the setup)
SRC_URI += "file://0001-src-sysdep.h-disable-cfset-i-o-speed-macros-on-glibc-2.42.patch"

RM_WORK_EXCLUDE += "minicom"

