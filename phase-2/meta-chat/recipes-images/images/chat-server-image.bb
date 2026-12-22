SUMMARY = "Minimal image containing the Qt5 chat server"

require recipes-core/images/core-image-minimal.bb

IMAGE_INSTALL:append = "     chat-server     qtbase     qtbase-plugins     qtbase-tools     liberation-fonts "

IMAGE_FEATURES += "ssh-server-openssh"
IMAGE_FEATURES += "allow-empty-password"
