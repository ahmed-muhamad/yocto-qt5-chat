SUMMARY = "Qt5 GUI TCP Chat Client"
DESCRIPTION = "A simple TCP chat client with Qt5 GUI, built for CSE412 Project 2."
LICENSE = "MIT"
LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"

DEPENDS = "qtbase"

SRC_URI = " \
    file://main.cpp \
    file://client.cpp \
    file://client.h \
    file://client.pro \
"

S = "${WORKDIR}"

inherit qmake5

do_install() {
    install -d ${D}${bindir}
    install -m 0755 ${B}/chat-client ${D}${bindir}/chat-client
}

FILES:${PN} += "${bindir}/chat-client"
