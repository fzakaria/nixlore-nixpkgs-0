From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] spirv-llvm-translator: update all
Date: Sat, 24 Oct 2026 15:21:15 +0000
Message-ID: <575982.c6385945582@nixpkgs.nixlore.dev>
In-Reply-To: <575982@nixpkgs.nixlore.dev>
References: <575982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575982#issuecomment-6385945582
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 575982`
Commit: [`08b0e3ef617b3768626171de32c569a6335f8dc8`](https://github.com/NixOS/nixpkgs/commit/08b0e3ef617b3768626171de32c569a6335f8dc8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/08b0e3ef617b3768626171de32c569a6335f8dc8..pull/575982/head))
Merge: [`d31ed30261078d7b5a0c3af9b75fd45ca477f593`](https://github.com/NixOS/nixpkgs/commit/d31ed30261078d7b5a0c3af9b75fd45ca477f593)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/40105829209/attempts/1

---
### `x86_64-linux`

  :x: 63 packages failed to build:

- athas
- ayatana-indicator-bluetooth
- ayatana-indicator-power
- ayatana-indicator-session
- ayatana-indicator-sound
- ayatana-indicator-display
- concord-tui
- ayatana-indicator-datetime
- libayatana-common
- lomiri-qt6.lomiri-content-hub
- lomiri-qt6.lomiri-ui-extras
- lomiri-qt6.lomiri-ui-toolkit
- lomiri-qt6.lomiri-url-dispatcher
- lomiri-qt6.morph-browser
- lomiri.lomiri
- lomiri.lomiri-calculator-app
- lomiri.lomiri-calendar-app
- lomiri.lomiri-camera-app
- lomiri.lomiri-clock-app
- lomiri.lomiri-content-hub
- mesa_i686 (driversi686Linux.mesa)
- lomiri.lomiri-docviewer-app
- lomiri.lomiri-gallery-app
- lomiri.lomiri-indicator-datetime
- lomiri.lomiri-indicator-network
- lomiri.lomiri-mediaplayer-app
- lomiri.lomiri-filemanager-app
- lomiri.lomiri-push-qml
- lomiri.lomiri-music-app
- lomiri.lomiri-system-settings
- lomiri.lomiri-system-settings-unwrapped
- lomiri.lomiri-telephony-service
- lomiri.lomiri-terminal-app
- lomiri.lomiri-ui-extras
- lomiri.lomiri-ui-toolkit
- lomiri.lomiri-url-dispatcher
- lomiri.qtmir
- lomiri.teleports
- mesa
- mesa-libclc
- lomiri.lomiri-session
- mir
- miracle-wm
- miriway
- open-watcom-v2-full
- open-watcom-v2-full-unwrapped
- openscad-unstable
- pocl
- pokemmo
- pinnacle
- python313Packages.echo
- python313Packages.glueviz
- python313Packages.pyopencl
- python313Packages.reikna
- python314Packages.echo
- python314Packages.glueviz
- python314Packages.pyopencl
- immersed
- python314Packages.pyrender
- python314Packages.reikna
- spirv-llvm-translator
- python313Packages.pyrender
- sasview

---
### `aarch64-linux`

  :x: 60 packages failed to build:

- athas
- ayatana-indicator-bluetooth
- ayatana-indicator-power
- ayatana-indicator-display
- ayatana-indicator-sound
- concord-tui
- libayatana-common
- ayatana-indicator-session
- lomiri-qt6.lomiri-content-hub
- lomiri-qt6.lomiri-ui-toolkit
- lomiri-qt6.lomiri-ui-extras
- lomiri-qt6.lomiri-url-dispatcher
- lomiri-qt6.morph-browser
- lomiri.lomiri-calculator-app
- lomiri.lomiri
- lomiri.lomiri-camera-app
- lomiri.lomiri-clock-app
- lomiri.lomiri-content-hub
- lomiri.lomiri-calendar-app
- lomiri.lomiri-filemanager-app
- lomiri.lomiri-gallery-app
- lomiri.lomiri-indicator-datetime
- lomiri.lomiri-indicator-network
- lomiri.lomiri-mediaplayer-app
- ayatana-indicator-datetime
- lomiri.lomiri-push-qml
- lomiri.lomiri-music-app
- lomiri.lomiri-system-settings
- lomiri.lomiri-system-settings-unwrapped
- lomiri.lomiri-telephony-service
- lomiri.lomiri-terminal-app
- lomiri.lomiri-ui-extras
- lomiri.lomiri-ui-toolkit
- lomiri.lomiri-url-dispatcher
- lomiri.qtmir
- lomiri.lomiri-session
- mesa
- mesa-libclc
- mir
- miracle-wm
- miriway
- open-watcom-v2-full
- open-watcom-v2-full-unwrapped
- openscad-unstable
- pocl
- pokemmo
- lomiri.teleports
- python313Packages.echo
- python313Packages.glueviz
- python313Packages.pyopencl
- python313Packages.reikna
- python314Packages.echo
- python314Packages.glueviz
- python314Packages.pyopencl
- lomiri.lomiri-docviewer-app
- python314Packages.reikna
- python314Packages.pyrender
- spirv-llvm-translator
- python313Packages.pyrender
- sasview

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 1 package blacklisted:

- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  :x: 64 packages failed to build:

- alttab
- drawio-headless
- eyewitness
- fox
- freebsd.xf86-video-scfb
- freeglut
- i3-balance-workspace
- i3a
- kitti3
- mesa (libGLX)
- solaar (logitech-udev-rules)
- magic-vlsi
- mesa-libclc
- mesa_glu
- pandoc-drawio-filter
- perlPackages.Gtk3ImageView (perl5Packages.Gtk3ImageView)
- pocl
- python313Packages.dogtail
- python313Packages.easyprocess
- python313Packages.entrypoint2
- python313Packages.i3ipc
- python313Packages.mkdocs-drawio-exporter
- python313Packages.pyopencl
- python313Packages.pyscreenshot
- python313Packages.pyunpack
- python313Packages.reikna
- python313Packages.sphinxcontrib-wavedrom
- python313Packages.xcffib
- python313Packages.xdot
- python313Packages.xpybutil
- python313Packages.xvfbwrapper
- python314Packages.dogtail
- python314Packages.easyprocess
- python314Packages.entrypoint2
- python314Packages.i3ipc
- python314Packages.mkdocs-drawio-exporter
- python314Packages.pyopencl
- python314Packages.pyscreenshot
- python314Packages.pyunpack
- python314Packages.reikna
- python314Packages.sphinxcontrib-wavedrom
- python314Packages.xcffib
- python314Packages.xdot
- python314Packages.xpybutil
- python314Packages.xvfbwrapper
- spacenav-cube-example
- spirv-llvm-translator
- sway-contrib.inactive-windows-transparency
- tests.pkg-config.defaultPkgConfigPackages.glut
- tg-timer
- unixbench
- xdot
- xdummy
- xf86-input-void
- xf86-video-dummy
- xf86-video-nested
- xf86-video-suncg6
- xf86-video-sunffb
- xf86-video-sunleo
- xinit
- xorg-server
- xquartz
- xvfb
- xvfb-run
