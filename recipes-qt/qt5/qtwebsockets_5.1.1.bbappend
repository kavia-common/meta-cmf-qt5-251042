SRCREV="b68dcd71d3b73a8d6be57a0001af2d79bce98533"
SRC_URI = "git://code.qt.io/qt/qtwebsockets.git;module=.;protocol=http;branch=stable;name=qtwebsockets"

FILESEXTRAPATHS_prepend := "${THISDIR}/${PN}-5.1.1:"

SRC_URI += " \
	file://qtwebsockets_generic_v0.9.0.patch \
	"
