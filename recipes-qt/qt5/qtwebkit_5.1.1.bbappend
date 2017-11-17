FILESEXTRAPATHS_prepend := "${THISDIR}/${PN}-${PV}:"

SRC_URI_remove = "git://${RDK_GIT}/rdk/components/opensource/qt5_1/generic;protocol=${RDK_GIT_PROTOCOL};branch=${RDK_GIT_BRANCH}"
SRC_URI_remove = "http://download.qt-project.org/official_releases/qt/${QT_VERSION_DIR}/${QT_VERSION}/submodules/${QT_MODULE}-opensource-src-${QT_VERSION}.tar.xz"
SRC_URI_remove = "file://fix-rpath.patch"

QT_VERSION ?= "${PV}"
QT_VERSION_DIR ?= "5.1"
SRC_URI += " \
    http://download.qt.io/archive/qt/${QT_VERSION_DIR}/${QT_VERSION}/submodules/${QT_MODULE}-opensource-src-${QT_VERSION}.tar.xz \
    file://0002-RDKCMF-963-generate-qtwebkit-patch-from-vanilla-OSS-.patch;striplevel=1 \
"

SRC_URI[md5sum] = "70e956dafcee1969de53d4de7b4691ad"
SRC_URI[sha256sum] = "d6ee1e9111b0996277a512ae71736a05faa7c0de6d69ac2978adce79c3116a24"
S = "${WORKDIR}/${QT_MODULE}-opensource-src-${QT_VERSION}"
