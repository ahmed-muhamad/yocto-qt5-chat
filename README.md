# Qt5 TCP Chat on a Custom Yocto Linux Image

A custom Yocto layer (`meta-chat`) that builds two minimal embedded Linux images: one runs a Qt5 TCP chat server that starts automatically at boot through systemd, and the other runs a Qt5 chat client. Both images boot as separate QEMU virtual machines on a bridged network, the client connects to the server over TCP, and the server relays every message to all connected clients.

| | |
|---|---|
| Course | CSE412 Embedded Systems, Ain Shams University |
| Term | Spring 2026 |
| Stack | Yocto Project (Poky kirkstone), BitBake, meta-qt5, meta-openembedded, C++/Qt5, systemd, QEMU, Bash |
| Type | Team project, 5 members |

## What was built

- **Build environment (phase 1).** Poky on the kirkstone branch with `meta-openembedded`, `meta-qt5` and `meta-raspberrypi`, configured for `qemux86-64` with systemd as the init manager.
- **Custom layer (phase 2).** `meta-chat` holds:
  - recipes that cross-compile the Qt5 server and client with qmake
  - a systemd unit that starts the server at boot and restarts it on failure
  - two image recipes based on `core-image-minimal`, adding Qt5, fonts and an SSH server
- **Networking.** A host bridge (`br0`) with one TAP interface per virtual machine puts both guests on `192.168.10.0/24`.
- **Applications.**
  - The server listens with `QTcpServer` on port 12345, keeps a list of clients, reads messages line by line and broadcasts each one to every other client.
  - The client connects automatically at start-up, sends a greeting, and enables messaging once connected.
  - The server runs headless with `QT_QPA_PLATFORM=offscreen`.

## Architecture

```
            host (WSL2 / Linux)
   +------------------------------------+
   |   br0  192.168.10.1/24             |
   |    |                    |          |
   |  tap0                 tap1         |
   +----|--------------------|----------+
        |                    |
  +-----------+        +-----------+
  | QEMU      |        | QEMU      |
  | server    |  TCP   | client    |
  | image     |<------>| image     |
  | .10.2     | 12345  | .10.3     |
  +-----------+        +-----------+
```

## Build

Requirements: a Linux host (WSL2 with Ubuntu 24.04 was used), with Poky and the three external layers checked out on the `kirkstone` branch.

```sh
cp phase-1/local.conf phase-1/bblayers.conf "$POKY_DIR/build/conf/"   # adjust the layer paths
scripts/build-images.sh            # runs bitbake chat-server-image chat-client-image
```

The images are written to `build/tmp/deploy/images/qemux86-64/`.

## Run

```sh
sudo scripts/setup-bridge.sh       # once per boot: br0 with tap0 and tap1
scripts/run-server.sh              # terminal 1
scripts/run-client.sh              # terminal 2
```

Inside each guest, log in as `root` and assign an address: `192.168.10.2` for the server and `192.168.10.3` for the client. The client then connects to the server automatically.

## Repository structure

```
phase-1/                          local.conf and bblayers.conf
phase-2/meta-chat/
  conf/layer.conf                 layer priority and kirkstone compatibility
  recipes-chat/chat-server/       server recipe, Qt sources, systemd unit
  recipes-chat/chat-client/       client recipe and Qt sources
  recipes-images/images/          chat-server-image and chat-client-image
scripts/                          bridge setup, image build and QEMU launch helpers
docs/                             final report, presentation and phase 1 documentation
```

## Documentation

- [Final report](docs/yocto-final-report.pdf) ([Markdown version](docs/yocto-final-report.md)): environment set-up, layer integration, every recipe, QEMU deployment and full source listings
- [Presentation](docs/yocto-presentation.pdf)
- [Phase 1 documentation](docs/phase-1-documentation.pdf)

## Team

Ahmed El-Baramony, Ahmed Mohamed Mostafa, Omar Tamer, Hamsa Ahmad, Fatma Ayman.
