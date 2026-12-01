FILESEXTRAPATHS:prepend := "${THISDIR}/files:"

# Engicam i.Core: switch end-point configured with DHCP instead of static IP
SRC_URI:remove = "file://72-switch-ep-static-ip.network"
SRC_URI += "file://71-switch-conduit.network"

do_install:append() {
	if ${@bb.utils.contains('DISTRO_FEATURES','systemd','true','false',d)}; then
		# Engicam i.Core: switch port PHYs at addresses 0/1 on the ETH1 MDIO bus,
		# RMII 100Mbps ports (no gigabit RGMII delays)
		sed -i -e 's/stmmac-1:04/stmmac-1:00/' -e 's/stmmac-1:05/stmmac-1:01/' \
		       -e '/delay1000/d' ${D}${sbindir}/ttt-ip-common.sh

		install -m 0644 ${UNPACKDIR}/72-switch-ep-dhcp.network.sample ${D}${systemd_unitdir}/network/72-switch-ep-dhcp.network

		# Keep the switch conduit (end1) always up
		install -m 0644 ${UNPACKDIR}/71-switch-conduit.network ${D}${systemd_unitdir}/network/71-switch-conduit.network
		sed -i -e "s/@REF_ETH_INTERFACE@/${DEFAULT_ETHERNET_MAIN_TSN_BRIDGE_INTERFACE}/" ${D}${systemd_unitdir}/network/71-switch-conduit.network
	fi
}
