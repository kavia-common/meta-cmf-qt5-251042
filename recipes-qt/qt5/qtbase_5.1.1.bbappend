FILESEXTRAPATHS_prepend := "${THISDIR}/${PN}-${PV}:"

SRC_URI_remove = "git://${RDK_GIT}/rdk/components/opensource/qt5_1/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH}"
SRC_URI_remove = "http://download.qt-project.org/official_releases/qt/${QT_VERSION_DIR}/${QT_VERSION}/submodules/${QT_MODULE}-opensource-src-${QT_VERSION}.tar.xz"

QT_VERSION ?= "${PV}"
QT_VERSION_DIR ?= "5.1"
SRC_URI += " \
    http://download.qt.io/archive/qt/${QT_VERSION_DIR}/${QT_VERSION}/submodules/${QT_MODULE}-opensource-src-${QT_VERSION}.tar.xz \
    file://0001-RDKCMF-963-generate-qtbase-patch-from-vanilla-OSS-qt.patch \
"
SRC_URI_append_dunfell = " \
    file://0001-RDK-27410-qtbase-native-build-error-due-to-gcc-versi.patch \
"
SRC_URI_append_arm = " \
    file://0003-GLdouble-conflict-declaration-fix.patch \
"

SRC_URI[md5sum] = "955d1e4da875f3872ef3208f21a757dd"
SRC_URI[sha256sum] = "d4620e0b1aff6d2b6f4d8066e6f8258e012a8b5507af7c03b661029a1ffa75c9"
S = "${WORKDIR}/${QT_MODULE}-opensource-src-${QT_VERSION}"
