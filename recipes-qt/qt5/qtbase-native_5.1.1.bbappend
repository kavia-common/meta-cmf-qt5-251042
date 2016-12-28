FILESEXTRAPATHS_prepend := "${THISDIR}/qtbase-${PV}:"

SRC_URI_remove = "http://download.qt-project.org/official_releases/qt/${QT_VERSION_DIR}/${QT_VERSION}/submodules/${QT_MODULE}-opensource-src-${QT_VERSION}.tar.xz"

SRC_URI += " \
    http://download.qt.io/archive/qt/${QT_VERSION_DIR}/${QT_VERSION}/submodules/${QT_MODULE}-opensource-src-${QT_VERSION}.tar.xz \
    file://0001-RDKCMF-963-generate-qtbase-patch-from-vanilla-OSS-qt.patch \
"
