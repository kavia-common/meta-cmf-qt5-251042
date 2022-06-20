FILESEXTRAPATHS_prepend := "${THISDIR}/${PN}-${PV}:"

QT_VERSION ?= "${PV}"
QT_VERSION_DIR ?= "5.1"
SRC_URI = " \
    http://download.qt.io/archive/qt/${QT_VERSION_DIR}/${QT_VERSION}/submodules/${QT_MODULE}-opensource-src-${QT_VERSION}.tar.xz \
    file://0001-RDKCMF-963-generate-qtbase-patch-from-vanilla-OSS-qt.patch \
    file://0001-Add-linux-oe-g-platform.patch \
    file://0002-qlibraryinfo-allow-to-set-qt.conf-from-the-outside-u.patch \
    file://0003-Add-external-hostbindir-option.patch \
    file://0004-qt_functions-temporary-remove-isEmpty-check.patch \
    file://0005-qmake-is-already-built-in-qtbase-native.patch \
    file://0006-Allow-building-a-separate-qmake-for-the-target.patch \
    file://0007-configureapp-Prefix-default-LIBDIRS-and-INCDIRS-with.patch \
    file://0008-qt_module-Fix-pkgconfig-replacement.patch \
    file://0009-qt_module-Fix-paths-in-.prl-files.patch \
    file://0010-wayland-scanner-disable-silent-rules.patch \
    file://0011-configure-don-t-export-SYSTEM_VARIABLES-to-.qmake.va.patch \
    file://0012-configure.prf-Allow-to-add-extra-arguments-to-make.patch \
    file://0013-Disable-mkv8snapshot.patch \
    file://0014-enables-tslib-device-to-be-read-from-env-variable.patch \
    file://0015-qtbase-allow-build-of-examples.patch \
    file://0018-QOpenGLPaintDevice-sub-area-support.patch \
    file://0020-Use-BGRA-extension-in-bindTexture.patch \
    file://0021-configure-make-pulseaudio-a-configurable-option.patch \
    file://0022-configure-make-alsa-a-configurable-option.patch \
    file://0023-configure-make-freetype-a-configurable-option.patch \
    file://0024-Use-OE_QMAKE_PATH_EXTERNAL_HOST_BINS-to-determine-pa.patch \
    file://0025-force-setting-of-MODULE_SYNCQT_DIR-correctly.patch \
    file://0001-Backport-QObject-allow-connecting-to-functors-with-a.patch;striplevel=3 \
    file://0001-backport-qjsonvalue-toInt-function.patch \
    file://0001-backport-QLoggingCategory-feature-addon.patch \
    file://0001-Backport-Introduce-QAtomicInteger-T-and-derive-QAtom_new-a989646a246882945508b89cf61ca710.patch;striplevel=3 \
    file://0001-backport-QCommandLineParser-feature-addon.patch \
    file://0001-backport-QVersionNumber-feature-from_addon.patch \
    file://0001-backport-QLoggingCategory-enhacement.patch \
    file://0001-backport-QAtomic-feature-enhacement.patch \
    file://0001-fix_cmake_path_for_mkspec.patch \
    file://0001-Backport-QObject-Not-to-Destroy-SlotObject-inside-lock.patch \
    file://0001-Backport-QDbus_Fix_of_Losing_Valid_DBus_Obj_After_UnregisterObject.patch \
"

SRC_URI_append_arm = " \
    file://0003-GLdouble-conflict-declaration-fix.patch \
"
SRC_URI_append_aarch64 = " \
    file://0003-GLdouble-conflict-declaration-fix.patch \
"

SRC_URI[md5sum] = "955d1e4da875f3872ef3208f21a757dd"
SRC_URI[sha256sum] = "d4620e0b1aff6d2b6f4d8066e6f8258e012a8b5507af7c03b661029a1ffa75c9"
S = "${WORKDIR}/${QT_MODULE}-opensource-src-${QT_VERSION}"
