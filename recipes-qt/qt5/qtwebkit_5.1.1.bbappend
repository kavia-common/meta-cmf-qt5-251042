FILESEXTRAPATHS_prepend := "${THISDIR}/${PN}-${PV}:"

SRC_URI_remove = "http://download.qt-project.org/official_releases/qt/${QT_VERSION_DIR}/${QT_VERSION}/submodules/${QT_MODULE}-opensource-src-${QT_VERSION}.tar.xz"
SRC_URI_remove = "file://fix-rpath.patch"

SRC_URI += " \
    http://download.qt.io/archive/qt/${QT_VERSION_DIR}/${QT_VERSION}/submodules/${QT_MODULE}-opensource-src-${QT_VERSION}.tar.xz \
    file://0002-RDKCMF-963-generate-qtwebkit-patch-from-vanilla-OSS-.patch;striplevel=1 \
"
