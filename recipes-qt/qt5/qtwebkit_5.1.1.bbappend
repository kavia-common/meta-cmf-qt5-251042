FILESEXTRAPATHS_prepend := "${THISDIR}/${PN}-${PV}:"

SRC_URI_remove = "file://fix-rpath.patch"

SRC_URI += " \
    file://0002-RDKCMF-963-generate-qtwebkit-patch-from-vanilla-OSS-.patch;striplevel=1 \
"
