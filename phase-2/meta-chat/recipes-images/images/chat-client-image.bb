SUMMARY = "Minimal image containing the Qt5 chat client"

require recipes-core/images/core-image-minimal.bb

IMAGE_INSTALL:append = "     chat-client     qtbase     qtbase-plugins     qtbase-tools     liberation-fonts "

IMAGE_FEATURES += "ssh-server-openssh"
IMAGE_FEATURES += "allow-empty-password"
